import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../core/core.dart';
import '../../../models/imported_file.dart';
import '../../../widgets/import_drop_zone.dart';
import '../../../widgets/screen_header.dart';
import '../../../widgets/segmented_tab_bar.dart';

/// الجزء العلوي من الشاشة الرئيسية: العنوان، التابين،
/// وصندوق اختيار الملف.
class HomeTopSection extends StatelessWidget {
  const HomeTopSection({
    required this.isEncrypt,
    required this.tabIndex,
    required this.onTabChanged,
    required this.pickedFile,
    required this.onPickFile,
    this.restoredBytes,
    this.restoredName,
    super.key,
  });

  /// هل التاب المفتوح هو تاب التشفير؟
  final bool isEncrypt;

  /// رقم التاب المفتوح.
  final int tabIndex;

  /// بيتنده وقت ما المستخدم يبدّل التاب.
  final ValueChanged<int> onTabChanged;

  /// الملف اللي المستخدم اختاره، لو فيه.
  final ImportedFile? pickedFile;

  /// الصورة اللي رجعت بعد فك تشفير ناجح، لو فيه.
  final Uint8List? restoredBytes;

  /// اسم الصورة المستعادة.
  final String? restoredName;

  /// بيتنده وقت ما المستخدم يدوس على صندوق الملف.
  final VoidCallback onPickFile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: AppSpacing.headerTop),
        ScreenHeader(
          title: isEncrypt ? 'Encrypt Image' : 'Decrypt Image',
          showBack: false,
        ),
        SizedBox(height: AppSpacing.tabBarTop),
        SegmentedTabBar(
          labels: const ['Encrypt', 'Decrypt'],
          selectedIndex: tabIndex,
          onChanged: onTabChanged,
        ),
        SizedBox(height: AppSpacing.dropZoneTop),
        Padding(
          padding: const EdgeInsets.all(17.5),
          child: ImportDropZone(
            emptyMark: isEncrypt
                ? Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Image.asset(
                      AppAssets.importPlaceholder,
                      width: 127,
                      height: AppSpacing.dropZoneLogoHeight,
                    ),
                  )
                : Image.asset(
                    AppAssets.importGlyph,
                    width: AppSpacing.dropZoneGlyphSize,
                    height: AppSpacing.dropZoneGlyphSize,
                  ),
            title: isEncrypt ? 'Import image' : 'Import Encrypted Package',
            subtitle: isEncrypt
                ? 'Choose a photo from your device'
                : 'Choose your encrypted file',
            selectedFile: pickedFile,
            restoredBytes: restoredBytes,
            restoredName: restoredName,
            onTap: onPickFile,
            subtitleStyle: isEncrypt
                ? null
                : AppTextStyles.dropZoneSubtitleDecrypt,
          ),
        ),
      ],
    );
  }
}
