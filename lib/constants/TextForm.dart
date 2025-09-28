import 'package:flutter/material.dart';

class TextForm extends StatefulWidget {
  final IconData icon;
  final bool obscureText;
  final TextInputType mykey;
  final String labeText;
  final Function(String) validation;
  final Function(String) press;
  final bool showVisibilityToggle;

  const TextForm({
    Key? key,
    required this.icon,
    required this.obscureText,
    required this.mykey,
    required this.labeText,
    required this.validation,
    required this.press,
    this.showVisibilityToggle = false,
  }) : super(key: key);

  @override
  _TextFormState createState() => _TextFormState();
}

class _TextFormState extends State<TextForm> {
  bool _obscureText = true;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      obscureText: _obscureText,
      keyboardType: widget.mykey,
      decoration: InputDecoration(
        labelText: widget.labeText,
        labelStyle: TextStyle(color: Colors.white70),
        prefixIcon: Icon(widget.icon, color: Colors.white70),
        suffixIcon: widget.showVisibilityToggle
            ? IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off : Icons.visibility,
            color: Colors.white70,
          ),
          onPressed: _toggleVisibility,
        )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white54),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10),
        ),
        fillColor: Colors.white.withOpacity(0.1),
        filled: true,
      ),
      style: TextStyle(color: Colors.white),
      onChanged: (value) {
        widget.press(value);
      },
      validator: (value) {
        return widget.validation(value ?? '');
      },
    );
  }
}