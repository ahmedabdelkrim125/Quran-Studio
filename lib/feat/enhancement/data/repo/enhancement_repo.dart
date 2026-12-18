abstract interface class EnhancementRepo {
  Future<String> enhanceAudio({
    required String inputPath,
    required double strength,
    Duration? expectedDuration,
    void Function(double progress)? onProgress,
  });
}
