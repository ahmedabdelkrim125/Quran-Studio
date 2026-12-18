import 'app_strings.dart';

extension AudioStrings on AppStrings {
  String _x(String ar, String en) => isArabic ? ar : en;

  String get cancel => _x('إلغاء', 'Cancel');
  String get delete => _x('حذف', 'Delete');
  String get retry => _x('إعادة المحاولة', 'Try again');
  String get openSettings => _x('فتح الإعدادات', 'Open settings');

  String get recordingTitle => _x('تسجيل التلاوة', 'Recording');
  String get recordingReady => _x('جاهز للتسجيل', 'Ready to record');
  String get recordingNow => _x('جارٍ التسجيل', 'Recording');
  String get recordingPaused => _x('التسجيل متوقف مؤقتًا', 'Recording paused');
  String get recordingSaving => _x('جارٍ حفظ التسجيل', 'Saving recording');
  String get pauseLabel => _x('إيقاف مؤقت', 'Pause');
  String get resumeLabel => _x('استكمال', 'Resume');
  String get stopLabel => _x('إنهاء وحفظ', 'Stop and save');
  String get micPermissionTitle =>
      _x('إذن الميكروفون مطلوب', 'Microphone needed');
  String get micPermissionMessage => _x(
    'اسمح للتطبيق باستخدام الميكروفون من إعدادات الهاتف ثم أعد المحاولة',
    'Allow microphone access from phone settings, then try again',
  );
  String get recordFailed =>
      _x('تعذر بدء التسجيل', 'Could not start recording');

  String get libraryTitle => _x('التسجيلات', 'Recordings');
  String get libraryEmpty => _x('لا توجد تسجيلات بعد', 'No recordings yet');
  String get libraryEmptyHint => _x(
    'ابدأ تسجيل تلاوة أو أضف ملفًا للتنقية',
    'Record a recitation or add a file to clean',
  );
  String get deleteTitle => _x('حذف التسجيل', 'Delete recording');
  String get deleteMessage => _x(
    'سيتم حذف الملف الأصلي والنسخة المنقّاة. هل أنت متأكد؟',
    'The original and the cleaned copy will be deleted. Are you sure?',
  );
  String get enhancedBadge => _x('منقّى', 'Cleaned');
  String get importedBadge => _x('مستورد', 'Imported');

  String get enhanceTitle => _x('تنقية الصوت', 'Clean audio');
  String get originalLabel => _x('الأصلي', 'Original');
  String get enhancedLabel => _x('المنقّى', 'Cleaned');
  String get strengthTitle => _x('قوة التنقية', 'Cleaning strength');
  String get strengthLight => _x('خفيف', 'Light');
  String get strengthBalanced => _x('متوازن', 'Balanced');
  String get strengthStrong => _x('قوي', 'Strong');
  String get strengthHint => _x(
    'قوة أقل تحافظ أكثر على تفاصيل التلاوة',
    'Lower strength keeps more of the recitation detail',
  );
  String get startEnhance => _x('ابدأ التنقية', 'Start cleaning');
  String get reEnhance => _x('إعادة التنقية', 'Clean again');
  String get processing => _x('جارٍ تنقية الصوت', 'Cleaning audio');
  String get processingHint => _x(
    'قد يستغرق الأمر وقتًا مع الملفات الطويلة، لا تغلق الشاشة',
    'Long files take a while, keep this screen open',
  );
  String get enhanceFailed => _x('تعذرت التنقية', 'Cleaning failed');
  String get enhanceDone => _x('تمت التنقية', 'Cleaning done');
  String get enhanceDoneMessage => _x(
    'يمكنك مقارنة الأصل بالنسخة المنقّاة',
    'You can now compare the original with the cleaned copy',
  );
  String get shareOriginal => _x('مشاركة الأصلي', 'Share original');
  String get shareEnhanced => _x('مشاركة المنقّى', 'Share cleaned');
  String get enhanceNote => _x(
    'التنقية تقلل الضوضاء لكنها لا تضمن إزالة كل الأصوات، وقد تبقى الأصوات العالية أو المفاجئة',
    'Cleaning reduces noise but cannot remove every sound; loud or sudden sounds may remain',
  );
  String get importAudioFailed => _x('تعذر استيراد الملف', 'Could not import file');
  String get importAudioFailedMessage => _x(
    'تأكد من أن الملف صوتي وحاول مرة أخرى',
    'Make sure the file is audio and try again',
  );
  String get unsupportedDesktopFormat => _x(
    'على هذا النظام تُدعم ملفات WAV غير المضغوطة حالياً للتنقية المحلية',
    'On desktop, uncompressed WAV files are supported for local cleaning',
  );
}
