import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../core/diagnostics.dart';
import '../core/strings.dart';
import 'session.dart';

class DiagnosticsPage extends ConsumerWidget {
  const DiagnosticsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final log = ref.watch(sessionProvider).log;
    final exported = log.export();
    final s = Strings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.diagnostics)),
      body: SafeArea(child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(padding: const EdgeInsets.all(24), children: [
          Text(s.privacy),
          const SizedBox(height: 20),
          SelectableText(exported, style: const TextStyle(fontFamily: 'monospace')),
          const SizedBox(height: 24),
          Align(alignment: Alignment.centerLeft, child: FilledButton.icon(
            icon: const Icon(Icons.copy_outlined), label: Text(s.copy),
            onPressed: () async {
              var message = s.copied;
              try {
                await Clipboard.setData(ClipboardData(text: exported));
              } catch (_) {
                log.record(EventCode.clipboardError);
                message = s.copyFailed;
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              }
            },
          )),
        ]),
      ))),
    );
  }
}
