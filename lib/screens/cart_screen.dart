import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart.dart';
import '../theme.dart';
import '../widgets/shared.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cart});
  final Cart cart;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (_, _) => Scaffold(
      appBar: AppBar(title: Text('Sepetim (${cart.count})')),
      body: cart.count == 0
          ? EmptyMessage(
              icon: Icons.shopping_bag_outlined,
              title: 'Güzel nesnelere yer aç.',
              message:
                  'Sepetin henüz boş. Seçkide sana eşlik edecek bir şey bulabilirsin.',
              action: 'Kataloğa dön',
              onPressed: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: cart.lines.length,
                  separatorBuilder: (_, _) => const Divider(height: 32),
                  itemBuilder: (_, index) {
                    final line = cart.lines[index];
                    final p = line.product;
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 86,
                            height: 110,
                            child: ProductImage(product: p),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(
                                p.color,
                                style: const TextStyle(
                                  color: muted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                money(line.subtotal),
                                style: const TextStyle(color: rust),
                              ),
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  IconButton(
                                    key: Key('decrease-${p.id}'),
                                    tooltip: '${p.name} adedini azalt',
                                    onPressed: () => cart.decrease(p),
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                  ),
                                  Text(
                                    '${line.quantity}',
                                    key: Key('quantity-${p.id}'),
                                  ),
                                  IconButton(
                                    key: Key('increase-${p.id}'),
                                    tooltip: '${p.name} adedini artır',
                                    onPressed: () => cart.add(p),
                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                  IconButton(
                                    key: Key('remove-${p.id}'),
                                    tooltip: '${p.name} ürününü kaldır',
                                    onPressed: () => cart.remove(p),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
      bottomNavigationBar: cart.count == 0
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Toplam', style: TextStyle(fontSize: 18)),
                        Text(
                          money(cart.total),
                          key: const Key('cart-total'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sepet simülasyonu · Ödeme alınmaz',
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Seçkin hazır.'),
                            content: const Text(
                              'Bu uygulama bir mini katalog projesidir. Gerçek sipariş oluşturulmaz ve ödeme bilgisi istenmez.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Anladım'),
                              ),
                            ],
                          ),
                        ),
                        child: const Text('Seçkimi tamamla'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    ),
  );
}
