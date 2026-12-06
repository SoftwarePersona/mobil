import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart.dart';
import '../theme.dart';
import '../widgets/shared.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.product, required this.cart});
  final Product product;
  final Cart cart;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Nesnenin hikâyesi'),
      actions: [CartButton(cart: cart)],
    ),
    body: SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1.15,
                child: Hero(
                  tag: product.id,
                  child: ProductImage(product: product),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category.toUpperCase(),
                      style: const TextStyle(
                        color: rust,
                        letterSpacing: 2,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.name,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      money(product.price),
                      style: const TextStyle(fontSize: 22, color: rust),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      product.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 28),
                    const Divider(),
                    _Spec(label: 'Malzeme', value: product.material),
                    _Spec(label: 'Ölçüler', value: product.dimensions),
                    _Spec(label: 'Renk', value: product.color),
                    const Divider(),
                    const SizedBox(height: 16),
                    const Text(
                      'Doku seçkisi',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sade biçimler, doğal dokular. Birlikte kullanıldığında da tek başına olduğu kadar güzel.',
                      style: TextStyle(color: muted),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Eğitim amaçlı örnek katalogdur. Gerçek satış yapılmaz.',
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: FilledButton.icon(
          key: const Key('add-to-cart'),
          onPressed: () {
            cart.add(product);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('${product.name} sepetine eklendi.'),
                  action: SnackBarAction(
                    label: 'Sepete git',
                    onPressed: () => Navigator.pushNamed(context, '/cart'),
                  ),
                ),
              );
          },
          icon: const Icon(Icons.add_shopping_cart_outlined),
          label: const Text('Sepetime ekle'),
        ),
      ),
    ),
  );
}

class _Spec extends StatelessWidget {
  const _Spec({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 92,
          child: Text(label, style: const TextStyle(color: muted)),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
