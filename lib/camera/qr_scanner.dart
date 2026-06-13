class QrPeerInfo {
  final String deviceId;
  final String calendarId;
  const QrPeerInfo({required this.deviceId, required this.calendarId});
}

class QrScanner {
  static QrPeerInfo? parsePeerLink(String raw) {
    if (!raw.startsWith('callm://sync')) return null;
    final uri = Uri.parse(raw);
    final device = uri.queryParameters['device'];
      final cal = uri.queryParameters['cal'];
    if (device == null || cal == null) return null;
    return QrPeerInfo(deviceId: device, calendarId: cal);
  }
}

