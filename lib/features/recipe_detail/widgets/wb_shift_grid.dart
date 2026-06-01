import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

class WbShiftGrid extends StatelessWidget {
  final int r;
  final int b;

  const WbShiftGrid({super.key, required this.r, required this.b});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 19,
        ),
        itemCount: 19 * 19,
        itemBuilder: (context, index) {
          final col = (index % 19) - 9; // R axis
          final row = (index ~/ 19); // 0 = top (+B), 18 = bottom (-B)
          final bVal = 9 - row; // positive B = top rows
          final selected = col == r && bVal == b;
          return Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: selected
                    ? FujiColors.primary
                    : FujiColors.border,
                width: selected ? 1.5 : 0.2,
              ),
            ),
          );
        },
      ),
    );
  }
}
