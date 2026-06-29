class DataConstants {
  static const List<String> months = [
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December",
  ];

  static String formatDuration(String? timestamp) {
    if (timestamp == null) return 'Never';

    final date = DateTime.parse(timestamp);
    final diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds} sec ago';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} hr ago';
    } else if (diff.inDays < 30) {
      return '${diff.inDays} day ago';
    } else if (diff.inDays < 365) {
      return '${(diff.inDays / 30).floor()} month ago';
    } else {
      return '${(diff.inDays / 365).floor()} year ago';
    }
  }
  static String formatDouble(num value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value
        .toStringAsFixed(2)
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }

}

enum UsageStatus {
  excellent,
  normal,
  warning,
  danger,
}