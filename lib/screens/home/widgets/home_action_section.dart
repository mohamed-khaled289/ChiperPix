import 'package:flutter/material.dart';

import '../../../core/core.dart';
import '../../../widgets/password_field.dart';
import '../../../widgets/primary_gradient_button.dart';
import 'decrypt_success_strip.dart';

/// الجزء السفلي من الشاشة الرئيسية: كلمة السر، زر الحركة،
/// وسطر النجاح بعد فك التشفير.
class HomeActionSection extends StatelessWidget {
  const HomeActionSection({
    required this.isEncrypt,
    required this.passwordController,
    required this.isWorking,
    required this.showSuccess,
    required this.onSubmit,
    super.key,
  });

  /// هل التاب المفتوح هو تاب التشفير؟
  final bool isEncrypt;

  /// حقل كلمة السر اللي بيملكه الـ controller.
  final TextEditingController passwordController;

  /// هل فيه عملية شغالة؟ الزر بيعرض دايرة تحميل.
  final bool isWorking;

  /// هل نعرض سطر النجاح تحت الزر؟
  final bool showSuccess;

  /// بيتنده وقت ما المستخدم يدوس على الزر.
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showSuccess) ...[
          const DecryptSuccessStrip(),
          SizedBox(height: AppSpacing.passwordFieldTopGap),
        ],
        PasswordField(controller: passwordController),
        SizedBox(height: AppSpacing.actionButtonTopGap),
        PrimaryGradientButton(
          label: isEncrypt ? 'Encrypt Image' : 'Decrypt Image',
          icon: AppIcons.lockFilled,
          gradient: AppColors.actionButtonGradient,
          isLoading: isWorking,
          onPressed: onSubmit,
        ),
        SizedBox(height: AppSpacing.bottomSafeGap),
      ],
    );
  }
}
