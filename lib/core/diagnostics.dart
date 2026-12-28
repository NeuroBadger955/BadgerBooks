import 'dart:collection';
import 'dart:convert';

enum EventCode { started, ready, storageOpenFailed, storageWriteFailed,
  frameworkError, asyncError, clipboardError }

/// The only accepted input is an enum. Paths, OS errors and book data
/// have no representation in the export schema.
final class Diagnostics {
  static const capacity = 64;
  final _events = Queue<EventCode>();

  void record(EventCode code) {
    if (_events.length == capacity) _events.removeFirst();
    _events.addLast(code);
  }

  String export() => jsonEncode({
    'schema': 1,
    'events': [for (final code in _events) code.name],
  });
}
