import 'package:material_ui/material_ui.dart';

import '../models/app_state.dart';

class ProductCard extends StatefulWidget {
  final AppState appState;

  const ProductCard({super.key, required this.appState});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool get _isFavorite => widget.appState.isFavorite;
  int get _quantity => widget.appState.cartCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.headphones, size: 90, color: Colors.blue),
            const SizedBox(height: 10),
            const Text(
              'Бездротові навушники',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '1500 грн',
              style: TextStyle(fontSize: 20, color: Colors.green),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  widget.appState.toggleFavorite();
                });
              },
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
                size: 32,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  widget.appState.addToCart();
                });
              },
              icon: const Icon(Icons.shopping_cart),
              label: const Text('Додати в кошик'),
            ),
            const SizedBox(height: 10),
            Text('У кошику: $_quantity', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
