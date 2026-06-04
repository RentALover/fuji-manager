import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/theme.dart';

class WbShiftPicker extends StatelessWidget {
  final bool enabled;
  final int r;
  final int b;
  final void Function(int r, int b) onChanged;
  final VoidCallback onToggle;

  const WbShiftPicker({
    super.key,
    required this.enabled,
    required this.r,
    required this.b,
    required this.onChanged,
    required this.onToggle,
  });

  List<int> get _range =>
      List.generate(AppConstants.wbShiftMax - AppConstants.wbShiftMin + 1,
          (i) => AppConstants.wbShiftMin + i);

  String _signed(int v) => v > 0 ? '+$v' : '$v';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Toggle row
        Row(
          children: [
            Text('白平衡偏移',
                style: GoogleFonts.notoSansSc(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: FujiColors.textMuted)),
            const Spacer(),
            Switch(
              value: enabled,
              onChanged: (_) => onToggle(),
              activeColor: FujiColors.primary,
            ),
          ],
        ),
        if (enabled) ...[
          const SizedBox(height: 8),
          // R/B dropdowns row
          Row(
            children: [
              _ShiftDropdown(
                label: 'R',
                value: r,
                range: _range,
                displayFn: _signed,
                onChanged: (v) => onChanged(v, b),
              ),
              const SizedBox(width: 16),
              _ShiftDropdown(
                label: 'B',
                value: b,
                range: _range,
                displayFn: _signed,
                onChanged: (v) => onChanged(r, v),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => onChanged(0, 0),
                child: Text('重置',
                    style:
                        GoogleFonts.notoSansSc(color: FujiColors.textMuted)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Grid — constrained to available width
          LayoutBuilder(
            builder: (context, constraints) {
              final size = constraints.maxWidth;
              return SizedBox(
                width: size,
                height: size,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 19),
                  itemCount: 19 * 19,
                  itemBuilder: (context, index) {
                    final col = (index % 19) - 9;
                    final row = (index ~/ 19);
                    final bVal = 9 - row;
                    final rVal = col;
                    final isCenter = rVal == 0 && bVal == 0;
                    final isAxis = rVal == 0 || bVal == 0;
                    final selected = rVal == r && bVal == b;
                    return GestureDetector(
                      onTap: () => onChanged(rVal, bVal),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: selected
                                ? FujiColors.primary
                                : isAxis
                                    ? FujiColors.border
                                    : const Color(0x08FFFFFF),
                            width: selected ? 2 : (isAxis ? 0.5 : 0.2),
                          ),
                          color: _cellColor(rVal, bVal),
                        ),
                        child: (selected || isCenter)
                            ? Center(
                                child: Container(
                                  width: isCenter ? 3 : 8,
                                  height: isCenter ? 3 : 8,
                                  decoration: BoxDecoration(
                                    shape: isCenter ? BoxShape.circle : BoxShape.circle,
                                    color: isCenter
                                        ? Colors.grey
                                        : null,
                                    border: isCenter
                                        ? null
                                        : Border.all(
                                            color: (rVal.abs() < 3 &&
                                                    bVal.abs() < 3)
                                                ? Colors.white
                                                : Colors.black,
                                            width: 1.5,
                                          ),
                                  ),
                                ),
                              )
                            : null,
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Color _cellColor(int r, int b) {
    final warm = const Color(0xFFFFB888);
    final cool = const Color(0xFF88A8D8);
    final neutral = const Color(0xFF282218);

    final rRatio = (r + 9) / 18;
    final bRatio = (b + 9) / 18;

    Color base;
    if (rRatio > 0.5 && bRatio > 0.5) {
      base = Color.lerp(
          warm, const Color(0xFFE08870), (rRatio - 0.5 + bRatio - 0.5) / 2)!;
    } else if (rRatio < 0.5 && bRatio > 0.5) {
      base = Color.lerp(
          cool, const Color(0xFF6699CC), (0.5 - rRatio + bRatio - 0.5) / 2)!;
    } else if (rRatio > 0.5 && bRatio < 0.5) {
      base = Color.lerp(warm, neutral, (0.5 - bRatio) * 2)!;
    } else {
      base = Color.lerp(cool, neutral, (0.5 - bRatio) * 2)!;
    }

    final distFromCenter =
        ((rRatio - 0.5).abs() + (bRatio - 0.5).abs()) / 2;
    return Color.lerp(neutral, base, distFromCenter * 0.7)!;
  }
}

class _ShiftDropdown extends StatelessWidget {
  final String label;
  final int value;
  final List<int> range;
  final String Function(int) displayFn;
  final void Function(int) onChanged;

  const _ShiftDropdown({
    required this.label,
    required this.value,
    required this.range,
    required this.displayFn,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label,
            style: GoogleFonts.notoSansSc(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: FujiColors.primary)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: FujiColors.border, width: 0.5),
            color: FujiColors.surface,
          ),
          child: DropdownButton<int>(
            value: value,
            underline: const SizedBox.shrink(),
            style: GoogleFonts.notoSansSc(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface),
            items: range
                .map((v) => DropdownMenuItem(
                      value: v,
                      child: Text(displayFn(v)),
                    ))
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ],
    );
  }
}
