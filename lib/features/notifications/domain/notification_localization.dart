/// Pick the locale-appropriate notification title / body from an FCM
/// data payload. Extracted so it can be exercised in the background
/// isolate (where `Platform.localeName` is the source of locale) and
/// covered by unit tests.
String localizedNotificationTitle(
  Map<String, dynamic> data, {
  required String localeName,
}) {
  if (localeName.startsWith('ar')) {
    final ar = data['arabicTitle'] as String?;
    if (ar != null && ar.isNotEmpty) return ar;
  }
  final en = data['englishTitle'] as String?;
  if (en != null && en.isNotEmpty) return en;
  return 'Speed limit exceeded';
}

String localizedNotificationBody(
  Map<String, dynamic> data, {
  required String localeName,
}) {
  if (localeName.startsWith('ar')) {
    final ar = data['arabicBody'] as String?;
    if (ar != null && ar.isNotEmpty) return ar;
  }
  return data['englishBody'] as String? ?? '';
}
