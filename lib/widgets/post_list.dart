import 'package:flutter/material.dart';
import '../models/post.dart';
import 'post_card.dart';

class PostList extends StatelessWidget {
  final List<Post> posts;
  final String category;

  const PostList({
    super.key,
    required this.posts,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final filteredPosts = category == 'All'
        ? posts
        : posts.where((post) => post.category == category).toList();

    if (filteredPosts.isEmpty) {
      return const Center(
        child: Text(
          'No posts yet.\nBe the first to post!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: filteredPosts.length,
      itemBuilder: (context, index) {
        return PostCard(post: filteredPosts[index]);
      },
    );
  }
}