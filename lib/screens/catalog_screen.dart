import 'package:flutter/material.dart';
import '../data/product_repository.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../routes/app_routes.dart';
import '../services/cart_service.dart';


class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final ProductRepository _repository = ProductRepository();

  List<Product> _allProducts = [];      // Tüm ürünler (değişmez kaynak)
  List<Product> _filteredProducts = []; // Aramaya göre süzülmüş liste
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts(); // Ekran ilk açıldığında verileri yükle
  }

  Future<void> _loadProducts() async {
    final products = await _repository.loadProducts();
    setState(() {
      _allProducts = products;
      _filteredProducts = products;
      _isLoading = false;
    });
  }

  // Arama kutusuna her yazıldığında çalışır.
  void _onSearchChanged(String query) {
    final lower = query.toLowerCase();
    setState(() {
      _filteredProducts = _allProducts
          .where((p) => p.name.toLowerCase().contains(lower))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
  ListenableBuilder(
    listenable: CartService.instance,
    builder: (context, child) {
      final count = CartService.instance.totalCount;
      return Badge(
        label: Text('$count'),
        isLabelVisible: count > 0,
        child: IconButton(
          icon: const Icon(Icons.shopping_cart_outlined),
          onPressed: () =>
              Navigator.pushNamed(context, AppRoutes.cart),
        ),
      );
    },
  ),
],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    onChanged: _onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Ürün ara...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _filteredProducts.isEmpty
                      ? const Center(child: Text('Ürün bulunamadı'))
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,      // 2 sütun
                            childAspectRatio: 0.7,  // kart en/boy oranı
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: _filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = _filteredProducts[index];
                           return ProductCard(
  product: product,
  onTap: () {
    Navigator.pushNamed(
      context,
      AppRoutes.detail,
      arguments: product,
    );
  },
);
                          },
                        ),
                ),
              ],
            ),
    );
  }
}