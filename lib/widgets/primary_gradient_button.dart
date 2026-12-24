import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/core.dart';

/// الزر الرئيسي في التطبيق.
///
/// بياخد تدرّج لوني بدل لون واحد، فبيستخدم في زر الحركة
/// (Encrypt / Decrypt) وزر التحميل، والفرق بينهم في
/// الألوان والمقاس اللي بيتعرضوا بيه.
class PrimaryGradientButton extends StatelessWidget {
  const PrimaryGradientButton({
    required this.label,
    required this.onPressed,
    required this.gradient,
    this.icon,
    this.height,
    this.radius,
    this.minWidth,
    this.textStyle,
    this.isLoading = false,
    this.labelWidth,
    this.svgIcon,
    super.key,
  });

  final String label;

  /// لو null الزر بيبقى مقفول وشكله باهت.
  final VoidCallback? onPressed;

  final Gradient gradient;
  final IconData? icon;

  /// مقاسات الزر. لما تيجي null بناخد مقاس زر الحركة
  /// الافتراضي من AppSpacing، وزر التحميل بيبعت مقاسه.
  final double? height;
  final double? radius;
  final double? minWidth;
  final TextStyle? textStyle;

  /// بيرسم دايرة صغيرة مكان الأيقونة وقت الشغل.
  final bool isLoading;

  /// عرض ثابت للنص عشان الأيقونة والكلام ما يتحركوش
  /// لما النص يتغير بين التابين.
  final double? labelWidth;

  /// أيقونة SVG أصلية بدل أيقونة Material.
  final String? svgIcon;

  bool get _isEnabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final iconData = icon;
    final buttonHeight = height ?? AppSpacing.actionButtonHeight;
    final buttonRadius = radius ?? AppSpacing.actionButtonRadius;
    final buttonMinWidth = minWidth ?? AppSpacing.actionButtonMinWidth;

    return Opacity(
      opacity: _isEnabled ? 1 : 0.45,
      child: GestureDetector(
        onTap: _isEnabled ? onPressed : null,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: buttonHeight,
          constraints: BoxConstraints(minWidth: buttonMinWidth),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.actionButtonPadding,
          ),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(buttonRadius),
            border: Border.all(color: AppColors.black),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                SizedBox(
                  width: AppSpacing.loadingIndicatorSize,
                  height: AppSpacing.loadingIndicatorSize,
                  child: CircularProgressIndicator(
                    strokeWidth: AppSpacing.loadingIndicatorStroke,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.onPrimary,
                    ),
                  ),
                )
              else if (svgIcon != null) ...[
                SvgPicture.asset(
                  svgIcon!,
                  width: AppSpacing.actionIconSize,
                  height: AppSpacing.actionIconSize,
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: AppSpacing.actionIconGap),
              ] else if (iconData != null) ...[
                Icon(
                  iconData,
                  size: AppSpacing.actionIconSize,
                  color: AppColors.white,
                ),
                SizedBox(width: AppSpacing.actionIconGap),
              ],
              if (labelWidth != null)
                SizedBox(
                  width: labelWidth,
                  child: Text(
                    label,
                    style: textStyle ?? AppTextStyles.actionButton,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                  ),
                )
              else
                Flexible(
                  child: Text(
                    label,
                    style: textStyle ?? AppTextStyles.actionButton,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
