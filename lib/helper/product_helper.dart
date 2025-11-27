import 'dart:convert';

import 'package:fake_store_app/models/product_model.dart';
import 'package:http/http.dart' as http;

class ProductHelper {
  // fungsi mengambil seluruh list produk
  Future<List<Productmodel>> getAllProduct() async {
    // siapkan url endpoint produk
    var uri = uri.parse("https://fakestoreapi.com/products");
    var respon = await http.get(uri);
    if(respon.statusCode == 200){
      List<dynamic> hasil = jsonDecode(respon.body);
      return hasil.map((json)=>Productmodel.fromMap(json)).toList(); 
    } else {
      throw Exception("Koneksi terganggu");
    }
  }
}