import 'package:flutter/material.dart';
import 'package:myproperty/models/places.dart';
import 'package:myproperty/models/user.dart';
import 'package:myproperty/modules/Map.dart';
import 'package:myproperty/modules/home_page/home_page.dart';
import 'modules/change_password/change_password.dart';
import 'modules/contact_seller/contact_scrren.dart';
import 'modules/edit_personal_info/edit_person_acc.dart';
import 'modules/edit_property_details/edit_property_info.dart';
import 'modules/enter_details/enter_details.dart';
import 'modules/forget_password/forgetpassword_screen.dart';
import 'modules/my_property/my_property.dart';
import 'modules/navigation_home_page/home.dart';
import 'modules/log_in/login_screen.dart';
import 'modules/personal_information/person_info.dart';
import 'modules/questions/questions_screen.dart';
import 'modules/setting/setting_screen.dart';
import 'modules/show_details/show_details.dart';
import 'modules/show_property_screen/Show_inGeneral.dart';
import 'modules/show_property_screen/show_property_screen.dart';
import 'modules/sign_up/signin_screen.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return ThemeProvider(
      initTheme: ThemeData.light(),
      builder: (_,theme) {
        return MultiProvider(
          providers:[
            ChangeNotifierProvider(create: (context) => places(),),
            ChangeNotifierProvider(create: (context) => Users(),),
          ] ,
         child: MaterialApp(
            theme: theme,
            debugShowCheckedModeBanner: false,
              home: Sign_in(),
           routes: {
             '/Sing_in' : (context) => Sign_in(),
             '/Log_in' : (context) => Login(),
             '/forget_password' : (context) => Forget_password(),
             '/Update_password' : (context) => Change_password(),
             '/Home_page' : (context) => dummyScreen(),
             '/Questions' : (context) => Questions(),
             '/Setting' : (context) => Setting(),
             '/Add_place' : (context) => Enter_Details(),
             '/Seller_Contact' : (context) => Contact(),
             '/Edit_personal_info' : (context) => edit_person_info(),
             '/Show_personal_info' : (context) => Person_info(),
             '/My_property' : (context) => My_Property(),
             '/Show_property_with_filter' : (context) => Show_Screen(),
             '/Show_property' : (context) => Show_InGeneral(),
             '/Show_property_info' : (context) => Show_Details(),
             '/Edit_property_info' : (context) => Edit_property(),
         },
          ),
        );
      },
    );

  }
}
