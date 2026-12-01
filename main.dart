import 'package:flutter/material.dart';

void main() => runApp(const WebShopApp());

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final IconData icon;
  final Color color;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.icon,
    required this.color,
    required this.description,
  });
}

const List<Product> products = [
  Product(
    id: 1,
    name: 'Wireless Headphones',
    category: 'Electronics',
    price: 59.99,
    rating: 4.5,
    icon: Icons.headphones,
    color: Colors.indigo,
    description: 'Bluetooth headphones with noise cancellation and 30-hour battery life.',
  ),
  Product(
    id: 2,
    name: 'Smart Watch',
    category: 'Electronics',
    price: 129.99,
    rating: 4.7,
    icon: Icons.watch,
    color: Colors.teal,
    description:
        'Fitness tracking, heart-rate monitor and message notifications.',
  ),
  Product(
    id: 3,
    name: 'Running Shoes',
    category: 'Fashion',
    price: 79.99,
    rating: 4.3,
    icon: Icons.directions_run,
    color: Colors.deepOrange,
    description: 'Lightweight breathable running shoes with cushioned sole.',
  ),
  Product(
    id: 4,
    name: 'Leather Backpack',
    category: 'Fashion',
    price: 99.99,
    rating: 4.8,
    icon: Icons.backpack,
    color: Colors.brown,
    description: 'Durable leather backpack with padded laptop compartment.',
  ),
  Product(
    id: 5,
    name: 'Coffee Maker',
    category: 'Home',
    price: 89.99,
    rating: 4.6,
    icon: Icons.coffee_maker,
    color: Colors.blueGrey,
    description: '12-cup programmable coffee maker with keep-warm function.',
  ),
  Product(
    id: 6,
    name: 'Desk Lamp',
    category: 'Home',
    price: 34.99,
    rating: 4.2,
    icon: Icons.lightbulb,
    color: Colors.amber,
    description:
        'LED desk lamp with adjustable brightness and USB charging port.',
  ),
  Product(
    id: 7,
    name: 'Bluetooth Speaker',
    category: 'Electronics',
    price: 45.99,
    rating: 4.4,
    icon: Icons.speaker,
    color: Colors.purple,
    description: 'Portable waterproof speaker with deep bass sound.',
  ),
  Product(
    id: 8,
    name: 'Yoga Mat',
    category: 'Fitness',
    price: 24.99,
    rating: 4.6,
    icon: Icons.self_improvement,
    color: Colors.green,
    description: 'Non-slip 6mm yoga mat with carry strap.',
  ),
];

class WebShopApp extends StatelessWidget {
  const WebShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopEasy Web',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const WebHomePage(),
    );
  }
}

class WebHomePage extends StatefulWidget {
  const WebHomePage({super.key});

  @override
  State<WebHomePage> createState() => _WebHomePageState();
}

class _WebHomePageState extends State<WebHomePage> {
  final Map<int, int> cart = {};
  String category = 'All';

  int get cartCount => cart.values.fold(0, (sum, qty) => sum + qty);

  double get cartTotal {
    double total = 0;
    cart.forEach((id, qty) {
      total += products.firstWhere((p) => p.id == id).price * qty;
    });
    return total;
  }

  void addToCart(Product product) {
    setState(() => cart[product.id] = (cart[product.id] ?? 0) + 1);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void showDetail(Product product) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(product.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 160,
              width: 320,
              color: product.color.withValues(alpha: 0.15),
              child: Icon(product.icon, size: 90, color: product.color),
            ),
            const SizedBox(height: 12),
            Text(product.description),
            const SizedBox(height: 8),
            Text('Rating: ${product.rating}'),
            Text(
              'Price: \$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              addToCart(product);
              Navigator.pop(context);
            },
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    );
  }

  int columnsFor(double width) {
    if (width >= 1200) return 4;
    if (width >= 800) return 3;
    if (width >= 500) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      ...{for (final p in products) p.category},
    ];
    final visible = products
        .where((p) => category == 'All' || p.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopEasy Web'),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: Badge(
                label: Text('$cartCount'),
                isLabelVisible: cartCount > 0,
                child: const Icon(Icons.shopping_cart),
              ),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              const ListTile(
                title: Text(
                  'Your Cart',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(),
              Expanded(
                child: cart.isEmpty
                    ? const Center(child: Text('Cart is empty'))
                    : ListView(
                        children: [
                          for (final entry in cart.entries)
                            ListTile(
                              leading: Icon(
                                products
                                    .firstWhere((p) => p.id == entry.key)
                                    .icon,
                              ),
                              title: Text(
                                products
                                    .firstWhere((p) => p.id == entry.key)
                                    .name,
                              ),
                              subtitle: Text('Qty: ${entry.value}'),
                              trailing: Text(
                                '\$${(products.firstWhere((p) => p.id == entry.key).price * entry.value).toStringAsFixed(2)}',
                              ),
                            ),
                        ],
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          '\$${cartTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: cart.isEmpty
                            ? null
                            : () {
                                setState(() => cart.clear());
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Order placed. Thank you!'),
                                  ),
                                );
                              },
                        child: const Text('Checkout'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = columnsFor(constraints.maxWidth);
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(24),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome to ShopEasy',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Quality products at fair prices. Free delivery on orders over \$50.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 8,
                        children: [
                          for (final c in categories)
                            ChoiceChip(
                              label: Text(c),
                              selected: category == c,
                              onSelected: (_) => setState(() => category = c),
                            ),
                        ],
                      ),
                    ),
                    GridView.builder(
                      padding: const EdgeInsets.all(16),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final product = visible[index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => showDetail(product),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    color: product.color.withValues(
                                      alpha: 0.15,
                                    ),
                                    child: Icon(
                                      product.icon,
                                      size: 80,
                                      color: product.color,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        product.category,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '\$${product.price.toStringAsFixed(2)}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.indigo,
                                              fontSize: 16,
                                            ),
                                          ),
                                          FilledButton(
                                            onPressed: () => addToCart(product),
                                            child: const Text('Add'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'ShopEasy Web — Flutter web sample store',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
