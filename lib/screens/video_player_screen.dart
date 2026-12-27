import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/video_item.dart';

class VideoPlayerScreen extends StatefulWidget {
  final VideoItem item;
  const VideoPlayerScreen({super.key, required this.item});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? _c;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final raw = widget.item.videoUrl.trim();
    final url = raw.startsWith('http') ? raw : '';

    final c = VideoPlayerController.networkUrl(Uri.parse(url));
    try {
      await c.initialize();
      await c.setLooping(true);
      await c.setVolume(0.0); // evita bloqueo de autoplay en Chrome Web
      await c.play();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() {
        _c = c;
        _loading = false;
      });
    } catch (_) {
      await c.dispose();
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.title)),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _failed || _c == null
            ? Image.network(
                widget.item.thumbnailUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Text('No se pudo cargar'),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AspectRatio(
                    aspectRatio: _c!.value.aspectRatio == 0
                        ? 16 / 9
                        : _c!.value.aspectRatio,
                    child: VideoPlayer(_c!),
                  ),
                  IconButton(
                    icon: Icon(
                      _c!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    onPressed: () {
                      setState(() {
                        _c!.value.isPlaying ? _c!.pause() : _c!.play();
                      });
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
