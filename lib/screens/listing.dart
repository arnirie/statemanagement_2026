import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement_2026/models/cart.dart';
import 'package:statemanagement_2026/models/product.dart';
import 'package:statemanagement_2026/screens/details.dart';

class ProductListing extends StatelessWidget {
  ProductListing({super.key});

  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  // final products = Products();

  @override
  Widget build(BuildContext context) {
    print('build called');
    // var productList = products.items;
    return Scaffold(
      appBar: AppBar(
        title: Text('MAD Shopping'),
        actions: [
          Consumer<Cart>(
            builder: (context, cart, _) => Stack(
              children: [
                IconButton(
                  onPressed: null,
                  icon: Icon(Icons.shopping_cart_outlined),
                ),
                Positioned(
                  child: Container(
                    color: Colors.redAccent,
                    child: Text(
                      cart.totalQuantity > 99
                          ? '99+'
                          : cart.totalQuantity.toString(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  bottom: 5,
                  right: 5,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => showAddDialog(context),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Consumer<Products>(
        builder: (context, products, _) {
          print('consumer called');
          return ListView.builder(
            itemBuilder: (_, i) => ListTile(
              title: Text(products.items[i].name),
              trailing: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () =>
                        changeFavorite(context, products.items[i].id),
                    icon: Icon(
                      products.items[i].isFav
                          ? Icons.favorite
                          : Icons.favorite_outline,
                    ),
                  ),
                  IconButton(
                    onPressed: () => addToCart(context, products.items[i]),
                    icon: Icon(Icons.shopping_cart),
                  ),
                ],
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DetailsScreen(product: products.items[i]),
                ),
              ),
            ),
            itemCount: products.items.length,
          );
        },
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

  void addToCart(BuildContext ctx, Product p) {
    //provider : cart
    var cartProvider = Provider.of<Cart>(ctx, listen: false);
    var cartItem = CartItem(product: p, quantity: 23);
    cartProvider.add(cartItem);
  }
}
