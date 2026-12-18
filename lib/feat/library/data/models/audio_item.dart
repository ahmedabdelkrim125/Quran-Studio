class AudioItem {
  const AudioItem({
    required this.id,
    required this.title,
    required this.originalPath,
    required this.createdAt,
    required this.durationMs,
    required this.sizeBytes,
    this.enhancedPath,
    this.isImported = false,
    this.cleanStrength,
  });

  final String id;
  final String title;
  final String originalPath;
  final String? enhancedPath;
  final DateTime createdAt;
  final int durationMs;
  final int sizeBytes;
  final bool isImported;
  final double? cleanStrength;

  bool get hasEnhanced => enhancedPath != null && enhancedPath!.isNotEmpty;

  Duration get duration => Duration(milliseconds: durationMs);

  AudioItem copyWith({
    String? title,
    String? enhancedPath,
    int? durationMs,
    int? sizeBytes,
    double? cleanStrength,
  }) {
    return AudioItem(
      id: id,
      title: title ?? this.title,
      originalPath: originalPath,
      enhancedPath: enhancedPath ?? this.enhancedPath,
      createdAt: createdAt,
      durationMs: durationMs ?? this.durationMs,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      isImported: isImported,
      cleanStrength: cleanStrength ?? this.cleanStrength,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'originalPath': originalPath,
      'enhancedPath': enhancedPath,
      'createdAt': createdAt.toIso8601String(),
      'durationMs': durationMs,
      'sizeBytes': sizeBytes,
      'isImported': isImported,
      'cleanStrength': cleanStrength,
    };
  }

  factory AudioItem.fromJson(Map<String, dynamic> json) {
    return AudioItem(
      id: json['id'] as String,
      title: json['title'] as String,
      originalPath: json['originalPath'] as String,
      enhancedPath: json['enhancedPath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      durationMs: (json['durationMs'] as num?)?.toInt() ?? 0,
      sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
      isImported: json['isImported'] as bool? ?? false,
      cleanStrength: (json['cleanStrength'] as num?)?.toDouble(),
    );
  }
}
