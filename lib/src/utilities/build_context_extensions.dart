import 'package:material_ui/material_ui.dart';
import 'package:userorient_flutter/src/logic/user_orient.dart';
import 'package:userorient_flutter/src/models/theme.dart';

extension BuildContextX on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  UserOrientColors? get _themeColors =>
      isDark ? UserOrient.theme?.dark : UserOrient.theme?.light;

  ColorScheme? get _colorScheme => _themeColors?.colorScheme;

  Color get backgroundColor =>
      _themeColors?.backgroundColor ??
      _colorScheme?.surface ??
      (isDark ? const Color(0xff1D1D1D) : Colors.white);

  Color get textColor =>
      _colorScheme?.onSurface ??
      (isDark ? const Color(0xffFAFAFA) : const Color(0xff2A2A2A));
  Color get secondaryTextColor =>
      _colorScheme?.onSurfaceVariant ??
      (isDark ? const Color(0xffB2B2B2) : const Color(0xffACAEAF));
  Color get borderColor =>
      _colorScheme?.outlineVariant ??
      (isDark ? const Color(0xff262626) : const Color(0xffF2F2F2));

  Color get votedColor =>
      _colorScheme?.primaryContainer ??
      (isDark ? const Color(0xff223027) : const Color(0xffEEFCF2));
  Color get unvotedColor =>
      _colorScheme?.surfaceContainerLow ??
      (isDark ? const Color(0xff2C2C2C) : const Color(0xffF7F7F7));
  Color get votedArrowColor =>
      _colorScheme?.primary ??
      (isDark ? const Color(0xff52DF82) : const Color(0xff52DF82));

  Color get buttonColor =>
      _themeColors?.accentColor ??
      _colorScheme?.primary ??
      (isDark ? const Color(0xffFAFAFA) : const Color(0xff2A2A2A));

  Color get buttonTextColor =>
      _colorScheme != null && buttonColor == _colorScheme!.primary
      ? _colorScheme!.onPrimary
      : buttonColor.computeLuminance() < 0.5
      ? Colors.white
      : Colors.black;

  Color get unvotedContainerColor =>
      _colorScheme?.surfaceContainerHigh ??
      (isDark
          ? const Color(0xffB2B2B2).withValues(alpha: .1)
          : const Color(0xffE9EAEE).withValues(alpha: .75));
  Color get votedContainerColor => buttonColor;
  Color get completedContainerColor =>
      _colorScheme?.tertiaryContainer ??
      (isDark ? const Color(0xff223027) : const Color(0xffDCF9E6));
  Color get tabsBackgroundColor =>
      _colorScheme?.surfaceContainer ??
      (isDark ? const Color(0xff121212) : const Color(0xffFAFAFA));
  Color get textFieldFillColor =>
      _colorScheme?.surfaceContainerLowest ??
      (isDark ? const Color(0xff2A2A2A) : const Color(0xffFAFAFA));
  Color get skeletonColor =>
      _colorScheme?.surfaceContainerHighest ??
      (isDark ? const Color(0xff3D3D3D) : const Color(0xffE9EAEE));
}
