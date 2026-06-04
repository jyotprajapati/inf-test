import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:inf_task/app/modules/spendSummary/bindings/spend_summary_binding.dart';
import 'package:inf_task/app/modules/spendSummary/views/spend_summary_view.dart';

void main() {
  testWidgets('spend summary screen renders key content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialBinding: SpendSummaryBinding(),
        home: const SpendSummaryView(),
      ),
    );

    expect(find.text('Spend Summary'), findsOneWidget);
    expect(find.text('Recent transactions'), findsOneWidget);
  });
}
