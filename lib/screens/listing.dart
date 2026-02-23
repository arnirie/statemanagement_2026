import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement_2026/models/product.dart';

class ProductListing extends StatelessWidget {
  ProductListing({super.key});

  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  // final products = Products();

  @override
  Widget build(BuildContext context) {
    // var productList = products.items;
    return Scaffold(
      appBar: AppBar(
        title: Text('MAD Shopping'),
        actions: [
          IconButton(
            onPressed: () => showAddDialog(context),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Consumer<Products>(
        builder: (context, products, _) => ListView.builder(
          itemBuilder: (_, i) => ListTile(
            title: Text(products.items[i].name),
            trailing: IconButton(
              onPressed: () => changeFavorite(context, products.items[i].id),
              icon: Icon(
                products.items[i].isFav
                    ? Icons.favorite
                    : Icons.favorite_outline,
              ),
            ),
          ),
          itemCount: products.items.length,
        ),
        // child: ListView.builder(
        //   itemBuilder: (_, i) => ListTile(title: Text(productList[i].name)),
        //   itemCount: productList.length,
        // ),
      ),
    );
  }

  void showAddDialog(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text('Add Product'),
        content: Column(
          mainAxisSize: .min,
          children: [
            TextField(controller: nameCtrl),
            TextField(controller: descCtrl),
            TextField(controller: priceCtrl),
          ],
        ),
        actions: [
          TextButton(onPressed: null, child: Text('Cancel')),
          ElevatedButton(onPressed: () => addProduct(ctx), child: Text('ADD')),
        ],
      ),
    );
  }

  void addProduct(BuildContext ctx) {
    var p = Product(
      id: 10,
      name: nameCtrl.text,
      description: descCtrl.text,
      price: double.parse(priceCtrl.text),
    );
    // products.add(p);
    var products = Provider.of<Products>(ctx, listen: false);
    products.add(p);
  }

  void changeFavorite(BuildContext ctx, int id) {
    var products = Provider.of<Products>(ctx, listen: false);
    products.toggleFavoriteById(id);
  }
}
