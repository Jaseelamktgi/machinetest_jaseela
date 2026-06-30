import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machinetest_jaseela/app/authentication/data/repositories/auth_repository.dart';
import 'package:machinetest_jaseela/app/authentication/presentation/login/login_cubit.dart';
import 'package:machinetest_jaseela/app/authentication/presentation/register/register_screen.dart';
import 'package:machinetest_jaseela/app/home/presentation/home_screen.dart';
import 'package:machinetest_jaseela/core/extensions/margin_extn.dart';
import 'package:machinetest_jaseela/core/theme/colors.dart';
import 'package:machinetest_jaseela/core/widgets/app_custom_button.dart';
import 'package:machinetest_jaseela/core/widgets/app_text.dart';
import 'package:machinetest_jaseela/core/widgets/custom_field.dart';
import 'package:machinetest_jaseela/core/widgets/social_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(AuthRepository()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController(text: 'demo@gmail.com');
  final _passwordController = TextEditingController(text: 'Pass@123');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().login(
        email: _emailController.text,
        password: _passwordController.text,
      );
    }
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Please enter your email';
    final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
    if (!regex.hasMatch(email)) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocConsumer<LoginCubit, LoginState>(
          listenWhen: (prev, curr) => prev.status != curr.status,
          listener: (context, state) {
            if (state.isSuccess) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => HomeScreen(email: state.email),
                ),
              );
            } else if (state.isFailure) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.accentOrange,
                    behavior: SnackBarBehavior.floating,
                    content: AppText(
                      state.errorMessage ?? 'Login failed',
                      color: AppColors.white,
                    ),
                  ),
                );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    40.hBox,
                    AppText(
                      'Welcome Back',
                      size: 30,
                      weight: FontWeight.w800,
                      color: AppColors.brandYellow,
                    ),
                    6.hBox,
                    AppText(
                      'Login',
                      size: 22,
                      weight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                    50.hBox,
                    AppText(
                      'E mail',
                      size: 16,
                      weight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                    8.hBox,
                    customField(
                      controller: _emailController,
                      hint: 'Enter your E mail',
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                    ),
                    8.hBox,
                    AppText(
                      'Password',
                      size: 16,
                      weight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                    8.hBox,
                    customField(
                      controller: _passwordController,
                      hint: 'Enter your Password',
                      obscure: state.obscurePassword,
                      validator: _validatePassword,
                      suffix: IconButton(
                        onPressed: context
                            .read<LoginCubit>()
                            .togglePasswordVisibility,
                        icon: Icon(
                          state.obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.brandYellow,
                          size: 22,
                        ),
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: AppText.click(
                        'Forgot Password ?',
                        size: 13,
                        weight: FontWeight.w600,
                        color: AppColors.accentOrange,
                        onTap: () {},
                      ),
                    ),
                    28.hBox,

                    AppCustomButton(
                      btntext: 'Login',
                      bgColor: AppColors.brandYellow,
                      color: AppColors.white,
                      radius: 12,
                      textSize: 17,
                      verticalPadding: 17,
                      isLoading: state.isLoading,
                      onTap: _onLoginPressed,
                    ),
                    28.hBox,

                    const OrDivider(text: 'Or Login With'),
                    22.hBox,

                    const SocialButtonsRow(),
                    28.hBox,

                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppText(
                            "Don't have an account? ",
                            size: 14,
                            color: AppColors.grey,
                          ),
                          AppText.click(
                            'Register',
                            size: 14,
                            weight: FontWeight.w700,
                            color: AppColors.accentOrange,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            ),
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
}
