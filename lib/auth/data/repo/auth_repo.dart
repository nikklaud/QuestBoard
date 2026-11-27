import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:quest_board/auth/data/model/app_user.dart';
import 'package:quest_board/auth/data/repo/abstract_auth_repo.dart';
import 'package:talker_flutter/talker_flutter.dart';

class AuthRepo implements AbstractAuthRepo {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firebaseFirestore;

  AuthRepo({required this._firebaseAuth, required this._firebaseFirestore});

  @override
  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    //login user on firebase auth
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    //find user doc in firestore
    final uid = credential.user!.uid;

    final doc = await _firebaseFirestore.collection('users').doc(uid).get();

    if (!doc.exists) {
      GetIt.I<Talker>().error('User with email: $email not found');
      throw Exception('User with email: $email not found');
    }

    final user = AppUser.fromMap(doc.id, doc.data()!);
    // Backfill the non-sensitive display profile for accounts created before
    // Firestore rules separated private user data from public nicknames.
    await _firebaseFirestore.collection('publicProfiles').doc(uid).set({
      'nickname': user.nickname,
    });
    return user;
  }

  @override
  Future<AppUser> register({
    required String email,
    required String password,
    required String nickname,
  }) async {
    //register user in firebase auth
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    //create user doc in firestore
    final uid = credential.user!.uid;

    final user = AppUser(
      id: uid,
      email: email,
      nickname: nickname,
      myCampaignIds: [],
      joinedCampaignIds: [],
    );

    final batch = _firebaseFirestore.batch();
    batch.set(_firebaseFirestore.collection('users').doc(uid), user.toMap());
    batch.set(_firebaseFirestore.collection('publicProfiles').doc(uid), {
      'nickname': nickname,
    });
    await batch.commit();
    return user;
  }

  @override
  Future<AppUser?> getCurrentUser() async {
    final currentAppUser = _firebaseAuth.currentUser;
    if (currentAppUser == null) {
      return null;
    }
    try {
      final doc = await _firebaseFirestore
          .collection('users')
          .doc(currentAppUser.uid)
          .get();

      if (!doc.exists) {
        return null;
      }
      final user = AppUser.fromMap(doc.id, doc.data()!);
      await _firebaseFirestore.collection('publicProfiles').doc(user.id).set({
        'nickname': user.nickname,
      });
      return user;
    } on FirebaseException catch (e) {
      GetIt.I<Talker>().warning(
        'Firestore error in getCurrentUser (treating as unauthenticated): ${e.code}',
      );
      return null;
    } catch (e) {
      GetIt.I<Talker>().error('Unexpected error in getCurrentUser: $e');
      return null;
    }
  }

  @override
  Future<String?> getPublicNicknameById(String userId) async {
    try {
      final doc = await _firebaseFirestore
          .collection('publicProfiles')
          .doc(userId)
          .get();

      if (!doc.exists) {
        return null;
      }
      return doc.data()?['nickname'] as String?;
    } on FirebaseException catch (e) {
      GetIt.I<Talker>().warning(
        'Firestore error in getPublicNicknameById: ${e.code}',
      );
      return null;
    } catch (e) {
      GetIt.I<Talker>().error('Unexpected error in getPublicNicknameById: $e');
      return null;
    }
  }

  @override
  Future<void> logout() async {
    //logout from account
    await _firebaseAuth.signOut();
  }

  Future<void> _deleteReferencesInBatches(
    List<DocumentReference<Map<String, dynamic>>> refs,
  ) async {
    const maxBatchSize = 450;
    for (var i = 0; i < refs.length; i += maxBatchSize) {
      final end = (i + maxBatchSize < refs.length)
          ? i + maxBatchSize
          : refs.length;
      final batch = _firebaseFirestore.batch();
      for (final ref in refs.sublist(i, end)) {
        batch.delete(ref);
      }
      await batch.commit();
    }
  }

  @override
  Future<void> deleteAccount({
    required String nickname,
    required String password,
  }) async {
    final authUser = _firebaseAuth.currentUser;
    if (authUser == null) {
      throw StateError('No signed-in user found');
    }

    final email = authUser.email;
    if (email == null || email.isEmpty) {
      throw StateError('Signed-in account does not have an email address');
    }

    if (password.trim().isEmpty) {
      throw ArgumentError('Please enter your password');
    }

    final userRef = _firebaseFirestore.collection('users').doc(authUser.uid);
    final userDoc = await userRef.get();
    final currentNickname = userDoc.data()?['nickname'] as String?;
    if (currentNickname == null || nickname.trim() != currentNickname) {
      throw ArgumentError('The nickname does not match');
    }

    // Re-authenticate BEFORE deleting any Firestore data so that authUser.delete()
    // cannot fail with requires-recent-login after profile/campaign data is gone.
    final credential = EmailAuthProvider.credential(
      email: email,
      password: password,
    );
    await authUser.reauthenticateWithCredential(credential);

    // 1. Find and delete all campaigns owned by the user (along with quests, heroes, and invites)
    // so they are removed from storage and no longer visible to any players.
    final ownedCampaignsSnapshot = await _firebaseFirestore
        .collection('campaigns')
        .where('ownerId', isEqualTo: authUser.uid)
        .get();

    for (final campaignDoc in ownedCampaignsSnapshot.docs) {
      final campaignId = campaignDoc.id;
      final inviteCode = campaignDoc.data()['inviteCode'] as String?;

      final refsToDelete = <DocumentReference<Map<String, dynamic>>>[];

      // Delete quests for this campaign
      final questsSnapshot = await _firebaseFirestore
          .collection('quests')
          .where('campaignId', isEqualTo: campaignId)
          .get();
      for (final questDoc in questsSnapshot.docs) {
        refsToDelete.add(questDoc.reference);
      }

      // Delete heroes for this campaign
      final heroesSnapshot = await _firebaseFirestore
          .collection('heroes')
          .where('campaignId', isEqualTo: campaignId)
          .get();
      for (final heroDoc in heroesSnapshot.docs) {
        refsToDelete.add(heroDoc.reference);
      }

      // Delete invite code if present
      if (inviteCode != null && inviteCode.isNotEmpty) {
        refsToDelete.add(
          _firebaseFirestore.collection('campaignInvites').doc(inviteCode),
        );
      }

      // Delete the campaign document last so Firestore security rules
      // can verify ownership while deleting quests, heroes, and invites.
      refsToDelete.add(campaignDoc.reference);

      await _deleteReferencesInBatches(refsToDelete);
      GetIt.I<Talker>().debug(
        'Campaign and related data deleted for owned campaign: $campaignId',
      );
    }

    // 2. Delete Firestore profile data while the user still has an authenticated
    // Firestore session, then remove the Firebase Authentication identity.
    final batch = _firebaseFirestore.batch();
    batch.delete(userRef);
    batch.delete(
      _firebaseFirestore.collection('publicProfiles').doc(authUser.uid),
    );
    await batch.commit();

    await authUser.delete();
  }

  @override
  Future<void> updateUserJoinedCampaigns(
    String userId,
    List<String> campaignIds,
  ) async {
    try {
      await _firebaseFirestore.collection('users').doc(userId).update({
        'joinedCampaignIds': campaignIds,
      });
      GetIt.I<Talker>().debug('Updated user $userId joined campaigns');
    } catch (e) {
      GetIt.I<Talker>().error('Error updating user joined campaigns: $e');
      rethrow;
    }
  }
}
