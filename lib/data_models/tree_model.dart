import 'package:cloud_firestore/cloud_firestore.dart';

class TreeData {
  final String id;
  final String englishTreeName;
  final String englishFruitName;
  final String yorubaTreeName;
  final String yorubaDescription;

  final String yorubaFruitName;
  final String description;


  final String leafImageUrl;
  final String? treeImageUrl;
  final String? fruitImageUrl;
  final String yorubaTreeAudioUrl;
  final String yorubaFruitAudioUrl;
  final List<String> habitatCategories;
  final List<String> habitatDescriptions;
  final List<String> usageCategories;
  final List<String> usageDescriptions;
  final List<String>? images;


  TreeData({
    required this.id,
    required this.englishTreeName,
    required this.englishFruitName,
    required this.yorubaTreeName,
    required this.yorubaFruitName,
    required this.leafImageUrl,
    required this.description,
    required this.yorubaDescription,
    this.treeImageUrl,
    this.fruitImageUrl,
    required this.yorubaTreeAudioUrl,
    required this.yorubaFruitAudioUrl,
    required this.habitatCategories,
    required this.habitatDescriptions,
    required this.usageCategories,
    required this.usageDescriptions,
    this.images
  });

  factory TreeData.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    List<String> _asStringList(dynamic v) {
      if (v is List) {
        return v.where((e) => e != null).map((e) => e.toString()).toList();
      }
      return <String>[];
    }

    return TreeData(
      id: doc.id,
      englishTreeName: data['englishTreeName'] ?? '',
      englishFruitName: data['englishFruitName'] ?? '',
      yorubaTreeName: data['yorubaTreeName'] ?? '',
      yorubaFruitName: data['yorubaFruitName'] ?? '',
      description: data['description'] ?? '',
      yorubaDescription: data['yorubaDescription'] ?? '',
      leafImageUrl: data['leafImageUrl'] ?? '',
      treeImageUrl: data['treeImageUrl'],
      fruitImageUrl: data['fruitImageUrl'],
      yorubaTreeAudioUrl: data['yorubaTreeAudioUrl'] ?? '',
      yorubaFruitAudioUrl: data['yorubaFruitAudioUrl'] ?? '',
      habitatCategories: _asStringList(data['habitatCategories']),
      habitatDescriptions: _asStringList(data['habitatDescriptions']),
      usageCategories: _asStringList(data['usageCategories']),
      usageDescriptions: _asStringList(data['usageDescriptions']),
      images: _asStringList(data['images']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'englishTreeName': englishTreeName,
      'englishFruitName': englishFruitName,
      'yorubaTreeName': yorubaTreeName,
      'yorubaFruitName': yorubaFruitName,
      'leafImageUrl': leafImageUrl,
      'treeImageUrl': treeImageUrl,
      'fruitImageUrl': fruitImageUrl,
      'yorubaTreeAudioUrl': yorubaTreeAudioUrl,
      'yorubaFruitAudioUrl': yorubaFruitAudioUrl,
      'habitatCategories': habitatCategories,
      'habitatDescriptions': habitatDescriptions,
      'usageCategories': usageCategories,
      'usageDescriptions': usageDescriptions,
    };
  }
}

