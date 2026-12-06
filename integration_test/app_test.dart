import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mini_katalog/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Android üzerinde katalogdan sepete tam akış', (tester) async {
    await tester.pumpWidget(const DokuApp()); await tester.pumpAndSettle();
    expect(find.text('8 nesne keşfet'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('search')));
    await tester.enterText(find.byKey(const Key('search')), 'kiyi');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('product-fincan')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('product-fincan'))); await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-to-cart'))); await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-cart')).last); await tester.pumpAndSettle();
    expect(find.text('Sepetim (1)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('increase-fincan'))); await tester.pumpAndSettle();
    expect(tester.widget<Text>(find.byKey(const Key('cart-total'))).data, '698,00 ₺');
    await tester.tap(find.text('Seçkimi tamamla')); await tester.pumpAndSettle();
    expect(find.text('Seçkin hazır.'), findsOneWidget);
    await tester.tap(find.text('Anladım')); await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('remove-fincan'))); await tester.pumpAndSettle();
    expect(find.text('Güzel nesnelere yer aç.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
