class VideoItem {
  final String id;
  final String title;
  final String category;
  final String thumbnailUrl;
  final String storagePath;
  final String videoUrl;

  VideoItem({
    required this.id,
    required this.title,
    required this.category,
    required this.thumbnailUrl,
    required this.storagePath,
    String? videoUrl,
  }) : videoUrl = (videoUrl != null && videoUrl.trim().isNotEmpty)
           ? videoUrl.trim()
           : storagePath.trim();

  factory VideoItem.fromMap(Map<dynamic, dynamic> map, {String id = ''}) {
    final storage = (map['storagePath'] ?? '').toString().trim();
    final video = (map['videoUrl'] ?? '').toString().trim();
    final thumb = (map['thumbnailUrl'] ?? '').toString().trim();

    return VideoItem(
      id: id,
      title: (map['title'] ?? 'Sin título').toString(),
      category: (map['category'] ?? 'General').toString(),
      thumbnailUrl: thumb,
      storagePath: storage,
      videoUrl: video.isNotEmpty ? video : storage,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'thumbnailUrl': thumbnailUrl,
      'storagePath': storagePath,
      'videoUrl': videoUrl,
    };
  }
}
