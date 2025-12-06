import 'package:flutter/material.dart';

enum InputFieldType { fullName, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController controller;
  final TextEditingController? compareWith;
  final TextInputAction textInputAction;
  final VoidCallback? onSubmittedNext;

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.compareWith,
    this.textInputAction = TextInputAction.next,
    this.onSubmittedNext,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  String? _validator(String? value) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) return 'Поле не может быть пустым';

    switch (widget.inputType) {
      case InputFieldType.fullName:
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s-]+$');
        if (!reg.hasMatch(text)) {
          return 'Имя может содержать только буквы и пробелы';
        }
        return null;

      case InputFieldType.email:
        final reg = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
        if (!reg.hasMatch(text)) {
          return 'Введите корректный email';
        }
        return null;

      case InputFieldType.password:
        final reg = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[+_-])[A-Za-z\d+_-]{6,}$');
        if (!reg.hasMatch(text)) {
          return 'Пароль ≥6 символов, буквы, цифры и символы + _ -';
        }
        return null;

      case InputFieldType.confirmPassword:
        if (widget.compareWith == null) return 'Ошибка: отсутствует сравнение';
        if (text != widget.compareWith!.text.trim()) {
          return 'Пароли не совпадают';
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.inputType == InputFieldType.password ||
        widget.inputType == InputFieldType.confirmPassword;

    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword && _hidePassword,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: (_) => widget.onSubmittedNext?.call(),
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: Icon(widget.prefixIcon),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            _hidePassword ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () => setState(() {
            _hidePassword = !_hidePassword;
          }),
        )
            : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Colors.black, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
      validator: _validator,
    );
  }
}