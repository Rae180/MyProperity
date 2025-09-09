// import 'package:flutter/material.dart';
// import 'package:myproperty/modules/place_add.dart';
// import 'package:myproperty/models/places.dart';
// import 'package:provider/provider.dart';
//
//
//
// class PlaceLook extends StatelessWidget {
//   final String id;
//   final String title;
//   final String imageUrl;
//   final double price;
//
//   PlaceLook({
//     required this.id,
//     required this.imageUrl,
//     required this.title,
//     required this.price,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ListTile(
//           subtitle: Text(price.toString()),
//           leading: CircleAvatar(
//             backgroundImage: NetworkImage(imageUrl),
//           ),
//           onTap: () {},
//           title: Text(title),
//           trailing: Row(
//             children: [
//               IconButton(
//                 onPressed: () {
//                   Navigator.of(context).pushNamed(
//                     AddPlace.namedRoute,
//                     arguments: id,
//                   );
//                 },
//                 icon: const Icon(
//                   Icons.edit_outlined,
//                 ),
//               ),
//               IconButton(
//                 onPressed: () {
//                   Provider.of<places>(context, listen: false).deletePlace(id);
//                 },
//                 icon: const Icon(
//                   Icons.delete_outline,
//                   color: Colors.red,
//                 ),
//               ),
//               IconButton(
//                 onPressed: () {},
//                 icon: const Icon(
//                   Icons.hide_source,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const Divider(),
//       ],
//     );
//   }
// }
