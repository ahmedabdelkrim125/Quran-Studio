String _two(int value) => value.toString().padLeft(2, '0');

String formatDuration(Duration value) {
  final hours = value.inHours;
  final minutes = _two(value.inMinutes.remainder(60));
  final seconds = _two(value.inSeconds.remainder(60));
  return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
}

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

String formatDate(DateTime value) {
  return '${value.year}/${_two(value.month)}/${_two(value.day)}  '
      '${_two(value.hour)}:${_two(value.minute)}';
}
