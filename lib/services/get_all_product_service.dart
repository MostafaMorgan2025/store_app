import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class AllProductsService {
  Future<List<ProductModel>> getAllProducts() async {
    final List<dynamic> data = await Api().get(url: 'https://fakestoreapi.com/products');
    final List<ProductModel> productList = data.map((e) => ProductModel.fromJson(e)).toList();
    return productList;
  }
}
