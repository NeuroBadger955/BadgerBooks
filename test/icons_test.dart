import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import '../tool/icons.dart' as icons;

void main() {
  final original = icons.readApproved();
  final master = icons.tile(original);

  void checkArtwork(img.Image image) {
    expect(image.width, image.height);
    expect(image.getPixel(0, 0).a, 0);
    expect(image.getPixel(image.width - 1, image.height - 1).a, 0);
    final page = image.getPixel((image.width * .4).floor(), image.height ~/ 2);
    expect(page.a, greaterThan(230));
    expect(page.r, greaterThan(200));
    expect(page.g, greaterThan(170));
    final ribbon = image.getPixel((image.width * .70).floor(), (image.height * .30).floor());
    expect(ribbon.a, greaterThan(230));
    expect(ribbon.r - ribbon.g, greaterThan(85));
  }

  test('only the exterior is cleared, preserving the original artwork', () {
    expect(original.width, 1254);
    expect(master.getPixel(0, 0).a, 0);
    for (final (x, y) in [(875, 370), (425, 420), (330, 960), (810, 1100)]) {
      final a = original.getPixel(x, y);
      final b = master.getPixel(x, y);
      expect([b.r, b.g, b.b, b.a], [a.r, a.g, a.b, a.a]);
    }
  });

  test('all five Android densities retain the ribbon and transparency', () {
    expect(icons.android.values.toList(), [48, 72, 96, 144, 192]);
    for (final side in icons.android.values) {
      checkArtwork(icons.resize(master, side));
    }
  });

  test('Windows ICO contains seven valid PNG frames', () {
    final bytes = icons.ico(master);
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
      checkArtwork(png!);
    }
  });
}
