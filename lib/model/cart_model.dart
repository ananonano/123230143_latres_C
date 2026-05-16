import 'package:hive/hive.dart';

part 'cart_model.g.dart';

@HiveType(typeId: 0)
class CartModel extends HiveObject {
  @HiveField(0)
  String username;

  @HiveField(1)
  int productId;

  @HiveField(2)
  String title;

  @HiveField(3)
  double price;

  @HiveField(4)
  String thumbnail;

  @HiveField(5)
  int quantity;

  CartModel({
    required this.username,
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.quantity,
  });
}