import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/editor_provider.dart';
import '../providers/memo_provider.dart';
import '../services/auto_save_service.dart';
import '../widgets/confirm_dialog.dart';

/// ショートカット用 Intent 定義
class NewMemoIntent extends Intent { const NewMemoIntent(); }
class SearchIntent extends Intent { const SearchIntent(); }
class ReplaceIntent extends Intent { const ReplaceIntent(); }
class SaveIntent extends Intent { const SaveIntent(); }
class DeleteMemoIntent extends Intent { const DeleteMemoIntent(); }
class FontIncreaseIntent extends Intent { const FontIncreaseIntent(); }
class FontDecreaseIntent extends Intent { const FontDecreaseIntent(); }

/// Ctrl+N: 新規メモ
class NewMemoAction extends ContextAction<NewMemoIntent> {
  @override
  Object? invoke(NewMemoIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    context.read<MemoProvider>().createMemo();
    return null;
  }
}

/// Ctrl+F: 検索
class SearchAction extends ContextAction<SearchIntent> {
  @override
  Object? invoke(SearchIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    final editor = context.read<EditorProvider>();
    editor.setSearching(!editor.isSearching);
    return null;
  }
}

/// Ctrl+H: 置換
class ReplaceAction extends ContextAction<ReplaceIntent> {
  @override
  Object? invoke(ReplaceIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    context.read<EditorProvider>().setSearching(true);
    return null;
  }
}

/// Ctrl+S: 手動保存
class SaveAction extends ContextAction<SaveIntent> {
  @override
  Object? invoke(SaveIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    context.read<AutoSaveService>().flush(
        () => context.read<MemoProvider>().updateCurrentContent(
            context.read<EditorProvider>().currentText));
    return null;
  }
}

/// Ctrl+Delete: メモ削除
class DeleteMemoAction extends ContextAction<DeleteMemoIntent> {
  @override
  Object? invoke(DeleteMemoIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    final provider = context.read<MemoProvider>();
    final memo = provider.currentMemo;
    if (memo == null) return null;
    final l10n = AppLocalizations.of(context);
    showConfirmDialog(
      context,
      title: l10n.deleteConfirmTitle,
      message: l10n.deleteConfirmMessage(memo.title),
      confirmLabel: l10n.move,
    ).then((confirmed) {
      if (confirmed) provider.deleteMemo(memo.id);
    });
    return null;
  }
}

/// フォントサイズ増減
class FontIncreaseAction extends ContextAction<FontIncreaseIntent> {
  @override
  Object? invoke(FontIncreaseIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    context.read<EditorProvider>().increaseFontSize();
    return null;
  }
}

class FontDecreaseAction extends ContextAction<FontDecreaseIntent> {
  @override
  Object? invoke(FontDecreaseIntent intent, [BuildContext? context]) {
    if (context == null) return null;
    context.read<EditorProvider>().decreaseFontSize();
    return null;
  }
}

/// キーボードショートカット定義
final Map<ShortcutActivator, Intent> kShortcuts = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.keyN, control: true): NewMemoIntent(),
  SingleActivator(LogicalKeyboardKey.keyF, control: true): SearchIntent(),
  SingleActivator(LogicalKeyboardKey.keyH, control: true): ReplaceIntent(),
  SingleActivator(LogicalKeyboardKey.keyS, control: true): SaveIntent(),
  SingleActivator(LogicalKeyboardKey.delete, control: true): DeleteMemoIntent(),
  SingleActivator(LogicalKeyboardKey.equal, control: true): FontIncreaseIntent(),
  SingleActivator(LogicalKeyboardKey.minus, control: true): FontDecreaseIntent(),
};