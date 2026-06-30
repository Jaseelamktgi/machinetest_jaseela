import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machinetest_jaseela/app/authentication/presentation/register/register_cubit.dart';
import 'package:machinetest_jaseela/app/home/presentation/home_screen.dart';
import 'package:machinetest_jaseela/core/extensions/margin_extn.dart';
import 'package:machinetest_jaseela/core/theme/colors.dart';
import 'package:machinetest_jaseela/core/widgets/app_custom_button.dart';
import 'package:machinetest_jaseela/core/widgets/app_text.dart';
import 'package:machinetest_jaseela/core/widgets/custom_field.dart';
import 'package:machinetest_jaseela/core/widgets/social_buttons.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _goToHome() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  void _onRegisterPressed() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      _goToHome();
    }
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Please enter your email';
    final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
    if (!regex.hasMatch(email)) return 'Enter a valid email';
    return null;
  }

  String? _validatePhone(String? value) {
    final phone = value?.trim() ?? '';
    if (phone.isEmpty) return 'Please enter your mobile number';
    if (phone.length < 10) return 'Enter a valid mobile number';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? _validateConfirm(String? value) {
    if (value == null || value.isEmpty) return 'Please re-enter your password';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocBuilder<RegisterCubit, RegisterState>(
          builder: (context, state) {
            final cubit = context.read<RegisterCubit>();
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: AppText.click(
                        'Skip',
                        size: 14,
                        weight: FontWeight.w600,
                        color: AppColors.grey,
                        onTap: _goToHome,
                      ),
                    ),
                    12.hBox,

                    AppText(
                      'Welcome',
                      size: 30,
                      weight: FontWeight.w800,
                      color: AppColors.brandYellow,
                    ),
                    6.hBox,
                    AppText(
                      'Register',
                      size: 22,
                      weight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                    28.hBox,

                    _label('E mail'),
                    customField(
                      controller: _emailController,
                      hint: 'Enter your E mail',
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                    ),
                    8.hBox,

                    _label('Phone Number'),
                    customField(
                      controller: _phoneController,
                      hint: 'Enter your Mobile Number',
                      keyboardType: TextInputType.phone,
                      validator: _validatePhone,
                    ),
                    8.hBox,

                    _label('Password'),
                    customField(
                      controller: _passwordController,
                      hint: 'Enter your Password',
                      obscure: state.obscurePassword,
                      validator: _validatePassword,
                      suffix: _eye(state.obscurePassword, cubit.togglePassword),
                    ),
                    8.hBox,

                    _label('Confirm Password'),
                    customField(
                      controller: _confirmController,
                      hint: 'Re enter your Password',
                      obscure: state.obscureConfirm,
                      validator: _validateConfirm,
                      suffix: _eye(state.obscureConfirm, cubit.toggleConfirm),
                    ),
                    24.hBox,

                    AppCustomButton(
                      btntext: 'Register',
                      bgColor: AppColors.brandYellow,
                      color: AppColors.white,
                      radius: 12,
                      textSize: 17,
                      verticalPadding: 17,
                      onTap: _onRegisterPressed,
                    ),
                    24.hBox,

                    const OrDivider(text: 'Or Continue With'),
                    20.hBox,
                    const SocialButtonsRow(),
                    24.hBox,

                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppText(
                            'Already have an account? ',
                            size: 14,
                            color: AppColors.grey,
                          ),
                          AppText.click(
                            'Log In',
                            size: 14,
                            weight: FontWeight.w700,
                            color: AppColors.accentOrange,
                            onTap: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppText(
      text,
      size: 15,
      weight: FontWeight.w500,
      color: AppColors.black,
    ),
  );

  Widget _eye(bool obscured, VoidCallback onTap) => IconButton(
    onPressed: onTap,
    icon: Icon(
      obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      color: AppColors.brandYellow,
      size: 22,
    ),
  );
}
