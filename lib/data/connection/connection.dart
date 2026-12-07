/// プラットフォームに応じた DB 接続を条件付き export で選択する。
///
/// - ネイティブ（dart:ffi 利用可）: [native.dart]
/// - Web（dart:js_interop 利用可）: [web.dart]
/// - それ以外: [unsupported.dart]
library;

export 'unsupported.dart'
    if (dart.library.ffi) 'native.dart'
    if (dart.library.js_interop) 'web.dart';
