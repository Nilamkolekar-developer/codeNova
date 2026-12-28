import 'dart:async';

import 'package:codenova/themes/app_colors.dart';
import 'package:flutter/material.dart';

/// Gradient words that type and delete themselves one after another.
/// The height is fixed, so the page does not jump while typing.
class TypingText extends StatefulWidget {
  final List<String> words;
  final TextStyle style;

  const TypingText({super.key, required this.words, required this.style});

  @override
  State<TypingText> createState() => _TypingTextState();
}

class _TypingTextState extends State<TypingText> {
  static const Duration _typeSpeed = Duration(milliseconds: 90);
  static const Duration _deleteSpeed = Duration(milliseconds: 45);
  static const Duration _readTime = Duration(milliseconds: 1700);
  static const Duration _nextWord = Duration(milliseconds: 350);

  Timer? _timer;
  int _word = 0;
  int _letters = 0;
  bool _isDeleting = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _timer?.cancel();
      _timer = null;
      _letters = widget.words[_word].length;
    } else {
      _timer ??= Timer(_nextWord, _step);
    }
  }

  void _step() {
    if (!mounted) return;
    final int length = widget.words[_word].length;
    Duration wait;

    if (_isDeleting) {
      _letters--;
      wait = _deleteSpeed;
      if (_letters <= 0) {
        _letters = 0;
        _isDeleting = false;
        _word = (_word + 1) % widget.words.length;
        wait = _nextWord;
      }
    } else {
      _letters++;
      wait = _typeSpeed;
      if (_letters >= length) {
        _letters = length;
        _isDeleting = true;
        wait = _readTime;
      }
    }

    setState(() {});
    _timer = Timer(wait, _step);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.style.fontSize ?? 40;

    return ExcludeSemantics(
      child: SizedBox(
        height: size * 1.4,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => const LinearGradient(
                  colors: AppColors.glowColors,
                ).createShader(bounds),
                child: Padding(
                  padding: EdgeInsets.only(bottom: size * 0.14),
                  child: Text(
                    widget.words[_word].substring(0, _letters),
                    style: widget.style,
                    maxLines: 1,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 3,
                height: size * 0.95,
                color: AppColors.glowColors.last,
              ),
            ],
          ),
        ),
      ),
    );
  }
}