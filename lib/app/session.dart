import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/diagnostics.dart';
import '../settings/domain/preferences.dart';

final class Session {
  const Session(this.store, this.initial, this.log);
  final PreferenceStore store;
  final Preferences initial;
  final Diagnostics log;
}

typedef OpenStore = Future<PreferenceStore> Function();

Future<Session?> connect(OpenStore open, Diagnostics log) async {
  PreferenceStore? store;
  try {
    store = await open();
    final initial = await store.load();
    log.record(EventCode.ready);
    return Session(store, initial, log);
  } catch (_) {
    log.record(EventCode.storageOpenFailed);
    try {
      await store?.close();
    } catch (_) {
      log.record(EventCode.asyncError);
    }
    return null;
  }
}

final sessionProvider = Provider<Session>((ref) => throw StateError('Missing session'));

final preferencesProvider = NotifierProvider<PreferenceController, Preferences>(
  PreferenceController.new,
);

final class PreferenceController extends Notifier<Preferences> {
  bool _saving = false;

  @override
  Preferences build() => ref.watch(sessionProvider).initial;

  Future<bool> updatePreferences(Preferences next) async {
    if (_saving) return false;
    _saving = true;
    final session = ref.read(sessionProvider);
    try {
      await session.store.save(next);
      if (ref.mounted) state = next;
      return true;
    } catch (_) {
      session.log.record(EventCode.storageWriteFailed);
      return false;
    } finally {
      _saving = false;
    }
  }
}
