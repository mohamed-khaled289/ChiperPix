import 'package:flutter/material.dart';

import '../core/core.dart';

/// شريط التبديل بين تشفير الصورة وفك تشفيرها.
///
/// التاب المفتوح بياخد اللون البنفسجي، والمقفول بياخد
/// الرمادي الغامق، والاتنين بنفس الارتفاع والزوايا.
class SegmentedTabBar extends StatelessWidget {
  const SegmentedTabBar({
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    super.key,
  });

  /// أسماء التابات بالترتيب.
  final List<String> labels;

  /// رقم التاب المفتوح حاليًا.
  final int selectedIndex;

  /// بيتنده وقت ما المستخدم يدوس على تاب.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSpacing.tabBarHeight,
      padding: EdgeInsets.all(AppSpacing.tabBarPadding),
      decoration: BoxDecoration(
        color: AppColors.tabInactive.withValues(alpha: 0.5725),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          for (var index = 0; index < labels.length; index++) ...[
            if (index > 0) SizedBox(width: AppSpacing.tabBarGap),
            Expanded(
              child: _Tab(
                label: labels[index],
                isSelected: index == selectedIndex,
                onTap: () => onChanged(index),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppDurations.short,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? null : Colors.transparent,
          gradient: isSelected ? AppColors.purpleGradient : null,
          borderRadius: BorderRadius.circular(AppSpacing.tabRadius),
        ),
        child: Text(label, style: AppTextStyles.tabLabel),
      ),
    );
  }
}
