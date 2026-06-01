import 'package:flutter/material.dart';

class EnumDropdownField<T extends Enum> extends StatelessWidget {
  final String label;
  final T? value;
  final List<T> values;
  final String Function(T) labelFn;
  final void Function(T) onChanged;
  final bool nullable;

  const EnumDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.values,
    required this.labelFn,
    required this.onChanged,
    this.nullable = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      items: [
        if (nullable)
          DropdownMenuItem<T>(
            value: null,
            child: const Text('未设置'),
          ),
        ...values.map((e) => DropdownMenuItem<T>(
              value: e,
              child: Text(labelFn(e)),
            )),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }
}
