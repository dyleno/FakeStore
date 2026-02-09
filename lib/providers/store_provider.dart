import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../models/order.dart' as model;

class WishlistProvider extends ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  bool isInWishlist(int productId) {
    return _wishlistItems.any((item) => item.id == productId);
  }

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      _wishlistItems.removeWhere((item) => item.id == product.id);
    } else {
      _wishlistItems.add(product);
    }
    notifyListeners();
  }

  void removeFromWishlist(int productId) {
    _wishlistItems.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  void clearWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}


class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _cartItems = {}; // productId -> CartItem

  Map<int, CartItem> get cartItems => _cartItems;

  int get totalItems {
    return _cartItems.values.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalAmount {
    return _cartItems.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int getQuantity(int productId) {
    return _cartItems[productId]?.quantity ?? 0;
  }

  void addToCart(Product product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id]!.quantity++;
    } else {
      _cartItems[product.id] = CartItem(product: product);
    }
    notifyListeners();
  }

  void removeFromCart(int productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]!.quantity > 1) {
        _cartItems[productId]!.quantity--;
      } else {
        _cartItems.remove(productId);
      }
      notifyListeners();
    }
  }

  void deleteFromCart(int productId) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}

class OrdersProvider extends ChangeNotifier {
  final List<model.Order> _orders = [];

  List<model.Order> get orders => _orders;

  void addOrder(List<CartItem> cartItems, double totalAmount) {
    final order = model.Order(
      id: DateTime.now().toString(),
      date: DateTime.now(),
      items: List.from(cartItems),
      totalAmount: totalAmount,
    );
    _orders.insert(0, order); // Add to beginning of list
    notifyListeners();
  }
}

class UserProvider extends ChangeNotifier {
  String _name = 'John Doe';
  String _email = 'john.doe@example.com';
  String _phone = '+1 234 567 8900';
  String _profileImage = 'https://i.pravatar.cc/300';

  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get profileImage => _profileImage;

  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? profileImage,
  }) {
    if (name != null) _name = name;
    if (email != null) _email = email;
    if (phone != null) _phone = phone;
    if (profileImage != null) _profileImage = profileImage;
    notifyListeners();
  }
}
