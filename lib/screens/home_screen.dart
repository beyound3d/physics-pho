import 'package:flutter/material.dart';
import '../widgets/article_panel.dart';
import '../widgets/conference_panel.dart';

class HomeScreen extends StatelessWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Article Panel
          Expanded(
            flex: 1,
            child: ArticlePanel(),
          ),
          // Conference Panel
          Expanded(
            flex: 1,
            child: ConferencePanel(),
          ),
        ],
      ),
    );
  }
}

