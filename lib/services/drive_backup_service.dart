import 'dart:io';

import 'package:share_plus/share_plus.dart';

class DriveBackupService {
  Future<String> connect() async {
    return 'الربط السهل جاهز: اضغط رفع نسخة على Google Drive، ثم اختر Google Drive من شاشة المشاركة في الموبايل.';
  }

  Future<String> uploadBackup(File file) async {
    if (!await file.exists()) {
      throw Exception('لم يتم العثور على ملف النسخة الاحتياطية. حاول إنشاء النسخة مرة أخرى.');
    }

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'نسخة احتياطية من تطبيق إدارة الشغل - M.R.Yassin. اختر Google Drive لحفظها على حسابك.',
    );

    return 'تم فتح شاشة المشاركة. اختر Google Drive ثم احفظ النسخة على حسابك.';
  }
}
