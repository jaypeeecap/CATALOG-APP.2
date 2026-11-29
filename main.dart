import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ---------- Model ----------
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.description,
  });
  final int id;
  final String name;
  final double price;
  final String category;
  final String imagePath;
  final String description;
}

// ---------- Data (8 items) ----------
const List<Product> sampleProducts = [
  Product(
    id: 1,
    name: 'Wireless Mouse',
    price: 599,
    category: 'Accessories',
    imagePath: 'https://picsum.photos/seed/p1/600/600',
    description:
        'Compact wireless mouse with a quiet click and long battery life.',
  ),
  Product(
    id: 2,
    name: 'Mechanical Keyboard',
    price: 2499,
    category: 'Accessories',
    imagePath: 'https://picsum.photos/seed/p2/600/600',
    description: 'Tactile mechanical keyboard with backlit keys.',
  ),
  Product(
    id: 3,
    name: 'USB-C Hub',
    price: 1299,
    category: 'Accessories',
    imagePath: 'https://picsum.photos/seed/p3/600/600',
    description: '6-in-1 hub with HDMI, USB 3.0, and SD card reader.',
  ),
  Product(
    id: 4,
    name: 'Laptop Stand',
    price: 899,
    category: 'Furniture',
    imagePath: 'https://picsum.photos/seed/p4/600/600',
    description: 'Adjustable aluminum stand for better posture.',
  ),
  Product(
    id: 5,
    name: 'Desk Lamp',
    price: 749,
    category: 'Furniture',
    imagePath: 'https://picsum.photos/seed/p5/600/600',
    description: 'LED lamp with three brightness levels.',
  ),
  Product(
    id: 6,
    name: 'Bluetooth Speaker',
    price: 1599,
    category: 'Audio',
    imagePath: 'https://picsum.photos/seed/p6/600/600',
    description: 'Portable speaker with deep bass and 12-hour battery.',
  ),
  Product(
    id: 7,
    name: 'Headphones',
    price: 1999,
    category: 'Audio',
    imagePath: 'https://picsum.photos/seed/p7/600/600',
    description: 'Over-ear headphones with noise isolation.',
  ),
  Product(
    id: 8,
    name: 'Webcam 1080p',
    price: 1199,
    category: 'Accessories',
    imagePath: 'https://picsum.photos/seed/p8/600/600',
    description: 'Full HD webcam with built-in microphone.',
  ),
];

// ---------- App + Theme ----------
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.light;
  static const _seed = Colors.teal;

  void _toggle() => setState(() {
    _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catalog',
      themeMode: _mode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: Brightness.dark,
        ),
      ),
      home: CatalogPage(
        items: sampleProducts,
        isDark: _mode == ThemeMode.dark,
        onToggleTheme: _toggle,
      ),
    );
  }
}

// ---------- Widgets ----------
class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minVerticalPadding: 8,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          product.imagePath,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          semanticLabel: product.name,
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.image_not_supported, size: 56),
        ),
      ),
      title: Text(product.name),
      subtitle: Text('₱${product.price.toStringAsFixed(2)}'),
      onTap: () => openDetail(context, product),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openDetail(context, product),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                product.imagePath,
                fit: BoxFit.cover,
                semanticLabel: product.name,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.image_not_supported, size: 48),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
              child: Text(
                '₱${product.price.toStringAsFixed(2)}',
                style: TextStyle(color: cs.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void openDetail(BuildContext context, Product p) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
  );
}

// ---------- Catalog (responsive) ----------
class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.isDark,
    required this.onToggleTheme,
  });
  final List<Product> items;
  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          if (w < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) => ProductTile(product: items[i]),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (_, i) => ProductCard(product: items[i]),
          );
        },
      ),
    );
  }
}

// ---------- Detail ----------
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                product.imagePath,
                fit: BoxFit.cover,
                semanticLabel: product.name,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.image_not_supported, size: 64),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: tt.headlineSmall),
                  const SizedBox(height: 8),
                  Chip(label: Text(product.category)),
                  const SizedBox(height: 8),
                  Text(
                    '₱${product.price.toStringAsFixed(2)}',
                    style: tt.titleLarge?.copyWith(color: cs.primary),
                  ),
                  const SizedBox(height: 16),
                  Text(product.description, style: tt.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
