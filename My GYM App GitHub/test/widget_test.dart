import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gym_nutrition_tracker/GYM.dart';

void main() {
  testWidgets('shows the Arabic fitness dashboard', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const FitLogApp());
    await tester.pumpAndSettle();

    expect(find.text('تماريني'), findsOneWidget);
    expect(find.text('السعرات اليوم'), findsOneWidget);
    expect(find.text('التغذية'), findsOneWidget);
  });
}
