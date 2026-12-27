import 'package:flutter/material.dart';

import '../models/video_item.dart';

class PosterCard extends StatelessWidget {
  final VideoItem item;
  final VoidCallback onTap;
  final String? sectionLabel;

  const PosterCard({
    super.key,
    required this.item,
    required this.onTap,
    this.sectionLabel,
  });

  static const List<String> _posters = [
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/images/BigBuckBunny.jpg',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/images/ElephantsDream.jpg',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/images/ForBiggerBlazes.jpg',
  ];

  Widget _cinemaFallback(int index) {
    final palettes = [
      [const Color(0xFF1E293B), const Color(0xFF0F172A)],
      [const Color(0xFF312E81), const Color(0xFF1E1B4B)],
      [const Color(0xFF7C2D12), const Color(0xFF431407)],
    ];
    final colors = palettes[index % palettes.length];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.movie_filter, size: 44, color: Colors.white70),
          const SizedBox(height: 6),
          Text(
            sectionLabel ?? 'Cine',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final label = (sectionLabel ?? '').toLowerCase();
    final int index = label.contains('2')
        ? 1
        : label.contains('3')
        ? 2
        : 0;

    final rawThumb = item.thumbnailUrl.trim();
    final posterUrl = rawThumb.startsWith('http') ? rawThumb : _posters[index];

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    posterUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _cinemaFallback(index),
                  ),
                  Container(color: Colors.black26),
                  const Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      size: 52,
                      color: Colors.white,
                    ),
                  ),
                  if (sectionLabel != null && sectionLabel!.trim().isNotEmpty)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          sectionLabel!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
