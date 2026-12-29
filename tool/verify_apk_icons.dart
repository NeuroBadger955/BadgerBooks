import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'icons.dart' show android;

// Android may rewrite the PNG container, so compare the decoded RGBA pixels.
void main(List<String> args) {
  final badging = File(args[1]).readAsStringSync();
  for (final (i, entry) in android.entries.indexed) {
    final dpi = [160, 240, 320, 480, 640][i];
    final path = RegExp("application-icon-$dpi:'([^']+)'").firstMatch(badging)?.group(1);
    if (path == null) throw StateError('Missing launcher entry for $dpi dpi');
    final result = Process.runSync('unzip', ['-p', args[0], path], stdoutEncoding: null);
    if (result.exitCode != 0) throw StateError('Missing $path');
    final embedded = img.decodePng(Uint8List.fromList(result.stdout as List<int>));
    final expected = img.decodePng(File(
      'android/app/src/main/res/mipmap-${entry.key}/ic_launcher.png',
    ).readAsBytesSync())!;
    if (embedded == null || embedded.width != entry.value || embedded.height != entry.value) {
      throw StateError('Unexpected size at $dpi dpi');
    }
    for (final p in embedded) {
      final target = expected.getPixel(p.x, p.y);
      if (p.a != target.a || (p.a > 0 &&
          (p.r != target.r || p.g != target.g || p.b != target.b))) {
        throw StateError('Launcher icon mismatch for $dpi dpi at ${p.x},${p.y}');
      }
    }
    stdout.writeln('APK icon ${entry.value}px at $dpi dpi matches the approved PNG');
  }
}
