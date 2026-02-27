import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement_2026/models/product.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    var nameCtrl = TextEditingController();
    var descCtrl = TextEditingController();
    var priceCtrl = TextEditingController();
    nameCtrl.text = product.name;
    descCtrl.text = product.description;
    priceCtrl.text = product.price.toString();
    return Consumer<Products>(
      child: ListView(
        padding: .all(8),
        children: [
          TextField(
            controller: nameCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Name'),
            ),
          ),
          Gap(12),
          TextField(
            controller: descCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Description'),
            ),
          ),
          Gap(12),
          TextField(
            controller: priceCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('Price'),
            ),
          ),
        ],
      ),
      builder: (context, products, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Details'),
            actions: [
              IconButton(
                onPressed: () => changeFav(context),
                icon: Icon(
                  product.isFav ? Icons.favorite : Icons.favorite_outline,
                ),
              ),
            ],
          ),
          body: child,
        );
      },
    );
  }

  void changeFav(BuildContext ctx) {
    var productsProvider = Provider.of<Products>(ctx, listen: false);
    productsProvider.toggleFavoriteById(product.id);
  }
}

// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:provider/provider.dart';
// import 'package:statemanagement_2026/models/product.dart';

// class DetailsScreen extends StatelessWidget {
//   const DetailsScreen({super.key, required this.product});

//   final Product product;

//   @override
//   Widget build(BuildContext context) {
//     var nameCtrl = TextEditingController();
//     var descCtrl = TextEditingController();
//     var priceCtrl = TextEditingController();
//     nameCtrl.text = product.name;
//     descCtrl.text = product.description;
//     priceCtrl.text = product.price.toString();
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Details'),
//         actions: [
//           Consumer<Products>(
//             builder: (context, products, _) {
//               return IconButton(
//                 onPressed: () => changeFav(context),
//                 icon: Icon(
//                   product.isFav ? Icons.favorite : Icons.favorite_outline,
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: .all(8),
//         children: [
//           TextField(
//             controller: nameCtrl,
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               label: Text('Name'),
//             ),
//           ),
//           Gap(12),
//           TextField(
//             controller: descCtrl,
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               label: Text('Description'),
//             ),
//           ),
//           Gap(12),
//           TextField(
//             controller: priceCtrl,
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               label: Text('Price'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void changeFav(BuildContext ctx) {
//     var productsProvider = Provider.of<Products>(ctx, listen: false);
//     productsProvider.toggleFavoriteById(product.id);
//   }
// }
