import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/drawer.dart';
import '../../models/user.dart';
import '../edit_personal_info/edit_person_acc.dart';
import '../personal_information/person_info.dart';

class Setting extends StatefulWidget {



  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {

  int index =1;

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
              right:25 , top: 3,
            ),
            child: Text(
                'الإعدادات',
              style: TextStyle(
                  fontFamily: 'Scheherazade_New',
                  fontSize: 23,
              ),
            ),
          ),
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

      body: Column(
        children:
        [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30,  horizontal:10),
            child: GestureDetector(
              onTap: ()
              {
                // to go to the info screen
                Navigator.pushNamed(context, '/Show_personal_info');
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children:
                [
                  IconButton(
                    onPressed: ()
                    {
                      // to go to edit screen
                      Navigator.pushNamed(context, '/Edit_personal_info');

                    },
                    icon:Icon( Icons.edit_outlined,
                    color: Color(0xff4B6587),
                    )

                  ),
                  SizedBox(width: 35,),
                  Flexible(
                    child: Text(
                      '${usersData.users[index].userName}',
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Scheherazade_New',
                        fontSize:20,
                      ),
                    ),
                  ),
                  SizedBox(width: 15,),
                  if(usersData.users[index].isSeller)
                    Container(
                    width: 95,
                    height: 95,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: AssetImage(usersData.users[index].image.path),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(
            thickness: 2,
            color: Color(0xff4B6587),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
            [
              Container(
                height: 120.0,
                width: 154.0,
                color: Colors.transparent,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xffC8C6C6) ,Color(0xffF7F6F2) ,Color(0xffC8C6C6) ],
                      ),
                    ),
                    child: new Center(
                      child: new Text(
                        "عقارات مخفية",
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Scheherazade_New' ,
                            color: Colors.grey.shade800,
                        ),
                        textAlign: TextAlign.center,),
                    )),
              ),
              SizedBox(width: 15,),
              GestureDetector(
                onTap: ()
                {
                  Navigator.pushNamed(context, '/My_property');
                },
                child: Container(
                  height: 120.0,
                  width: 154.0,
                  color: Colors.transparent,
                  child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xffC8C6C6) ,Color(0xffF7F6F2) ,Color(0xffC8C6C6) ],
                        ),
                      ),
                      child: new Center(
                        child: new Text(
                          "عقاراتي",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Scheherazade_New' ,
                            color: Colors.grey.shade800,
                          ),
                          textAlign: TextAlign.center,),
                      )),
                ),
              ),
            ],
          ),
          SizedBox(height: 20,),
          Divider(thickness: 2.5 , color: Color(0xff4B6587), endIndent:10, indent: 10,),
          SizedBox(height: 20,),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
            [
              Container(
                height: 120.0,
                width: 154.0,
                color: Colors.transparent,
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xffC8C6C6) ,Color(0xffF7F6F2) ,Color(0xffC8C6C6) ],
                      ),
                    ),
                    child: new Center(
                      child: new Text(
                        "تسجيل الخروج",
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Scheherazade_New' ,
                          color: Colors.grey.shade800,
                        ),
                        textAlign: TextAlign.center,),
                    )),
              ),
              SizedBox(width: 15,),
              Container(
                height: 120.0,
                width: 154.0,
                color: Colors.transparent,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xffC8C6C6) ,Color(0xffF7F6F2) ,Color(0xffC8C6C6) ],
                      ),
                    ),
                    child: new Center(
                      child: new Text(
                        "من نحن ؟",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Scheherazade_New' ,
                          color: Colors.grey.shade800,
                        ),
                        textAlign: TextAlign.center,),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
