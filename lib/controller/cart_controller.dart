import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/cart_model.dart';
import '../model/product_model.dart';

class CartController extends GetxController {
  final Box<CartModel> cartBox = Hive.box<CartModel>('cartBox');
  var cartItems = <CartModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String username = prefs.getString('username') ?? 'Unknown';

    var filteredItems = cartBox.values
        .where((item) => item.username == username)
        .toList();
    cartItems.assignAll(filteredItems);
  }

  double get totalPrice {
    return cartItems.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  void addToCart(Product product, int quantity) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String username = prefs.getString('username') ?? 'Unknown';

    var existingItem = cartBox.values.cast<CartModel?>().firstWhere(
      (item) =>
          item != null &&
          item.productId == product.id &&
          item.username == username,
      orElse: () => null,
    );

    if (existingItem != null) {
      int newQuantity = existingItem.quantity + quantity;

      if (newQuantity > product.stock) {
        newQuantity = product.stock;
      }

      existingItem.quantity = newQuantity;
      await existingItem.save();
    } else {
      final cartItem = CartModel(
        username: username,
        productId: product.id,
        title: product.title,
        price: product.price,
        thumbnail: product.thumbnail,
        quantity: quantity,
      );
      await cartBox.add(cartItem);
    }

    Get.snackbar('Success', 'Item added to cart');
    loadCart();
  }

  void deleteItem(CartModel item) async {
    await item.delete();
    loadCart();
    Get.snackbar('Success', 'Item deleted from cart');
  }
}
