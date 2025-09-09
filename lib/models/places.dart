import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/place.dart';

class places with ChangeNotifier {
  List<Place> _items = [
    Place(isFavorite: true, description: 'des', isBuy: true, isCommerical: false, isRent: false , isResdiental: true, isEntertainment: false, swimmingPool: true, ageOfPro: 2010, isFurnitched: true, kidsToys: false, numberFloor: 2, price: 300, parking: true, gym: false, area: 200.0, rooms: 5, baths: 2, id: 0, imageUrl:[ FileImage(File("assets/images/back1.jpg")).file],directions: ["شرقي"] ,floor: 0),
    Place(isFavorite: false, description: 'vvvvv', isBuy: false, isCommerical: true, isRent: true , isResdiental: false, isEntertainment: false, swimmingPool: false, ageOfPro: 2000, isFurnitched: false, kidsToys: true, numberFloor: 1, price: 9000, parking: false, gym: true, area: 900.5, rooms: 10, baths: 3, id: 1, imageUrl: [FileImage(File("assets/images/back3.jpg")).file],directions: ["غربي","شمالي"] ,floor: 2)
  ];

  List<Place> get items {
    return [..._items];
  }

  Place findById(int id) {
    return _items.firstWhere((prod) => prod.id == id);
  }

  void addPlace(Place placee) {
    final newPlace = Place(
      isFavorite: placee.isFavorite,
      description: placee.description,
      isBuy: placee.isBuy,
      isCommerical: placee.isCommerical,
      isRent: placee.isRent,
      isResdiental: placee.isResdiental,
      isEntertainment: placee.isEntertainment,
      swimmingPool: placee.swimmingPool,
      ageOfPro: placee.ageOfPro,
      isFurnitched: placee.isFurnitched,
      kidsToys: placee.kidsToys,
      numberFloor: placee.numberFloor,
      price: placee.price,
      parking: placee.parking,
      gym: placee.gym,
      area: placee.area,
      rooms: placee.rooms,
      baths: placee.baths,
      id: placee.id,
      imageUrl: placee.imageUrl,
      floor: placee.floor,
      directions: placee.directions,
    );
    _items.add(newPlace);
    notifyListeners();
  }

  void updatePlace(int id, Place newPlace) {
    final placeIndex = _items.indexWhere((element) => element.id == id);
    if (placeIndex >= 0) {
      _items[placeIndex] = newPlace;
      notifyListeners();
    } else {
      print('...');
    }
  }

  void deletePlace(int id) {
    _items.removeWhere((element) => element.id == id);
    notifyListeners();
  }
}
