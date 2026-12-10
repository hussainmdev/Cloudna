import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

class CrockfordIdField extends StatelessWidget {
  final int length;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged;

  const CrockfordIdField({
    super.key,
    this.length = 8,
    this.onCompleted,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final defaultTheme = PinTheme(
      width: 44,
      height: 52,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'monospace',
        color: Colors.black87,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
    );

    final focusedTheme = defaultTheme.copyWith(
      decoration: defaultTheme.decoration!.copyWith(
        color: Colors.white,
        border: Border.all(color: Theme.of(context).primaryColor, width: 2),
      ),
    );

    return Pinput(
      crossAxisAlignment: .center,
      length: length,
      defaultPinTheme: defaultTheme,
      focusedPinTheme: focusedTheme,
      showCursor: true,

      keyboardType: TextInputType.text,

      textCapitalization: TextCapitalization.characters,

      inputFormatters: [
        _UpperCaseTextFormatter(),
        FilteringTextInputFormatter.allow(RegExp(r'[0-9A-HJ-KM-NP-TV-Za-hj-km-np-tv-z]')),
      ],

      onChanged: onChanged,
      onCompleted: onCompleted,
    );
  }
}

class _UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
