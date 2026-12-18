import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:quran_clear/core/di/injection.dart';
import 'package:quran_clear/quran_clear_app.dart';

void main() {
  testWidgets('Splash navigates to Home screen cleanly', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await getIt.reset();
    await setupDependencies();

    await tester.pumpWidget(const QuranClearApp());
    await tester.pump();

    expect(find.text('قرآن ستوديو', findRichText: true), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('ابدأ التسجيل'), findsOneWidget);
    expect(find.text('استمع للملف'), findsOneWidget);
    expect(find.text('إضافة ملف للتنقية'), findsOneWidget);
  });
}
