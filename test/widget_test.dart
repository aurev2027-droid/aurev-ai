import 'package:flutter_test/flutter_test.dart';
import 'package:aurev_ai/main.dart';

void main() {
  testWidgets('AUREV AI home screen renders and navigation opens Apps', (tester) async {
    await tester.pumpWidget(const AurevApp());
    await tester.pumpAndSettle();

    expect(find.text('Your day, in sync.'), findsOneWidget);
    expect(find.text('Workspace overview'), findsOneWidget);

    await tester.tap(find.text('Apps').last);
    await tester.pumpAndSettle();

    expect(find.text('Connect your apps'), findsOneWidget);
    expect(find.text('Gmail'), findsOneWidget);
  });
}
