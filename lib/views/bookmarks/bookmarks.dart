// views/bookmarks/bookmarks_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data_models/tree_model.dart';
import '../../view_model/tree_view_model/tree_view_model.dart';
import '../home/tree/treedetails.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({Key? key}) : super(key: key);

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch bookmarked trees when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TreeViewModel>().fetchBookmarkedTrees();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookmarks'),
      ),
      body: const BookmarksContent(),
    );
  }
}

class BookmarksContent extends StatelessWidget {
  const BookmarksContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TreeViewModel>(
      builder: (context, treeViewModel, child) {
        if (treeViewModel.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }


        if (treeViewModel.error.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  treeViewModel.error,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => treeViewModel.fetchBookmarkedTrees(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (treeViewModel.bookmarkedTrees.isEmpty) {
          return const EmptyBookmarksView();
        }

        return RefreshIndicator(
          onRefresh: () => treeViewModel.fetchBookmarkedTrees(),
          child: BookmarksGridView(trees: treeViewModel.bookmarkedTrees),
        );
      },
    );
  }
}

class SignInPrompt extends StatelessWidget {
  const SignInPrompt({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bookmark_border,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'Sign in to view your bookmarks',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Keep track of your favorite trees',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Navigate to sign in screen
              // Navigator.pushNamed(context, '/signin');
            },
            child: const Text('Sign In'),
          ),
        ],
      ),
    );
  }
}

class EmptyBookmarksView extends StatelessWidget {
  const EmptyBookmarksView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bookmark_border,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'No bookmarks yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Start saving your favorite trees',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Navigate back to explore trees
              Navigator.pop(context);
            },
            child: const Text('Explore Trees'),
          ),
        ],
      ),
    );
  }
}

class BookmarksGridView extends StatelessWidget {
  final List<TreeData> trees;

  const BookmarksGridView({
    Key? key,
    required this.trees,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: trees.length,
      itemBuilder: (context, index) {
        return BookmarkCard(tree: trees[index]);
      },
    );
  }
}

class BookmarkCard extends StatelessWidget {
  final TreeData tree;

  const BookmarkCard({
    Key? key,
    required this.tree,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TreeViewModel>(
      builder: (context, treeViewModel, child) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TreeDetailScreen(tree: tree),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        tree.treeImageUrl!,
                        height: 140,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 140,
                            color: Colors.grey[300],
                            child: const Icon(Icons.error),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tree.englishTreeName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            tree.yorubaTreeName,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  tree.usageCategories.first,
                                  style: TextStyle(
                                    color: Colors.grey[800],
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: const Icon(
                      Icons.bookmark,
                      color: Colors.yellow,
                    ),
                    onPressed: () async {
                      await treeViewModel.toggleBookmark(tree.id);
                      // Refresh bookmarks after removing
                      treeViewModel.fetchBookmarkedTrees();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}