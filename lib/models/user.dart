import 'dart:io';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http ;
import 'package:provider/provider.dart';

class User {
  final int id;
  final String userName;
  final String email;
  final String password;
  final File image;
  final bool isSeller;
  final int phoneNumber ;
  final String whatsapp ;
  final String telegram;

  User({
    required this.phoneNumber,
    required this.whatsapp,
    this.telegram ='',
    required this.isSeller,
    required this.image,
    required this.email,
    required this.id,
    required this.password,
    required this.userName,
  });
}

class Users with ChangeNotifier {
  String _token = '' ;
  List<User> _users = [
    User(isSeller: false, image: FileImage(File("assets/images/person.jpg")).file , email: 'itsnoor@hotmail.com', id: 0, password: 'noor', userName: 'userName',phoneNumber: 094147883 ,whatsapp: 'ahgdd',),
    User(isSeller: true, image: FileImage(File("assets/images/back1.jpg")).file , email: 'itsAli@hotmail.com', id: 1, password: 'Ali', userName: 'Alihassan',phoneNumber: 0996736757 ,whatsapp: 'sfdjd;',telegram: 'asdfghg'),
  ];

  List<User> get users {
    return [..._users];
  }

  User findById(int id) {
    return _users.firstWhere((prod) => prod.id == id);
  }

  void updatePlace(int id, User newPlace) {
    final placeIndex = _users.indexWhere((element) => element.id == id);
    if (placeIndex >= 0) {
      _users[placeIndex] = newPlace;
      notifyListeners();
    } else {
      print('...');
    }
  }

  // sign
  // Future<void> singup (String name , String email , String password , String security_answer1 ,String security_answer2 ) async {
  //   String Myurl = 'http://192.168.43.149:8000/api/register' ;
  //   final response = await http.post(Uri.parse(Myurl),
  //     headers: {
  //       'Content-Type': 'application/json',
  //       // 'Content-Length' : '<calculated when request is sent>',
  //       // 'Host' : '<calculated when request is sent>',
  //       // 'User-Agent' : 'PostmanRuntime/7.32.3',
  //       // 'Accept':'*/*' ,
  //       // 'Accept-Encoding':'gzip, deflate, br',
  //       // 'Connection' : 'keep-alive'
  //     }
  //     ,
  //     body: json.encode({
  //       'name' : name ,
  //       'email' : email ,
  //       'password': password ,
  //       'security_answer1': security_answer1 ,
  //       'security_answer2': security_answer2 ,
  //     }),
  //
  //   );
  //   print(json.decode(response.body));
  // }
}


// security questions