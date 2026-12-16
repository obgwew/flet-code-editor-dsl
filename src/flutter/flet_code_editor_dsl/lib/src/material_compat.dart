import 'package:flutter/material.dart';

/// Flet < 1.1 runs on `package:flutter/material.dart`. Flet 1.1+ moved to the
/// separate `material_ui` package, so the Theme, Material and
/// MaterialLocalizations that this editor (and re_editor) look up are missing.
/// This widget supplies them only in that case.
///
/// Limits under 1.1+: the app's color scheme is not inherited (only light or
/// dark), and the built-in menu labels are in English.
class EditorMaterialScope extends StatelessWidget {
  final Widget child;
  final Brightness? brightness;

  const EditorMaterialScope({super.key, required this.child, this.brightness});

  @override
  Widget build(BuildContext context) {
    final existing = Localizations.of<MaterialLocalizations>(
      context,
      MaterialLocalizations,
    );
    if (existing != null) return child;
    return Localizations.override(
      context: context,
      delegates: const [_AnyLocaleMaterialDelegate()],
      child: Theme(
        data: ThemeData(brightness: brightness ?? hostBrightness(context)),
        child: Material(type: MaterialType.transparency, child: child),
      ),
    );
  }
}

/// Light or dark, judged from the host's default text color.
Brightness hostBrightness(BuildContext context) {
  final color = DefaultTextStyle.of(context).style.color;
  if (color == null) return MediaQuery.platformBrightnessOf(context);
  return color.computeLuminance() > 0.5 ? Brightness.dark : Brightness.light;
}

// DefaultMaterialLocalizations.delegate accepts only "en"; an Arabic (or any
// other) app locale would otherwise be left without localizations.
class _AnyLocaleMaterialDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _AnyLocaleMaterialDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(_AnyLocaleMaterialDelegate old) => false;
}
