import 'dart:ui' show PlatformDispatcher;
import 'package:material_ui/material_ui.dart';
import 'app/app.dart';
import 'core/diagnostics.dart';
import 'storage/preferences_database.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final log = Diagnostics()..record(EventCode.started);
  FlutterError.onError = (_) => log.record(EventCode.frameworkError);
  PlatformDispatcher.instance.onError = (_, _) {
    log.record(EventCode.asyncError);
    return true;
  };
  ErrorWidget.builder = (_) => const ColoredBox(
    color: Color(0xff3d2c24),
    child: Center(child: Icon(Icons.error_outline, color: Colors.white, textDirection: TextDirection.ltr)),
  );
  runApp(Startup(open: openPreferences, log: log));
}
