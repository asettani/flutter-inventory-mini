import 'package:flutter/material.dart';

class Product {
  String name;
  int stock;
  Product(this.name, this.stock);
}

final List<Product> _allProducts = [
  Product('Widget A', 12),
  Product('Widget B', 3),
  Product('Widget C', 5),
  Product('Widget D', 0),
  Product('Widget E', 2),
];

void main() => runApp(const MaterialApp(home: InventoryScreen()));

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});
  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final List<Product> _items = _allProducts;
  bool _lowStockOnly = false;

  List<Product> get _filtered {
    if (_lowStockOnly) return _items.where((p) => p.stock <= 3).toList();
    return _items;
  }

  @override
  Widget build(BuildContext context) {
    final visible = _filtered;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Inventory'),
      ),
      body: Column(
        children: [
          // Summary bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Row(
              children: [
                Text(
                  // BUG 1: Hardcoded "1" instead of the real filtered count
                  'Showing 1 / ${_items.length}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: _lowStockOnly,
                      onChanged: (v) {
                        // BUG 2: Missing setState — toggling the checkbox does not rebuild
                        _lowStockOnly = v ?? false;
                      },
                    ),
                    const Text('Low stock only'),
                  ],
                ),
              ],
            ),
          ),
          // Product list
          Expanded(
            child: ListView(
              children: visible.map((p) {
                return ListTile(
                  title: Text(p.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          // BUG 3: No lower bound check — stock can go negative
                          p.stock--;
                          setState(() {});
                        },
                      ),
                      SizedBox(
                        width: 32,
                        child: Text(
                          '${p.stock}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          p.stock++;
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
