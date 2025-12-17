import 'package:dio/dio.dart';
import 'product.dart';

class Api {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.get('https://fakestoreapi.com/products');

    if (response.statusCode == 200) {
      List data = response.data;
      return data.map((x) => Product.fromJson(x)).toList();
    } else {
      print("Lỗi API");
      return [];
    }
  }
}

var test_api = Api();
