import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/memo_provider.dart';
import '../services/import_export_service.dart';
import '../services/memo_exporter.dart';

/// インポート/エクスポートダイアログ
Future<void> showImportExportDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (ctx) => const _ImportExportDialog(),
  );
}

class _ImportExportDialog extends StatelessWidget {
  const _ImportExportDialog();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final memo = context.read<MemoProvider>().currentMemo;
    return AlertDialog(
      title: Text(l10n.importExport),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (memo != null) ...[
              _buildButton(context, Icons.file_download, l10n.exportJson,
                  () => _export(context, () => MemoExporter().exportJson(memo))),
              const SizedBox(height: 8),
              _buildButton(context, Icons.description, l10n.exportText,
                  () => _export(context, () => MemoExporter().exportText(memo))),
              const SizedBox(height: 8),
            ],
            _buildButton(context, Icons.file_upload, l10n.import,
                () => _import(context)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.close),
        ),
      ],
    );
  }

  Widget _buildButton(BuildContext context, IconData icon, String label,
      VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: FilledButton.tonalIcon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: onPressed,
      ),
    );
  }

  /// エクスポート処理を実行し、成否を SnackBar で通知する
  Future<void> _export(BuildContext context, Future<void> Function() action) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportSuccess), duration: Duration(microseconds: 1500)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportFailed), duration: Duration(microseconds: 2000)));
    }
  }

  Future<void> _import(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final files = await FilePicker.pickFiles(dialogTitle: l10n.selectFile);
    if (files.isEmpty) return;
    final service = ImportExportService();
    var imported = 0;
    for (final file in files) {
      try {
        final bytes = await file.readAsBytes();
        final content = utf8.decode(bytes);
        final memo = file.name.endsWith('.json')
            ? service.importJson(content)
            : service.importText(content);
        final updated = memo.copyWith(
          title: file.name,
          subtitle: file.path ?? '',
        );
        if (!context.mounted) return;
        await context.read<MemoProvider>().importMemo(updated);
        imported++;
      } catch (_) {
        // 1ファイルでも失敗したら失敗として通知する
        if (!context.mounted) return;
        messenger.showSnackBar(SnackBar(content: Text(l10n.importFailed), duration: Duration(microseconds: 2000)));
        return;
      }
    }
    if (!context.mounted) return;
    messenger.showSnackBar(SnackBar(content: Text(l10n.importSuccess(imported)), duration: Duration(microseconds: 1500)));
  }
}