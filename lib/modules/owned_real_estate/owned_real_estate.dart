// import 'package:flutter/material.dart';
// import 'package:myproperty/modules/place_add.dart';
// import 'package:myproperty/modules/place_lock.dart';
// import 'package:provider/provider.dart';
//
// import '../../models/drawer.dart';
// import '../../models/places.dart';
//
// class UserPlace extends StatelessWidget {
//   static const String namedRoute = '/user-place';
//
//   @override
//   Widget build(BuildContext context) {
//     final productsData = Provider.of<places>(context);
//     return Scaffold(
//       drawer: DrawerScence(),
//       appBar: AppBar(
//         title: const Text(
//           'Add a place!',
//         ),
//         actions: [
//           IconButton(
//             onPressed: () {
//               Navigator.of(context).pushNamed(AddPlace.namedRoute);
//             },
//             icon: const Icon(
//               Icons.add_business_outlined,
//             ),
//           ),
//           // the iconbutton to adding a new place
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8),
//         child: ListView.builder(
//           itemCount: productsData.items.length, // the number of the items
//           itemBuilder: (_, index) => PlaceLook(
//             id: productsData.items[index].id,
//             price: productsData.items[index].price,
//             title: productsData.items[index].title,
//             imageUrl: productsData.items[index].imageUrl,
//           ),
//           // here i used the placelook widget that i built
//         ),
//       ),
//     );
//   }
// }
