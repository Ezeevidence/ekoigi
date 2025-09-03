import 'package:flutter/material.dart';
import '../../data_models/tree_model.dart';
import '../../repository/tree_repository.dart';

class TreeViewModel extends ChangeNotifier {
  final TreeRepository _repository = TreeRepository();

  List<TreeData> _allTrees = [];
  List<TreeData> _bookmarkedTrees = [];
  List<TreeData> _filteredTrees = [];
  bool _isLoading = false;
  String _error = '';
  String _selectedCategory = 'All';
  String _selectedHabitat = 'All';

  // Getters
  List<TreeData> get allTrees => _allTrees;
  List<TreeData> get bookmarkedTrees => _bookmarkedTrees;
  List<TreeData> get filteredTrees => _filteredTrees;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get selectedCategory => _selectedCategory;
  String get selectedHabitat => _selectedHabitat;

  List<TreeData> get featuredTrees => _allTrees.take(5).toList();

  // Generic filters by category/habitat
  List<TreeData> getTreesByCategory(String category) {
    if (category == 'All') return _allTrees;
    return _allTrees
        .where((t) => t.usageCategories.contains(category))
        .toList();
  }

  List<TreeData> getTreesByHabitat(String habitat) {
    if (habitat == 'All') return _allTrees;
    return _allTrees
        .where((t) => t.habitatCategories.contains(habitat))
        .toList();
  }

  // Preset queries
  List<TreeData> get medicinalTrees => _allTrees
      .where((t) => t.usageCategories.contains('Medicinal'))
      .toList();

  List<TreeData> get fruitTrees => _allTrees
      .where((t) => t.usageCategories.contains('Fruit'))
      .toList();

  List<TreeData> get foodTrees => _allTrees
      .where((t) => t.usageCategories.contains('Food'))
      .toList();

  List<TreeData> get sacredTrees => _allTrees
      .where((t) => t.usageCategories.contains('Sacred'))
      .toList();

  List<TreeData> get forestTrees => _allTrees.where((t) {
    return t.habitatCategories.any(
          (h) => h.toLowerCase().contains('forest'),
    );
  }).toList();

  List<TreeData> get farmlandTrees => _allTrees.where((t) {
    return t.habitatCategories.any(
          (h) => h.toLowerCase().contains('farm'),
    );
  }).toList();

  List<TreeData> get savannaTrees => _allTrees.where((t) {
    return t.habitatCategories.any(
          (h) => h.toLowerCase().contains('savanna'),
    );
  }).toList();

  List<TreeData> get coastalTrees => _allTrees.where((t) {
    return t.habitatCategories.any(
          (h) => h.toLowerCase().contains('coastal'),
    );
  }).toList();

  // Actions
  Future<void> filterByCategory(String category) async {
    _setLoading(true);
    _selectedCategory = category;
    try {
      _filteredTrees = getTreesByCategory(category);
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> filterByHabitat(String habitat) async {
    _setLoading(true);
    _selectedHabitat = habitat;
    try {
      _filteredTrees = getTreesByHabitat(habitat);
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setHabitat(String habitat) {
    _selectedHabitat = habitat;
    notifyListeners();
  }

  Future<void> initializeData() async {
    await fetchAllTrees();
    await fetchBookmarkedTrees();
  }

  Future<void> fetchBookmarkedTrees() async {
    _setLoading(true);
    try {
      if (!_repository.isAuthenticated) {
        _bookmarkedTrees = [];
        _error = 'Please sign in to view bookmarks';
        return;
      }
      _bookmarkedTrees = await _repository.getBookmarkedTrees();
      _error = '';
    } catch (e) {
      _error = e.toString();
      _bookmarkedTrees = [];
    } finally {
      _setLoading(false);
    }
  }

  Future<void> toggleBookmark(String treeId) async {
    try {
      if (!_repository.isAuthenticated) {
        _error = 'Please sign in to bookmark trees';
        notifyListeners();
        return;
      }
      final isBookmarked = await _repository.isTreeBookmarked(treeId);
      if (isBookmarked) {
        await _repository.removeBookmark(treeId);
        _bookmarkedTrees.removeWhere((t) => t.id == treeId);
      } else {
        await _repository.bookmarkTree(treeId);
        final tree = _allTrees.firstWhere((t) => t.id == treeId);
        _bookmarkedTrees.add(tree);
      }
      _error = '';
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> fetchAllTrees() async {
    _setLoading(true);
    try {
      _allTrees = await _repository.getAllTrees();
      _filteredTrees = _allTrees;
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> isTreeBookmarked(String treeId) async {
    try {
      return await _repository.isTreeBookmarked(treeId);
    } catch (_) {
      return false;
    }
  }

  void searchTrees(String query) {
    if (query.isEmpty) {
      _filteredTrees = _allTrees;
    } else {
      final q = query.toLowerCase();
      _filteredTrees = _allTrees.where((t) {
        return t.englishTreeName.toLowerCase().contains(q) ||
            t.yorubaTreeName.toLowerCase().contains(q) ||
            t.englishFruitName.toLowerCase().contains(q) ||
            t.yorubaFruitName.toLowerCase().contains(q);
      }).toList();
    }
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}