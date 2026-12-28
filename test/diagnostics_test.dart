import 'dart:convert';
import 'package:badgerbooks/core/diagnostics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('export is bounded, ordered and contains only event codes', () {
    final log = Diagnostics()..record(EventCode.started);
    for (var i = 0; i < Diagnostics.capacity - 1; i++) {
      log.record(EventCode.ready);
    }
    log.record(EventCode.storageWriteFailed);
    expect(jsonDecode(log.export()), {
      'schema': 1,
      'events': [...List<String>.filled(63, 'ready'), 'storageWriteFailed'],
    });
  });
}
