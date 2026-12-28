import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

// A neutral temporary "B" for internal builds only. This is not brand art.
img.Image temporary() {
  final tile = img.Image(width: 256, height: 256, numChannels: 4);
  img.fill(tile, color: img.ColorRgba8(68, 72, 81, 255));
  const rows = ['11110','10001','10001','11110','10001','10001','11110'];
  for (var y = 0; y < 7; y++) {
    for (var x = 0; x < 5; x++) {
      if (rows[y][x] == '1') {
        img.fillRect(tile, x1: 78 + x*20, y1: 58 + y*20, x2: 97 + x*20,
          y2: 77 + y*20, color: img.ColorRgba8(255,255,255,255));
      }
    }
  }
  return tile;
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
    final png = img.encodePng(img.copyResize(source, width: side, interpolation: img.Interpolation.average));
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

void main(List<String> args) {
  final approved = File('assets/branding/approved.png');
  final img.Image source;
  if (approved.existsSync()) {
    final decoded = img.decodePng(approved.readAsBytesSync());
    if (decoded == null || decoded.width != decoded.height || decoded.width < 256) {
      throw const FormatException('Expected a square PNG of at least 256 px');
    }
    source = decoded;
  } else {
    if (!args.contains('--allow-placeholder')) {
      throw StateError('Approved PNG is missing. Internal builds may use --allow-placeholder.');
    }
    stdout.writeln('TEMPORARY ICON: neutral B');
    source = temporary();
  }
  const android = {'mdpi':48, 'hdpi':72, 'xhdpi':96, 'xxhdpi':144, 'xxxhdpi':192};
  for (final entry in android.entries) {
    final icon = img.copyResize(source, width: entry.value, interpolation: img.Interpolation.average);
    writeAsset('android/app/src/main/res/mipmap-${entry.key}/ic_launcher.png', img.encodePng(icon));
  }
  writeAsset('windows/runner/resources/app_icon.ico', ico(source));
}
