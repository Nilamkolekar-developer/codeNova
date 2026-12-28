import 'package:flutter/material.dart';

/// Two parts side by side on a wide screen, one below the other on a phone.
class TwoColumns extends StatelessWidget {
  final Widget left;
  final Widget right;
  final bool isStacked;
  final bool isRightFirst;
  final int leftFlex;
  final int rightFlex;
  final double gap;
  final CrossAxisAlignment alignment;

  const TwoColumns({
    super.key,
    required this.left,
    required this.right,
    required this.isStacked,
    this.isRightFirst = false,
    this.leftFlex = 1,
    this.rightFlex = 1,
    this.gap = 56,
    this.alignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    if (isStacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          isRightFirst ? right : left,
          const SizedBox(height: 32),
          isRightFirst ? left : right,
        ],
      );
    }
    return Row(
      crossAxisAlignment: alignment,
      children: [
        Expanded(flex: leftFlex, child: left),
        SizedBox(width: gap),
        Expanded(flex: rightFlex, child: right),
      ],
    );
  }
}
