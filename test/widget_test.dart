import 'package:flutter_test/flutter_test.dart';

import 'package:html_viewer/app.dart';

void main() {
  testWidgets('Home mostra Folio e Nova página', (WidgetTester tester) async {
    await tester.pumpWidget(FolioApp());
    expect(find.text('Nova página'), findsOneWidget);
    expect(find.text('FOLIO'), findsOneWidget);
    await tester.pump();
  });
}
