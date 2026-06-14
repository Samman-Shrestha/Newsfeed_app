import 'package:flutter/material.dart';
import '../models/post.dart';
import '../widgets/post_input.dart';
import '../widgets/post_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Post> _posts = [];
  final List<String> _tabs = ['All', 'News', 'Sports', 'Tech', 'Personal'];

  void _addPost(String text, String category) {
    setState(() {
      _posts.insert(
        0,
        Post(text: text, category: category, timestamp: DateTime.now()),
      );
    });
  }

  void _openPostSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: PostInput(
            onPost: (text, category) {
              _addPost(text, category);
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Feed'),
          bottom: TabBar(
            isScrollable: true,
            tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
        body: TabBarView(
          children: _tabs.map((tab) {
            return PostList(posts: _posts, category: tab);
          }).toList(),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _openPostSheet,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}