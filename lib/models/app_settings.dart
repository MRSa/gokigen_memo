/// アプリ設定エンティティ
class AppSettings {
  final bool showRuledLines;
  final String ruledLineColor;
  final int ruledLineThickness;
  final double defaultFontSize;
  final String themeMode;
  final String? locale;
  /// メモ一覧の並び順（SortOrder の名前文字列。再起動後も保持する）
  final String sortOrder;

  const AppSettings({
    this.showRuledLines = true,
    this.ruledLineColor = '#B3D4E6',
    this.ruledLineThickness = 1,
    this.defaultFontSize = 16.0,
    this.themeMode = 'system',
    this.locale,
    this.sortOrder = 'updatedAtDesc',
  });

  AppSettings copyWith({
    bool? showRuledLines,
    String? ruledLineColor,
    int? ruledLineThickness,
    double? defaultFontSize,
    String? themeMode,
    String? locale,
    bool clearLocale = false,
    String? sortOrder,
  }) {
    return AppSettings(
      showRuledLines: showRuledLines ?? this.showRuledLines,
      ruledLineColor: ruledLineColor ?? this.ruledLineColor,
      ruledLineThickness: ruledLineThickness ?? this.ruledLineThickness,
      defaultFontSize: defaultFontSize ?? this.defaultFontSize,
      themeMode: themeMode ?? this.themeMode,
      // copyWith の null 引数は「変更なし」を意味するため、
      // locale を null（システムに従う）に戻す場合は clearLocale を使う
      locale: clearLocale ? null : (locale ?? this.locale),
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  Map<String, dynamic> toJson() => {
        'showRuledLines': showRuledLines,
        'ruledLineColor': ruledLineColor,
        'ruledLineThickness': ruledLineThickness,
        'defaultFontSize': defaultFontSize,
        'themeMode': themeMode,
        'locale': locale,
        'sortOrder': sortOrder,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        showRuledLines: json['showRuledLines'] as bool? ?? true,
        ruledLineColor: json['ruledLineColor'] as String? ?? '#B3D4E6',
        ruledLineThickness: json['ruledLineThickness'] as int? ?? 1,
        defaultFontSize: (json['defaultFontSize'] as num? ?? 16.0).toDouble(),
        themeMode: json['themeMode'] as String? ?? 'system',
        locale: json['locale'] as String?,
        sortOrder: json['sortOrder'] as String? ?? 'updatedAtDesc',
      );
}
