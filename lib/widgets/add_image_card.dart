import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/core.dart';
import '../models/imported_file.dart';

/// كارت Add An Image من screen 5: اختيارين، تصوير
/// بالكاميرا أو استيراد من المعرض.
class AddImageCard extends StatelessWidget {
  const AddImageCard({
    required this.onTakePhoto,
    required this.onImport,
    this.selectedFile,
    super.key,
  });

  final VoidCallback onTakePhoto;
  final VoidCallback onImport;

  /// الصورة المختارة، لو فيه: بتتعرض مكان الاختيارين.
  final ImportedFile? selectedFile;

  @override
  Widget build(BuildContext context) {
    final file = selectedFile;
    return Container(
      height: AppSpacing.addImageCardHeight,
      padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.tabInactive.withValues(alpha: 0.5725),
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(AppSpacing.addImageCardRadius),
      ),
      child: file != null
          ? GestureDetector(
              onTap: onImport,
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.memory(file.bytes, fit: BoxFit.contain),
                    ),
                  ),
                  SizedBox(height: 9.h),
                  Text(
                    '${file.name} — tap to change',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                const Text(
                  'Add An Image',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 24 / 16,
                  ),
                ),
                SizedBox(height: 14.h),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _OptionTile(
                          icon: AppAssets.cameraIcon,
                          title: 'Take Photo',
                          subtitle: 'Use Camera',
                          onTap: onTakePhoto,
                        ),
                      ),
                      SizedBox(width: AppSpacing.addImageTileGap),
                      Expanded(
                        child: _OptionTile(
                          icon: AppAssets.importImageIcon,
                          title: 'Import Image',
                          subtitle: 'From Gallery',
                          onTap: onImport,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: AppSpacing.addImageTileHeight,
        decoration: BoxDecoration(
          color: AppColors.tabInactive.withValues(alpha: 0.7333),
          border: Border.all(color: AppColors.cardBorder),
          borderRadius: BorderRadius.circular(AppSpacing.addImageTileRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 13.h),
            Image.asset(
              icon,
              width: AppSpacing.addImageIconSize,
              height: AppSpacing.addImageIconSize,
            ),
            SizedBox(height: 9.h),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                height: 24 / 12,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 8,
                color: Color(0xFFD6D6D6),
                height: 24 / 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
