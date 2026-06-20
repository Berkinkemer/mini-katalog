import 'package:flutter/foundation.dart';
import '../models/product.dart';

/// Sepetteki tek bir satır: ürün + adet.
class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

/// Sepetin merkezi durumu. ChangeNotifier sayesinde her değişimde
/// kendini dinleyen ekranları otomatik tetikler. Tek bir örnek (singleton)
/// olarak yaşar ki tüm ekranlar aynı sepeti görsün.
class CartService extends ChangeNotifier {
  CartService._internal();
  static final CartService instance = CartService._internal();

  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);

  /// Sepetteki toplam ürün adedi (rozet için).
  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);

  /// Sepetin toplam tutarı.
  double get totalPrice =>
      _items.fold(0.0, (sum, item) => sum + item.product.price * item.quantity);

  /// Ürün ekle: varsa adedini artır, yoksa yeni satır ekle.
  void add(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  /// Ürün çıkar: adet 1'den fazlaysa azalt, 1 ise satırı sil.
  void remove(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index < 0) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  /// Sepeti tamamen boşalt (checkout sonrası).
  void clear() {
    _items.clear();
    notifyListeners();
  }
}