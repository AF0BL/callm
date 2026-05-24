class ProcessedImagePaths {
  final String fullPath;
  final String smallPath;
  const ProcessedImagePaths({required this.fullPath, required this.smallPath});
}

class ImageProcessor {
  static const int maxSyncBytes = 900 * 1024; // <1MB target

  static ProcessedImagePaths generatePaths(String originalName) {
    final base = originalName.split('.').first;
    return ProcessedImagePaths(
      fullPath: '/full/${base}_full.jpg',
      smallPath: '/sync/${base}_small.jpg',
    );
  }
}
