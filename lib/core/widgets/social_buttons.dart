import 'package:flutter/material.dart';
import 'package:machinetest_jaseela/core/theme/colors.dart';
import 'package:machinetest_jaseela/core/widgets/app_text.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(height: 1, color: AppColors.fieldBorder),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: AppText(text, size: 13, color: AppColors.grey),
        ),
        line,
      ],
    );
  }
}

class SocialButtonsRow extends StatelessWidget {
  const SocialButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SocialButton(
            child: Text(
              'G',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.blue.shade600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: _SocialButton(
            child: Icon(Icons.apple, size: 26, color: Colors.black),
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.fieldBorder),
      ),
      child: child,
    );
  }
}
