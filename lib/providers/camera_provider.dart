import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../camera/qr_scanner.dart';
import '../media/image_processor.dart';

// Provider that parses a QR string into QrPeerInfo or null.
final qrParseProvider = Provider.autoDispose<QrPeerInfo?>((ref) {
  // This provider will be called with a specific raw value via .family later,
  // but for now we expose a simple helper function used in tests.
  throw UnimplementedError('Use qrParseProviderFamily');
});

// Family lets us pass the raw QR string as an argument.
final qrParseProviderFamily = Provider.family<QrPeerInfo?, String>((ref, raw) {
  return QrScanner.parsePeerLink(raw);
});

// For tests we expose a simple sync provider that delegates to existing logic.
QrPeerInfo? resolveQrSync(String raw) => QrScanner.parsePeerLink(raw);

// Provider for media processing (paths + size rules).
final mediaProcessProvider = Provider.family<ProcessedImagePaths, ProcessedImagePaths>((ref, paths) {
  // For now: return the same paths; real compression/resize will be wired later.
  return paths;
});
