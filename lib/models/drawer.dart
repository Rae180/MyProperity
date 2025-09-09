import 'package:flutter/material.dart';
import 'package:myproperty/modules/setting/setting_screen.dart';
import '../modules/owned_real_estate/owned_real_estate.dart';
import 'package:provider/provider.dart';
import '../models/user.dart';


class DrawerScence extends StatelessWidget {
  int index =1;
  @override
  Widget build(BuildContext context) {
    final usersData = Provider.of<Users>(context);
    return Drawer(
      backgroundColor: Color(0xffEFEFEF),
      child: Column(
        children: [
          GestureDetector(
            onTap: ()
            {
              Navigator.pushNamed(context, '/Show_personal_info');
            },
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(
                    width: 5,
                    color: Colors.grey.shade500,
                  ),

                ),
                image: DecorationImage(
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.fitWidth,
                  image: AssetImage(
                    'assets/images/back1.jpg',
                  ),
                ),
              ),
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  top: 80 , start: 20 , end: 20,
                ),
                child: Row(
                  children: [
                     if(usersData.users[index].isSeller)
                     CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(usersData.users[index].image.path)),
                    SizedBox(width: 15,),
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
                    )
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 20,
          ),
          ListTile(
            leading: const Icon(
              Icons.home_outlined,
              size: 27,
              color: Color(0xff4B6587),
            ),
            title: const Text(
              'الصفحة الرئيسية',
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Scheherazade_New',
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/Home_page');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.add_business_outlined,
              size: 27,
              color: Color(0xff4B6587),
            ),
            title: const Text(
              'أضف عقارًا',
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Scheherazade_New'

              ),
            ),
            onTap: () {
             Navigator.pushNamed(context, '/Add_place');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.settings_outlined,
              size: 27,
              color: Color(0xff4B6587),
            ),
            title: const Text(
              'الإعدادات',
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Scheherazade_New'

              ),
            ),
            onTap: ()
            {
              Navigator.pushNamed(context, '/Setting');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.exit_to_app,
              size: 27,
              color: Color(0xff4B6587),
            ),
            title: const Text(
              'تسجيل خروج',
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Scheherazade_New'

              ),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
