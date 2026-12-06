import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/catalog_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/detail_screen.dart';
import 'state/cart.dart';
import 'theme.dart';

class DokuApp extends StatefulWidget {
  const DokuApp({super.key});
  @override
  State<DokuApp> createState() => _DokuAppState();
}

class _DokuAppState extends State<DokuApp> {
  final cart = Cart();
  @override
  void dispose() {
    cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Doku | Mini Katalog',
    debugShowCheckedModeBanner: false,
    theme: dokuTheme(),
    home: CatalogScreen(cart: cart),
    onGenerateRoute: (settings) {
      if (settings.name == '/product' && settings.arguments is Product) {
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) =>
              DetailScreen(product: settings.arguments! as Product, cart: cart),
        );
      }
      if (settings.name == '/cart') {
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CartScreen(cart: cart),
        );
      }
      return null;
    },
  );
}
