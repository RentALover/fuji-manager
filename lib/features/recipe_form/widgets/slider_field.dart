import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';

class SliderField extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final void Function(double) onChanged;
  final String? valueLabel;

  const SliderField({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    this.divisions,
    required this.onChanged,
    this.valueLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: GoogleFonts.notoSansSc(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: FujiColors.textMuted)),
            Text(
              valueLabel ?? value.round().toString(),
              style: GoogleFonts.notoSansSc(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: FujiColors.primary,
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${min.round()}', style: _minMaxStyle),
            Text('${max.round()}', style: _minMaxStyle),
          ],
        ),
      ],
    );
  }

  TextStyle get _minMaxStyle =>
      GoogleFonts.notoSansSc(fontSize: 10, color: FujiColors.textMuted);
}
