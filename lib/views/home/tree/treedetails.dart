// views/tree/tree_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data_models/tree_model.dart';
import '../../../view_model/tree_view_model/tree_detail_view_model.dart';
import '../../../view_model/tree_view_model/tree_view_model.dart';


class TreeDetailScreen extends StatelessWidget {
  final TreeData tree;

  const TreeDetailScreen({Key? key, required this.tree}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TreeDetailViewModel(tree),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(tree.englishTreeName),
          actions: [
            Consumer<TreeViewModel>(
              builder: (context, treeViewModel, child) {
                return FutureBuilder<bool>(
                  future: treeViewModel.isTreeBookmarked(tree.id),
                  builder: (context, snapshot) {
                    final isBookmarked = snapshot.data ?? false;
                    return IconButton(
                      icon: Icon(
                        isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                        color: isBookmarked ? Colors.yellow : null,
                      ),
                      onPressed: () => treeViewModel.toggleBookmark(tree.id),
                    );
                  },
                );
              },
            ),
          ],
        ),
        body: const TreeDetailContent(),
      ),
    );
  }
}

class TreeDetailContent extends StatelessWidget {
  const TreeDetailContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: screenHeight * 0.4,
              child: const TreeImageSlider(),
            ),
            TreeInfoSection(),
          ],
        ),
      ),
    );
  }
}

class TreeImageSlider extends StatelessWidget {
  const TreeImageSlider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TreeDetailViewModel>(
      builder: (context, viewModel, child) {
        final images = viewModel.imageUrls;

        return Stack(
          children: [
            PageView.builder(
              itemCount: images.length,
              onPageChanged: viewModel.setPage,
              itemBuilder: (context, index) {
                final imageUrl = images[index];
                if (imageUrl == null) {
                  return const Center(child: Text('No image available'));
                }
                return Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(child: Text('Error loading image'));
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                );
              },
            ),
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                icon: const Icon(
                  Icons.volume_up,
                  size: 30,
                  color: Colors.white,
                ),
                onPressed: viewModel.playAudio,
              ),
            ),
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  viewModel.imageUrls.length,
                      (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: viewModel.currentPage == index
                          ? Colors.white
                          : Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class TreeInfoSection extends StatelessWidget {
  const TreeInfoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TreeDetailViewModel>(
      builder: (context, viewModel, child) {
        final tree = viewModel.tree;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoRow(title: "English Name", value: tree.englishTreeName),
              _InfoRow(title: "Yoruba Name", value: tree.yorubaTreeName),
              const SizedBox(height: 8),
              _InfoRow(title: "English Fruit Name", value: tree.englishFruitName),
              _InfoRow(title: "Yoruba Fruit Name", value: tree.yorubaFruitName),
              const Divider(height: 30),
              _InfoRow(title: "Description", value: tree.description),
              _InfoRow(title: "Yoruba Description", value: tree.yorubaDescription),

              const Divider(height: 30),
              _InfoListSection(
                title: "Habitat",
                items: tree.habitatDescriptions,
              ),

              const Divider(height: 30),

              // NEW: multi‐line usage section
              _InfoListSection(
                title: "Usage",
                items: tree.usageDescriptions,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String value;

  const _InfoRow({Key? key, required this.title, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          text: "$title: ",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge?.color,
          ),

          children: [
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}


class _InfoListSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const _InfoListSection({
    Key? key,
    required this.title,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
          const SizedBox(height: 4),
          ...items.map((desc) => Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Text(
              "• $desc",
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          )),
        ],
      ),
    );
  }
}