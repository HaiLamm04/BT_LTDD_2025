import 'package:dio/dio.dart';

class Api {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.request('https://fakestoreapi.com/products');
    List<Product> ls = [];
    if (response.statusCode == 200) {
      List data = response.data;
      ls = data.map((x) => Product.fromJson(x)).toList();
    } else {
      Print("loi");
    }
    return ls;
  }
}

var test_apt = Api();
