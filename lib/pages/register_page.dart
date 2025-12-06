import 'package:flutter/material.dart';
import '../widgets/text_field.dart';
import '../routes.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, AppRoutes.profile, arguments: {
        'fullName': _fullName.text.trim(),
        'email': _email.text.trim(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'Регистрация',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ФИО
                    CustomTextFormField(
                      inputType: InputFieldType.fullName,
                      labelText: 'ФИО',
                      hintText: 'ФИО',
                      prefixIcon: Icons.person_outline,
                      controller: _fullName,
                      textInputAction: TextInputAction.next,
                      onSubmittedNext: () => FocusScope.of(context).nextFocus(),
                    ),
                    const SizedBox(height: 12),

                    // Email
                    CustomTextFormField(
                      inputType: InputFieldType.email,
                      labelText: 'Email',
                      hintText: 'Email',
                      prefixIcon: Icons.email_outlined,
                      controller: _email,
                      textInputAction: TextInputAction.next,
                      onSubmittedNext: () => FocusScope.of(context).nextFocus(),
                    ),
                    const SizedBox(height: 12),

                    // Пароль
                    CustomTextFormField(
                      inputType: InputFieldType.password,
                      labelText: 'Пароль',
                      hintText: 'Пароль',
                      prefixIcon: Icons.admin_panel_settings_outlined,
                      controller: _password,
                      textInputAction: TextInputAction.next,
                      onSubmittedNext: () => FocusScope.of(context).nextFocus(),
                    ),
                    const SizedBox(height: 12),

                    // Подтверждение пароля
                    CustomTextFormField(
                      inputType: InputFieldType.confirmPassword,
                      labelText: 'Повторите пароль',
                      hintText: 'Повторите пароль',
                      prefixIcon: Icons.verified_user_outlined,
                      controller: _confirm,
                      compareWith: _password,
                      textInputAction: TextInputAction.done,
                      onSubmittedNext: _submit,
                    ),

                    const SizedBox(height: 20),

                    // Кнопка
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(48),
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: const Text('Зарегистрироваться'),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Нижняя строка: Войти
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Уже есть аккаунт? '),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                          child: Text(
                            'Войдите',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}