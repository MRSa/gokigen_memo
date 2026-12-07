/// アプリ設定エンティティ
class AppSettings {
  final bool showRuledLines;
  final String ruledLineColor;
  final int ruledLineThickness;
  final double defaultFontSize;
  final String themeMode;
  final String? locale;

  const AppSettings({
    this.showRuledLines = true,
    this.ruledLineColor = '#B3D4E6',
    this.ruledLineThickness = 1,
    this.defaultFontSize = 16.0,
    this.themeMode = 'system',
    this.locale,
  });

  AppSettings copyWith({
    bool? showRuledLines,
    String? ruledLineColor,
    int? ruledLineThickness,
    double? defaultFontSize,
    String? themeMode,
    String? locale,
  }) {
    return AppSettings(
      showRuledLines: showRuledLines ?? this.showRuledLines,
      ruledLineColor: ruledLineColor ?? this.ruledLineColor,
      ruledLineThickness: ruledLineThickness ?? this.ruledLineThickness,
      defaultFontSize: defaultFontSize ?? this.defaultFontSize,
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }

  Map<String, dynamic> toJson() => {
        'showRuledLines': showRuledLines,
        'ruledLineColor': ruledLineColor,
        'ruledLineThickness': ruledLineThickness,
        'defaultFontSize': defaultFontSize,
        'themeMode': themeMode,
        'locale': locale,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        showRuledLines: json['showRuledLines'] as bool? ?? true,
        ruledLineColor: json['ruledLineColor'] as String? ?? '#B3D4E6',
        ruledLineThickness: json['ruledLineThickness'] as int? ?? 1,
        defaultFontSize: (json['defaultFontSize'] as num? ?? 16.0).toDouble(),
        themeMode: json['themeMode'] as String? ?? 'system',
        locale: json['locale'] as String?,
      );
}
