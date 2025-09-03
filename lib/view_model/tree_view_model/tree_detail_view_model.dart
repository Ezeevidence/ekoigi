// view_model/tree_detail_view_model.dart
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../../data_models/tree_model.dart';

class TreeDetailViewModel extends ChangeNotifier {
  final TreeData tree;
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _currentPage = 0;

  TreeDetailViewModel(this.tree);

  int get currentPage => _currentPage;

  List<String?> get imageUrls {
    if (tree.images != null && tree.images!.isNotEmpty) {
      return tree.images!;
    }
    return [
      tree.treeImageUrl ?? tree.leafImageUrl,
      tree.leafImageUrl,
      if (tree.fruitImageUrl != null) tree.fruitImageUrl,
    ].where((url) => url != null && url.isNotEmpty).toSet().toList();
  }


  void setPage(int index) {
    _currentPage = index;
    notifyListeners();
  }

  Future<void> playAudio() async {
    String audioPath = (_currentPage == 2)
        ? tree.yorubaFruitAudioUrl
        : tree.yorubaTreeAudioUrl;
    await _audioPlayer.play(AssetSource(audioPath.replaceFirst("assets/", "")));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}