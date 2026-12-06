import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/app.dart';

void main() {
  testWidgets('Kategori filtresi ve fiyat sıralaması birlikte çalışır', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(420, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const DokuApp());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sofra'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sofra'));
    await tester.pumpAndSettle();
    expect(find.text('2 nesne keşfet'), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fiyat: azalan').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('product-tepsi')));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.byKey(const Key('product-tepsi'))).dx,
      lessThan(tester.getTopLeft(find.byKey(const Key('product-fincan'))).dx),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Dar telefon ve tablet düzenleri büyük yazıda taşmaz', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    for (final size in [const Size(320, 800), const Size(800, 1100)]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.5)),
            child: const DokuApp(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -650));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('Arama, detay, sepet, adet değişimi ve boş sepet akışı', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(420, 940);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const DokuApp());
    await tester.pumpAndSettle();
    expect(find.text('8 nesne keşfet'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('search')), 'kiyi');
    await tester.pumpAndSettle();
    expect(find.text('1 nesne keşfet'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('product-fincan')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('product-fincan')));
    await tester.pumpAndSettle();
    expect(find.text('Nesnenin hikâyesi'), findsOneWidget);
    await tester.tap(find.byKey(const Key('add-to-cart')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-cart')).last);
    await tester.pumpAndSettle();
    expect(find.text('Sepetim (1)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('increase-fincan')));
    await tester.pumpAndSettle();
    expect(find.text('Sepetim (2)'), findsOneWidget);
    expect(find.byKey(const Key('cart-total')), findsOneWidget);
    expect(
      (tester.widget<Text>(find.byKey(const Key('cart-total')))).data,
      '698,00 ₺',
    );
    await tester.tap(find.byKey(const Key('remove-fincan')));
    await tester.pumpAndSettle();
    expect(find.text('Güzel nesnelere yer aç.'), findsOneWidget);
    await tester.tap(find.text('Kataloğa dön'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('search')), 'bulunmayan');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Filtreleri temizle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Filtreleri temizle'));
    await tester.pumpAndSettle();
    expect(find.text('8 nesne keşfet'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
