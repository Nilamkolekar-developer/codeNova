import 'package:codenova/themes/app_colors.dart';
import 'package:flutter/material.dart';

/// Heading with a plain first part and a gradient second part.
/// Every word is painted separately, so the gradient works on many lines.
class GradientTitle extends StatelessWidget {
  final String title;
  final String glowTitle;
  final TextStyle style;
  final bool isCentered;

  /// Cyan to pink words for dark banners, violet to magenta for white pages.
  final bool isOnDark;

  const GradientTitle({
    super.key,
    required this.title,
    required this.glowTitle,
    required this.style,
    this.isCentered = false,
    this.isOnDark = false,
  });

  Color _colorAt(List<Color> colors, double t) =>
      Color.lerp(colors.first, colors.last, t) ?? colors.first;

  @override
  Widget build(BuildContext context) {
    final List<String> words = title.split(' ');
    final List<Color> colors = isOnDark
        ? AppColors.glowColors
        : AppColors.beamColors;
    final List<String> glowWords = glowTitle.split(' ');

    return Semantics(
      header: true,
      label: '$title $glowTitle',
      child: ExcludeSemantics(
        child: Wrap(
          alignment: isCentered ? WrapAlignment.center : WrapAlignment.start,
          spacing: (style.fontSize ?? 40) * 0.26,
          children: [
            for (final String word in words) Text(word, style: style),
            for (int i = 0; i < glowWords.length; i++)
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => LinearGradient(
                  colors: [
                    _colorAt(colors, i / glowWords.length),
                    _colorAt(colors, (i + 1) / glowWords.length),
                  ],
                ).createShader(bounds),
                // Space below, so letters like y and p get colour till the end.
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: (style.fontSize ?? 40) * 0.14,
                  ),
                  child: Text(glowWords[i], style: style),
                ),
              ),
          ],
        ),
      ),
    );
  }
}