import 'dart:convert';
import 'dart:io';

// Prepare redistributable notices from the exact resolved package cache.
// Include tooling licences too. No package is downloaded by this script.
Future<void> main() async {
  final config = File('.dart_tool/package_config.json');
  final data = jsonDecode(await config.readAsString()) as Map<String, dynamic>;
  final packages = (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>();
  final output = StringBuffer('BadgerBooks 0.1.0\n\n');
  output.writeln('Flutter, Dart SDK packages and native runner templates');
  output.writeln(await File('docs/licenses/Flutter.txt').readAsString());
  output.writeln(await File('docs/licenses/Dart.txt').readAsString());
  output.writeln('SQLite engine: public domain. https://sqlite.org/copyright.html');
  output.writeln('Component license texts for this build including tooling follow.');
  final lock = await File('pubspec.lock').readAsString();
  final hosted = RegExp(r'^  (\w+):\n    dependency: [^\n]+\n    description:\n      name: \w+\n      sha256: [^\n]+\n      url: [^\n]+\n    source: hosted\n    version: "([^"]+)"', multiLine: true)
      .allMatches(lock.replaceAll('\r\n', '\n'));
  var count = 0;
  for (final match in hosted) {
    final name = match[1]!;
    final version = match[2]!;
    final package = packages.singleWhere((p) => p['name'] == name);
    final root = config.absolute.uri.resolve(package['rootUri'] as String);
    final directory = Directory.fromUri(root);
    final licenses = directory.listSync().whereType<File>().where((f) =>
      RegExp(r'^(license|licence|copying|notice)([._-].*)?$', caseSensitive: false)
        .hasMatch(f.uri.pathSegments.last)).toList()
      ..sort((a,b) => a.path.compareTo(b.path));
    if (licenses.isEmpty) throw StateError('Missing notice for $name');
    output.writeln('\n-------------- $name $version --------------');
    for (final file in licenses) {
      final body = await file.readAsString();
      if (body.trim().isEmpty) throw StateError('Empty notice for $name');
      output.writeln(body);
    }
    count++;
  }
  if (count == 0 || count != RegExp(r'^    source: hosted', multiLine: true).allMatches(lock).length) {
    throw StateError('Unexpected lockfile format');
  }
  final target = File('build/THIRD_PARTY_NOTICES.txt');
  await target.parent.create(recursive: true);
  await target.writeAsString(output.toString());
  stdout.writeln('Collected license files for $count hosted packages');
}
