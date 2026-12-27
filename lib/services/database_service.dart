import 'package:firebase_database/firebase_database.dart';

import '../models/video_item.dart';

class DatabaseService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  Stream<List<VideoItem>> watchMovies() {
    return _db.ref('movies').onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <VideoItem>[];

      final items = <VideoItem>[];
      raw.forEach((key, value) {
        if (value is Map) {
          items.add(VideoItem.fromMap(value, id: key.toString()));
        }
      });
      return items;
    });
  }

  Stream<List<VideoItem>> watchFavorites(String uid, List<VideoItem> catalog) {
    return _db.ref('users/$uid/favorites').onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <VideoItem>[];

      final favoriteIds = raw.entries
          .where((entry) => entry.value == true)
          .map((entry) => entry.key.toString())
          .toSet();

      return catalog.where((item) => favoriteIds.contains(item.id)).toList();
    });
  }

  Future<void> toggleFavorite(String uid, String videoId, bool isFavorite) {
    final ref = _db.ref('users/$uid/favorites/$videoId');
    return isFavorite ? ref.set(true) : ref.remove();
  }

  Future<void> upsertMovie(String id, Map<String, dynamic> data) {
    return _db.ref('movies/$id').set(data);
  }
}
