import 'package:flutter_test/flutter_test.dart';
import 'package:untitled3/app.dart';

void main() {
  testWidgets('Watchlist screen renders with stock items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TradingWatchlistApp());
    await tester.pumpAndSettle();

    expect(find.text('021 Trade - Watchlist'), findsOneWidget);
    expect(find.text('RELIANCE'), findsOneWidget);
    expect(find.text('TCS'), findsOneWidget);
  });
}
