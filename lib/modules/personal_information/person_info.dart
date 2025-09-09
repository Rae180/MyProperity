import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myproperty/modules/setting/setting_screen.dart';
import 'package:provider/provider.dart';

import '../../models/drawer.dart';
import '../../models/user.dart';

class Person_info extends StatefulWidget {

  @override
  State<Person_info> createState() => _Person_infoState();
}

class _Person_infoState extends State<Person_info> {

  int index = 0 ;
  @override
  Widget build(BuildContext context) {
    final usersData = Provider.of<Users>(context);
    return Scaffold(
      drawer: DrawerScence(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions:
        [
          Padding(
            padding: const EdgeInsets.only(
              right: 5 , top: 3,
            ),
            child: Text(
              'الملف الشخصي',
              style: TextStyle(
                  fontFamily: 'Scheherazade_New',
                  fontSize: 22
              ),
            ),
          ),
          IconButton(
              onPressed: ()
              {
                Navigator.pop(
                  context,
                  MaterialPageRoute(builder: (context) => Setting()),
                );
              },
              icon: Icon(
                Icons.arrow_forward_ios,
              ),)
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20) , bottomRight: Radius.circular(20)),
            gradient: LinearGradient(
              colors: [Color(0xffC8C6C6) , Color(0xff4B6587)],
            ),
          ),
        ),
        elevation: 0.0,
      ),
      body: Container(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: TextDirection.rtl,
            children:
            [

              SizedBox(height: 40,),
              if(usersData.users[index].isSeller)
              Text(
                  '   ◍ الصورة الشخصية',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',

                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 220,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Center(
                child: Container(
                  width: 130.0,
                  height: 130.0,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Color(0xffC8C6C6),
                      width: 2
                    ),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(10.0),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image:AssetImage("assets/images/background6.jpg"),
                    ),
                  ),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              SizedBox(height: 20,),
              Text(
                '   ◑ الإسم الكامل ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              SizedBox(
                width: 180,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              SizedBox(height: 15,),
              Text(
                '   ◐ ${usersData.users[index].userName}',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  //decoration: TextDecoration.underline,
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              SizedBox(height: 20,),
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              SizedBox(height: 20,),
              Text(
                '   ◑ البريد الإلكتروني ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              SizedBox(
                width: 210,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              SizedBox(height: 15,),
              Text(
                '   ◐ ${usersData.users[index].email} ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  //decoration: TextDecoration.underline,
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              //WARNINING
              // المعلومات من هون لتحت ما بتطلع الا اذا كان المستخدم مالك عقار
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ رقم الهاتف ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◐ ${usersData.users[index].phoneNumber} ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  //decoration: TextDecoration.underline,
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ Whatsapp ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◐ ${usersData.users[index].whatsapp}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  //decoration: TextDecoration.underline,
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ Telegram ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◐ ${usersData.users[index].telegram}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  //decoration: TextDecoration.underline,
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),

            ],
          ),
        ),
      ),

    );
  }
}
