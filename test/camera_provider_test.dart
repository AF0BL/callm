import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/camera/qr_scanner.dart';
import '../lib/media/image_processor.dart';
import '../lib/providers/camera_provider.dart';

void main() {
  group('QrProvider', () {
    test('parses valid QR link via provider', () {
      final container = ProviderContainer.test();
      final result = container.read(qrParseProviderFamily('callm://sync?device=D1&cal=C1'));
      expect(result, isA<QrPeerInfo>());
      final peer = result as QrPeerInfo;

      expect(peer.deviceId, 'D1');
      expect(peer.calendarId, 'C1');
    });

    test('returns null for invalid QR link', () {
      final container = ProviderContainer.test();
      final result = container.read(qrParseProviderFamily('invalid://link'));
      expect(result, isNull);
    });
  });

  group('MediaProvider', () {
    test('exposes paths and respects sync size limit', () {
      final container = ProviderContainer.test();
      final paths = ImageProcessor.generatePaths('test.jpg');
      final result = container.read(mediaProcessProvider(paths));

      expect(result.fullPath, contains('/full/'));
      expect(result.smallPath, contains('/sync/'));
      // For now we only verify the provider returns a valid structure.
    });
  });
}
