import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/catalog_repository.dart';
import '../state/cart.dart';
import '../theme.dart';
import '../widgets/shared.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.cart});
  final Cart cart;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late Future<List<Product>> _products;
  final _search = TextEditingController();
  String _category = 'Tümü', _sort = 'Seçkimiz';
  @override
  void initState() {
    super.initState();
    _products = CatalogRepository().load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _reset() => setState(() {
    _search.clear();
    _category = 'Tümü';
    _sort = 'Seçkimiz';
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'doku.',
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.5,
        ),
      ),
      actions: [CartButton(cart: widget.cart)],
    ),
    body: FutureBuilder<List<Product>>(
      future: _products,
      builder: (context, snapshot) {
        if (snapshot.hasError)
          return EmptyMessage(
            icon: Icons.cloud_off_outlined,
            title: 'Katalog yüklenemedi',
            message: 'Ürünleri yeniden yüklemeyi deneyebilirsiniz.',
            action: 'Tekrar dene',
            onPressed: () => setState(() {
              _products = CatalogRepository().load();
            }),
          );
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());
        final all = snapshot.data!;
        final query = normalize(_search.text.trim());
        final products = all
            .where(
              (p) =>
                  (_category == 'Tümü' || p.category == _category) &&
                  normalize(
                    '${p.name} ${p.category} ${p.material}',
                  ).contains(query),
            )
            .toList();
        if (_sort == 'Fiyat: artan')
          products.sort((a, b) => a.price.compareTo(b.price));
        if (_sort == 'Fiyat: azalan')
          products.sort((a, b) => b.price.compareTo(a.price));
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AZ EŞYA, ÇOK ANLAM',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 2,
                        color: rust,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Gündelik hayatın\ngüzel ayrıntıları.',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Yaşam alanına dokunan, özenle seçilmiş nesneler.',
                      style: TextStyle(color: muted),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EBE1),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'YAVAŞ YAŞAM SEÇKİSİ',
                                    style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Küçük bir\nmola ver.',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  TextButton(
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      alignment: Alignment.centerLeft,
                                    ),
                                    onPressed: () => Navigator.pushNamed(
                                      context,
                                      '/product',
                                      arguments: all.firstWhere(
                                        (p) => p.featured,
                                        orElse: () => all.first,
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(child: Text('Seçkiyi keşfet')),
                                        SizedBox(width: 8),
                                        Icon(Icons.arrow_forward, size: 16),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Image.asset(
                              'assets/images/collection.png',
                              height: 206,
                              fit: BoxFit.cover,
                              semanticLabel:
                                  'Seramik ve ahşap nesnelerden oluşan Doku seçkisi',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    TextField(
                      key: const Key('search'),
                      controller: _search,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Ürün, malzeme veya kategori ara',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _search.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Aramayı temizle',
                                onPressed: () =>
                                    setState(() => _search.clear()),
                                icon: const Icon(Icons.close),
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            ['Tümü', ...all.map((p) => p.category).toSet()]
                                .map(
                                  (c) => Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: ChoiceChip(
                                      label: Text(c),
                                      selected: _category == c,
                                      showCheckmark: false,
                                      selectedColor: ink,
                                      labelStyle: TextStyle(
                                        color: _category == c
                                            ? Colors.white
                                            : ink,
                                      ),
                                      onSelected: (_) =>
                                          setState(() => _category = c),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 20,
                      children: [
                        Text(
                          '${products.length} nesne keşfet',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        DropdownButton<String>(
                          value: _sort,
                          underline: const SizedBox.shrink(),
                          style: const TextStyle(fontSize: 13, color: ink),
                          items: ['Seçkimiz', 'Fiyat: artan', 'Fiyat: azalan']
                              .map(
                                (s) =>
                                    DropdownMenuItem(value: s, child: Text(s)),
                              )
                              .toList(),
                          onChanged: (value) => setState(() => _sort = value!),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (products.isEmpty)
              SliverToBoxAdapter(
                child: EmptyMessage(
                  icon: Icons.search_off,
                  title: 'Aradığın nesneyi bulamadık',
                  message:
                      'Başka bir kelime deneyebilir veya filtreleri temizleyebilirsin.',
                  action: 'Filtreleri temizle',
                  onPressed: _reset,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.crossAxisExtent >= 900
                        ? 4
                        : constraints.crossAxisExtent >= 600
                        ? 3
                        : 2;
                    return SliverToBoxAdapter(
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 20,
                          mainAxisExtent:
                              constraints.crossAxisExtent / columns +
                              112 * MediaQuery.textScalerOf(context).scale(1),
                        ),
                        itemCount: products.length,
                        itemBuilder: (_, index) =>
                            _ProductCard(product: products[index]),
                      ),
                    );
                  },
                ),
              ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(28),
                child: Column(
                  children: [
                    Divider(),
                    SizedBox(height: 16),
                    Text(
                      'İyi tasarım, her gün yanında.',
                      style: TextStyle(color: muted),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Doku · Mini Katalog',
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) => InkWell(
    key: Key('product-${product.id}'),
    borderRadius: BorderRadius.circular(14),
    onTap: () => Navigator.pushNamed(context, '/product', arguments: product),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Hero(
                  tag: product.id,
                  child: ProductImage(product: product),
                ),
              ),
              if (product.featured)
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: paper,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'SEÇKİ',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 1,
                        color: rust,
                      ),
                    ),
                  ),
                ),
              const Positioned(
                right: 8,
                bottom: 8,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: paper,
                  child: Icon(Icons.north_east, size: 15, color: ink),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          product.category.toUpperCase(),
          style: const TextStyle(fontSize: 9, letterSpacing: 1.2, color: muted),
        ),
        const SizedBox(height: 4),
        Text(
          product.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          money(product.price),
          style: const TextStyle(color: rust, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}
