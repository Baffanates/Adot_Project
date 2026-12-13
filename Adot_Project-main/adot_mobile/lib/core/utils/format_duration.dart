String formattedDuration(int minutes, int seconds) {
  String formattedDuration =
      '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

  return formattedDuration;
}
