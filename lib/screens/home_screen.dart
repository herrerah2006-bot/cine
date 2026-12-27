import 'package:flutter/material.dart';

import '../models/video_item.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../widgets/hero_banner.dart';
import '../widgets/poster_card.dart';
import 'video_player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final dbService = DatabaseService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo Multimedia'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authService.signOut(),
          ),
        ],
      ),
      body: StreamBuilder<List<VideoItem>>(
        stream: dbService.watchMovies(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(
              child: Text('Sin películas en Realtime Database.'),
            );
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
              HeroBanner(
                items: items.take(3).toList(),
                onPlay: (item) => _openPlayer(context, item),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(14, 18, 14, 8),
                child: Text(
                  'Explorar',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.95,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return PosterCard(
                    item: item,
                    onTap: () => _openPlayer(context, item),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _openPlayer(BuildContext context, VideoItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => VideoPlayerScreen(item: item)),
    );
  }
}
