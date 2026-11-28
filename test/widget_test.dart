import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_10/main.dart';

void main() {
  // Root widget needs the ChangeNotifier used by TvSeriesScreen.
  testWidgets('series list renders local assets', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(create: (_) => ProviderModel(), child: MyApp()),
    );
    await tester.pump();
    expect(find.textContaining('Popular Tv Series'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
