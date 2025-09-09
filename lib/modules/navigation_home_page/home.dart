import 'package:flutter/material.dart';
import 'package:myproperty/modules/home_page/home_page.dart';
import 'package:myproperty/modules/setting/setting_screen.dart';
import '../favorite/favoriteScreen.dart';
import '../notificationsScreen/notificationsScreen.dart';

class dummyScreen extends StatefulWidget {
  static const String namedRoute = '/dummy-screen';

  @override
  State<dummyScreen> createState() => _dummyScreenState();
}

class _dummyScreenState extends State<dummyScreen> {
  int currentTab = 3;
  final List<Widget> Screens = [
    DemoScreen(),//Homepage
    favoriteScreen(),
    notificationsScreen(),
    Setting(),
  ];

  final PageStorageBucket bucket = PageStorageBucket();
  Widget currenScreen = DemoScreen();
  // the defualt screen when the user open the app
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageStorage(
        bucket: bucket,
        child: currenScreen,
      ),
      floatingActionButton: SizedBox(
        height: 55,
        width:  55,
        child: FloatingActionButton(
          onPressed: ()
          {
                 //is seller
            //Navigator.pushNamed(context, '/Add_place');
                //is not seller
            Navigator.pushNamed(context, '/Seller_Contact');
          },
          child: const Icon(
            Icons.add,
          ),
          backgroundColor: Color(0xffC8C6C6),
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling, //animation for the action button
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Color(0xff4B6587),
        shape: const CircularNotchedRectangle(),
        notchMargin: 7,
        child: Container(
          height:52,
          child: Row(
            //the main row that holds all the elements of the bottom bar
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                // the left part of the  main row
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                       currenScreen = Setting();
                        currentTab = 0;
                      });
                    },
                    minWidth: 30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.settings,
                          color: currentTab == 0 ? Colors.grey.shade500 : Color(0xffF7F6F2),
                        ),
                        Text(
                          'الإعدادات',
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            fontSize:12,
                            color: currentTab == 0 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        currenScreen = notificationsScreen(); // the homepage
                        currentTab = 1;
                      });
                    },
                    minWidth: 30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_active,
                          color: currentTab == 1 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                        ),
                        Text(
                          'الإشعارات',
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            fontSize:12,
                            color: currentTab == 1 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                // the right part of the main row
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        currenScreen = favoriteScreen();
                        currentTab = 2;
                      });
                    },
                    minWidth: 30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite,
                          color: currentTab == 2 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                        ),
                        Text(
                          'المفضلة',
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            fontSize:13,
                            color: currentTab == 2 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        currenScreen = DemoScreen();
                        currentTab = 3;
                      });
                    },
                    minWidth: 30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.home_filled,
                          color: currentTab == 3 ?  Colors.grey.shade500 : Color(0xffF7F6F2),
                        ),
                        Text(
                          'الرئيسية',
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            fontSize:13,
                            color: currentTab == 3 ?  Colors.grey.shade500  : Color(0xffF7F6F2),
                          ),
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


