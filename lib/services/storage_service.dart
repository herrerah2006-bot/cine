import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  bool _isHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  Future<String> getVideoDownloadUrl(String storagePath) async {
    final cleanPath = storagePath.trim();
    if (cleanPath.isEmpty) {
      throw ArgumentError('La ruta de vídeo está vacía.');
    }
    if (_isHttpUrl(cleanPath)) {
      return cleanPath;
    }
    return _storage.ref(cleanPath).getDownloadURL();
  }
}
