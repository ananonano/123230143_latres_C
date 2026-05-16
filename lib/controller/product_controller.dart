import 'package:get/get.dart';
import '../model/product_model.dart';
import '../service/product_service.dart';

class ProductController extends GetxController {
  var isLoading = true.obs;
  var productList = <Product>[].obs;
  
  final ProductService _productService = ProductService();

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      var products = await _productService.fetchProducts();
      if (products.isNotEmpty) {
        productList.assignAll(products);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}