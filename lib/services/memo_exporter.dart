import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import '../models/memo.dart';
import '../services/import_export_service.dart';

/// メモのエクスポート処理
class MemoExporter {
  Future<void> exportJson(Memo memo) async {
    final json = ImportExportService().exportJson(memo);
    await FilePicker.saveFile(
      dialogTitle: 'JSONとして保存',
      fileName: '${memo.title}.json',
      bytes: Uint8List.fromList(json.codeUnits),
    );
  }

  Future<void> exportText(Memo memo) async {
    final text = ImportExportService().exportText(memo);
    await FilePicker.saveFile(
      dialogTitle: 'テキストとして保存',
      fileName: '${memo.title}.txt',
      bytes: Uint8List.fromList(text.codeUnits),
    );
  }
}
