import 'package:material_ui/material_ui.dart';

class MyTextFormFieldWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure =false,
    this.customValidator,
    this.keyboardType = TextInputType.text,
    this.showClear = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;
  final bool showClear;

  final String? Function(String?)? customValidator;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.green[50],
        labelText: labelText,
        border: OutlineInputBorder(),
        suffixIcon: showClear
        ? IconButton(
          onPressed: () {
            controller.clear();
          },
          icon: Icon(Icons.clear),
        )
        :null,
      ),
      validator: customValidator ?? (value) {
        if (value == null || value.isEmpty) {
          return errorText;
        }
        return null;
      },
    );
  }
}