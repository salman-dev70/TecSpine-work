import 'package:flutter/material.dart';

class CommonTextField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final FocusNode node;

  const CommonTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.validator,
    this.obscureText = false, // true for password fields
    required this.controller,
    required this.node,
  });

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText; // initially as passed
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      obscureText: _obscureText,
      controller: widget.controller,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        label: Text(widget.label, style: const TextStyle(color: Colors.black)),
        prefixIcon: Icon(widget.prefixIcon, color: Colors.black),
        suffixIcon:
            widget.obscureText
                ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
                : null,
        hint: Text(widget.hint, style: const TextStyle(color: Colors.black)),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2.0),
        ),
      ),
    );
  }
}
