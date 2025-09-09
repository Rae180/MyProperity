// import 'package:flutter/material.dart';
// import 'package:myproperty/models/place.dart';
// import 'package:myproperty/models/places.dart';
// import 'package:provider/provider.dart';
//
//
//
// class AddPlace extends StatefulWidget {
//   static const String namedRoute = '/Add-place-Screen';
//   @override
//   State<AddPlace> createState() => _AddPlaceState();
// }
//
// class _AddPlaceState extends State<AddPlace> {
//   final _form = GlobalKey<FormState>();
//
//   var _initValue = {
//     'title': '',
//     'descreption': '',
//     'price': '',
//     'imageUrl': '',
//   };
//   var _isInit = true;
//
//   @override
//   void didChangeDependencies() {
//     if (_isInit) {
//       final placeId = ModalRoute.of(context)?.settings.arguments as String;
//       if (placeId != null) {
//         _editedPlace =
//             Provider.of<places>(context, listen: false).findById(placeId);
//         _initValue = {
//           'title': _editedPlace.title,
//           'descreption': _editedPlace.description,
//           'price': _editedPlace.price.toString(),
//           'imageUrl': _editedPlace.imageUrl,
//         };
//       }
//     }
//     _isInit = false;
//     super.didChangeDependencies();
//   }
//
//   var _editedPlace = Place(
//     isFavorite: false,
//     description: '',
//     isBuy: false,
//     isCommerical: false,
//     isRent: false,
//     isResdiental: false,
//     isEntertainment: false,
//     swimmingPool: false,
//     ageOfPro: 0,
//     isFurnitched: false,
//     kidsToys: false,
//     numberFloor: 0,
//     price: 0.0,
//     parking: false,
//     gym: false,
//     area: 0.0,
//     rooms: 0,
//     baths: 0,
//     id: '',
//     title: '',
//     imageUrl: '',
//   );
//   void _saveForm() {
//     _form.currentState!.save();
//     if (_editedPlace.id != null) {
//       Provider.of<places>(context, listen: false)
//           .updatePlace(_editedPlace.id, _editedPlace);
//     } else {
//       Provider.of<places>(context, listen: false).addPlace(_editedPlace);
//     }
//     Navigator.of(context).pop();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         actions: [
//           IconButton(
//             onPressed: _saveForm,
//             icon: const Icon(Icons.save_sharp),
//           ),
//         ],
//         title: const Text('Edit'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(17.0),
//         child: Form(
//           child: ListView(
//             children: [
//               TextFormField(
//                 initialValue: _initValue['title'],
//                 key: _form,
//                 textInputAction: TextInputAction.next,
//                 decoration: InputDecoration(
//                   enabledBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       style: BorderStyle.solid,
//                       color: Colors.green,
//                       width: 2,
//                     ),
//                     borderRadius: BorderRadius.all(
//                       Radius.circular(
//                         12,
//                       ),
//                     ),
//                   ),
//                   focusedBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       style: BorderStyle.solid,
//                       color: Colors.green,
//                       width: 2,
//                     ),
//                     borderRadius: BorderRadius.all(
//                       Radius.circular(
//                         12,
//                       ),
//                     ),
//                   ),
//                   label: Text('Title'),
//                   labelStyle: const TextStyle(
//                     fontSize: 20,
//                   ),
//                   floatingLabelBehavior: FloatingLabelBehavior.auto,
//                   border: InputBorder.none,
//                 ),
//                 onFieldSubmitted: (_) {
//                   _saveForm();
//                 },
//                 onSaved: (value) {
//                   _editedPlace = Place(
//                     isFavorite: _editedPlace.isFavorite,
//                     title: value!,
//                     description: _editedPlace.description,
//                     ageOfPro: _editedPlace.ageOfPro,
//                     area: _editedPlace.area,
//                     baths: _editedPlace.baths,
//                     gym: _editedPlace.gym,
//                     id: _editedPlace.id,
//                     imageUrl: _editedPlace.imageUrl,
//                     isBuy: _editedPlace.isBuy,
//                     isRent: _editedPlace.isRent,
//                     swimmingPool: _editedPlace.swimmingPool,
//                     isEntertainment: _editedPlace.isEntertainment,
//                     isResdiental: _editedPlace.isResdiental,
//                     numberFloor: _editedPlace.numberFloor,
//                     rooms: _editedPlace.rooms,
//                     kidsToys: _editedPlace.kidsToys,
//                     price: _editedPlace.price,
//                     isCommerical: _editedPlace.isCommerical,
//                     isFurnitched: _editedPlace.isFurnitched,
//                     parking: _editedPlace.parking,
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
