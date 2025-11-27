import 'package:fake_store_app/helper/product_helper.dart';
import 'package:fake_store_app/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product page"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder(
        future: ProductHelper().getAllProduct(), 
        builder: (context, snapshot) {
          // cek kondisi tunggu data
          if(snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if(snapshot.hasData){
            // simpan data dalam variable
            List<Productmodel> produk = snapshot.data!;
            return ListView.builder(
              itemCount: produk.length,
              itemBuilder: (context, index) {
                return Text(produk[index].title);
              },
            );
          }
          return Text("ini produk");
        },
      ),
    );
  }
}