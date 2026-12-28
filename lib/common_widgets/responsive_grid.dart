import 'package:flutter/material.dart';

/// Shows cards in rows with equal height.
///
/// [rowSizes] is the number of cards in each row, for example [2, 3].
/// Remaining cards use the last number.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final List<int> rowSizes;
  final double gap;

  const ResponsiveGrid({
    super.key,
    required this.children,
    required this.rowSizes,
    this.gap = 20,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = [];
    int index = 0;
    int row = 0;

    while (index < children.length) {
      final int size = row < rowSizes.length ? rowSizes[row] : rowSizes.last;
      final List<Widget> cells = [];
      for (int i = 0; i < size; i++) {
        final int position = index + i;
        if (i > 0) cells.add(SizedBox(width: gap));
        cells.add(
          Expanded(
            child: position < children.length
                ? children[position]
                : const SizedBox.shrink(),
          ),
        );
      }
      if (rows.isNotEmpty) rows.add(SizedBox(height: gap));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: cells,
          ),
        ),
      );
      index += size;
      row++;
    }

    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }
}
