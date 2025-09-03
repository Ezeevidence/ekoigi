// repository/tree_repository.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data_models/tree_model.dart';

class TreeRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;



  bool get isAuthenticated => _auth.currentUser != null;

  String? get currentUserId => _auth.currentUser?.uid;


  Future<List<TreeData>> getAllTrees() async {
    try {
      final QuerySnapshot snapshot = await _firestore.collection('trees').get();
      return snapshot.docs.map((doc) => TreeData.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error in getAllTrees: $e'); // Debug print
      throw Exception('Failed to fetch trees: $e');
    }
  }

  Future<List<TreeData>> getTreesByCategory(String category) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('trees')
          .where('usage', isEqualTo: category)
          .get();
      return snapshot.docs.map((doc) => TreeData.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error in getTreesByCategory: $e'); // Debug print
      throw Exception('Failed to fetch trees by category: $e');
    }
  }

  Future<List<TreeData>> getTreesByHabitat(String habitat) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('trees')
          .where('habitat', isEqualTo: habitat)
          .get();
      return snapshot.docs.map((doc) => TreeData.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error in getTreesByHabitat: $e'); // Debug print
      throw Exception('Failed to fetch trees by habitat: $e');
    }
  }

  Future<List<TreeData>> getBookmarkedTrees() async {
    try {
      if (!isAuthenticated) {
        throw Exception('User not authenticated');
      }

      final userId = currentUserId;
      if (userId == null) {
        throw Exception('User ID not available');
      }

      final bookmarksSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookmarks')
          .get();

      final List<String> bookmarkedIds = bookmarksSnapshot.docs
          .map((doc) => doc.id)
          .toList();

      if (bookmarkedIds.isEmpty) return [];

      final treesSnapshot = await _firestore
          .collection('trees')
          .where(FieldPath.documentId, whereIn: bookmarkedIds)
          .get();

      return treesSnapshot.docs
          .map((doc) => TreeData.fromFirestore(doc))
          .toList();
    } catch (e) {
      print('Error in getBookmarkedTrees: $e'); // Debug print
      throw Exception('Failed to fetch bookmarked trees: $e');
    }
  }


  // Bookmark a tree with auth check
  Future<void> bookmarkTree(String treeId) async {
    try {
      if (!isAuthenticated) {
        throw Exception('User not authenticated');
      }

      final userId = currentUserId;
      if (userId == null) {
        throw Exception('User ID not available');
      }

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookmarks')
          .doc(treeId)
          .set({
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to bookmark tree: $e');
    }
  }

  // Remove bookmark with auth check
  Future<void> removeBookmark(String treeId) async {
    try {
      if (!isAuthenticated) {
        throw Exception('User not authenticated');
      }

      final userId = currentUserId;
      if (userId == null) {
        throw Exception('User ID not available');
      }

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookmarks')
          .doc(treeId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove bookmark: $e');
    }
  }

  // Check if tree is bookmarked with auth check
  Future<bool> isTreeBookmarked(String treeId) async {
    try {
      if (!isAuthenticated) return false;

      final userId = currentUserId;
      if (userId == null) return false;

      final docSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookmarks')
          .doc(treeId)
          .get();

      return docSnapshot.exists;
    } catch (e) {
      return false;
    }
  }




}