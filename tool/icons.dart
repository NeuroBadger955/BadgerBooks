import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

const sourcePath = 'assets/branding/approved.webp';
const android = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192};

img.Image readApproved() {
  final source = img.decodeImage(File(sourcePath).readAsBytesSync());
  if (source == null || source.width != 1254 || source.height != 1254 ||
      source.numChannels != 4) {
    throw const FormatException('Expected the approved 1254 px RGBA artwork');
  }
  return source;
}

// Each row of this rounded tile is one continuous span. Ignore only
// exterior low-alpha pixels (a faint checkerboard in the source margin).
// Leave a pixel of antialiasing on each edge, keep all interior pixels.
img.Image tile(img.Image art) {
  final out = img.Image(width: art.width, height: art.height, numChannels: 4);
  for (var y = 0; y < art.height; y++) {
    var left = 0;
    var right = art.width - 1;
    while (left <= right && art.getPixel(left, y).a < 128) {
      left++;
    }
    if (left > right) continue;
    while (right > left && art.getPixel(right, y).a < 128) {
      right--;
    }
    for (var x = left > 0 ? left - 1 : 0; x <= right + 1 && x < art.width; x++) {
      out.setPixel(x, y, art.getPixel(x, y));
    }
  }
  return out;
}

// Average premultiplied colors so transparent pixels cannot produce a
// dark fringe. Work from the master at every size, never from a thumbnail.
img.Image resize(img.Image source, int side) {
  final result = img.Image(width: side, height: side, numChannels: 4);
  final scale = source.width / side;
  for (var y = 0; y < side; y++) {
    final y0 = (y * scale).round();
    final y1 = ((y + 1) * scale).round();
    for (var x = 0; x < side; x++) {
      final x0 = (x * scale).round();
      final x1 = ((x + 1) * scale).round();
      var a = 0, r = 0, g = 0, b = 0;
      for (var sy = y0; sy < y1; sy++) {
        for (var sx = x0; sx < x1; sx++) {
          final p = source.getPixel(sx, sy);
          final alpha = p.a.toInt();
          a += alpha;
          r += p.r.toInt() * alpha;
          g += p.g.toInt() * alpha;
          b += p.b.toInt() * alpha;
        }
      }
      if (a > 0) {
        result.setPixelRgba(x, y, (r / a).round(), (g / a).round(),
            (b / a).round(), (a / ((x1 - x0) * (y1 - y0))).round());
      }
    }
  }
  return result;
}

void writeAsset(String path, List<int> bytes) {
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(bytes);
}

// ICO directory of independent PNGs, preserving the original alpha channel.
Uint8List ico(img.Image source) {
  const sizes = [16, 24, 32, 48, 64, 128, 256];
  final header = ByteData(6 + sizes.length * 16);
  header.setUint16(2, 1, Endian.little);
  header.setUint16(4, sizes.length, Endian.little);
  final payload = BytesBuilder();
  for (var i = 0; i < sizes.length; i++) {
    final side = sizes[i];
    final png = img.encodePng(resize(source, side));
    final offset = 6 + 16 * i;
    header.setUint8(offset, side % 256);
    header.setUint8(offset + 1, side % 256);
    header.setUint16(offset + 4, 1, Endian.little);
    header.setUint16(offset + 6, 32, Endian.little);
    header.setUint32(offset + 8, png.length, Endian.little);
    header.setUint32(offset + 12, header.lengthInBytes + payload.length, Endian.little);
    payload.add(png);
  }
  return (BytesBuilder()..add(header.buffer.asUint8List())..add(payload.takeBytes())).takeBytes();
}

void main() {
  final master = tile(readApproved());
  for (final entry in android.entries) {
    writeAsset(
      'android/app/src/main/res/mipmap-${entry.key}/ic_launcher.png',
      img.encodePng(resize(master, entry.value)),
    );
  }
  writeAsset('windows/runner/resources/app_icon.ico', ico(master));
  stdout.writeln('Approved book icon: 5 Android PNGs and 7 Windows ICO frames');
}
