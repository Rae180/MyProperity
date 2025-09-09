import 'dart:io';
class PlaceLocation {
  final double latitude;
  final double longitude;
  final String address;

  PlaceLocation({
    this.address = '',
    required this.latitude,
    required this.longitude,
  });
}

class Place {
  final bool isFavorite;
  final int id;
  final double price;
  final double area;
  final int ageOfPro;
  final int baths;
  final int numberFloor; // عدد الطوابق
  final int floor ; // رقم الطابق
  final bool isFurnitched;
  final bool parking;
  final bool kidsToys;
  final bool swimmingPool;
  final bool gym;
  final int rooms;
  final String description;
  final List<File> imageUrl;
  final bool isRent;
  final bool isBuy;
  final bool isCommerical;
  final bool isResdiental;
  final bool isEntertainment;
  final List<String> directions ;
  //final List<int> type;

  Place({
    required this.isFavorite,
    required this.description,
    required this.isBuy,
    required this.isCommerical,
    required this.isRent,
    required this.isResdiental,
    required this.isEntertainment,
    required this.swimmingPool,
    required this.ageOfPro,
    required this.isFurnitched,
    required this.kidsToys,
    required this.numberFloor,
    required this.floor,
    required this.price,
    required this.parking,
    required this.gym,
    required this.area,
    required this.rooms,
    required this.baths,
    required this.id,
    required this.imageUrl,
    required this.directions ,
    //required this.type = [] ,
  });
}
// comments and rating :