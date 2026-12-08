import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart.dart';
import '../theme.dart';

class CartButton extends StatelessWidget {
  const CartButton({super.key, required this.cart});
  final Cart cart;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (_, _) => Padding(
      padding: const EdgeInsets.only(right: 12),
      child: IconButton(
        key: const Key('open-cart'),
        tooltip: 'Sepetim (${cart.count} ürün)',
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          Navigator.pushNamed(context, '/cart');
        },
        icon: Badge(
          isLabelVisible: cart.count > 0,
          label: Text('${cart.count}'),
          backgroundColor: rust,
          child: const Icon(Icons.shopping_bag_outlined),
        ),
      ),
    ),
  );
}

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) => Image.asset(
    product.image,
    fit: BoxFit.cover,
    semanticLabel: '${product.name}, ${product.color}',
    errorBuilder: (_, _, _) => const ColoredBox(
      color: Color(0xFFEAE6DD),
      child: Center(child: Icon(Icons.image_not_supported_outlined, size: 48)),
    ),
  );
}

class EmptyMessage extends StatelessWidget {
  const EmptyMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.action,
    required this.onPressed,
  });
  final IconData icon;
  final String title, message, action;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 54, color: muted),
          const SizedBox(height: 20),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 24),
          FilledButton(onPressed: onPressed, child: Text(action)),
        ],
      ),
    ),
  );
}
