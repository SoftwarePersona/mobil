import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mini_katalog/app.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const screenshots = bool.fromEnvironment('SCREENSHOTS');
  var converted = false;
  Future<void> capture(String name, WidgetTester tester) async {
    if (!screenshots) return;
    if (!converted) {
      await binding.convertFlutterSurfaceToImage();
      converted = true;
    }
    await tester.pumpAndSettle();
    await binding.takeScreenshot(name);
  }

  testWidgets('Android üzerinde katalogdan sepete tam akış', (tester) async {
    await tester.pumpWidget(const DokuApp());
    await tester.pumpAndSettle();
    expect(find.text('8 nesne keşfet'), findsOneWidget);
    await capture('01-ana-sayfa', tester);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -520));
    await tester.pumpAndSettle();
    await capture('02-urun-listesi', tester);
    await tester.ensureVisible(find.byKey(const Key('search')));
    await tester.enterText(find.byKey(const Key('search')), 'kiyi');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('product-fincan')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('product-fincan')));
    await tester.pumpAndSettle();
    await capture('03-urun-detayi', tester);
    await tester.tap(find.byKey(const Key('add-to-cart')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-cart')).last);
    await tester.pumpAndSettle();
    expect(find.text('Sepetim (1)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('increase-fincan')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart-total'))).data,
      '698,00 ₺',
    );
    await capture('04-sepet', tester);
    await tester.tap(find.text('Seçkimi tamamla'));
    await tester.pumpAndSettle();
    expect(find.text('Seçkin hazır.'), findsOneWidget);
    await tester.tap(find.text('Anladım'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('remove-fincan')));
    await tester.pumpAndSettle();
    expect(find.text('Güzel nesnelere yer aç.'), findsOneWidget);
    await capture('05-bos-sepet', tester);
    expect(tester.takeException(), isNull);
  });
}
