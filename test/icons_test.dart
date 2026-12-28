import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import '../tool/icons.dart' as icons;

void main() {
  test('Windows ICO contains seven valid PNG frames', () {
    final bytes = icons.ico(icons.temporary());
    final h = ByteData.sublistView(bytes);
    expect(h.getUint16(2, Endian.little), 1);
    expect(h.getUint16(4, Endian.little), 7);
    for (final (i, size) in [16, 24, 32, 48, 64, 128, 256].indexed) {
      final pos = 6 + 16 * i;
      final start = h.getUint32(pos + 12, Endian.little);
      final len = h.getUint32(pos + 8, Endian.little);
      final png = img.decodePng(Uint8List.sublistView(bytes, start, start + len));
      expect(png?.width, size);
      expect(png?.height, size);
    }
  });
}
