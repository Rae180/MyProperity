import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;
import 'package:like_button/like_button.dart';

import '../../models/drawer.dart';

class MostRating
{
  final String? image ;
  final double?  price ;
  final double? rate ;
  final String? City ;
  final String? purpos ;

  MostRating({
    this.image,
    this.price,
    this.rate,
    this.City,
    this.purpos
});

}

class Homepage_forEntertaining extends StatefulWidget {
  const Homepage_forEntertaining({Key? key}) : super(key: key);



  @override
  State<Homepage_forEntertaining> createState() => _Homepage_forEntertainingState();
}

class _Homepage_forEntertainingState extends State<Homepage_forEntertaining> {

  List<MostRating> mostRating =
  [

  ] ;
  final bool isEntertaining = false;
  double price = 1425897;

  @override
  Widget build(BuildContext context) {
    final Size devicSize = MediaQuery.of(context).size;
    final double appBarHeight = devicSize.height / 3;
    return ThemeSwitchingArea(
      child: Scaffold(
        drawer: DrawerScence(),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(appBarHeight),
          // app barزيادة طول ال
          child: AppBar(
            iconTheme: IconThemeData(
                color: Color(0xffC8C6C6),
                size: 28
            ),
            //to change the drawer icon color
            elevation: 15,
            actions: [
              ThemeSwitcher.withTheme(
                builder: (context,switcher,theme) => AnimatedCrossFade(
                  duration: Duration(milliseconds: 500),
                  firstChild: IconButton(
                    onPressed: () => switcher.changeTheme(theme: theme.brightness == Brightness.light ? ThemeData.dark() : ThemeData.light()),
                    icon: const Icon(
                      Icons.dark_mode,
                      color: Color(0xffF7F6F2),
                      size: 28,
                    ),
                  ),
                  secondChild : IconButton(

                    onPressed: () => switcher.changeTheme(theme: theme.brightness == Brightness.light ? ThemeData.dark() : ThemeData.light()),
                    icon: const Icon(
                      Icons.light_mode,
                      color: Color(0xffF7F6F2),
                      size: 28,
                    ),
                  ),
                  // Dark mood change color
                  crossFadeState: theme.brightness ==  Brightness.light ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                ),
              ),
              IconButton(onPressed: ()
              {

              },
                icon: Icon(Icons.deck_sharp,color: Colors.white,),)
            ],
            flexibleSpace: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      primary: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      width: 270,
                      child: Row(
                        children: [
                          Text(
                            'أبحث عمّا تريد ...                                     ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(

                                color: Colors.grey,
                                fontFamily: 'Scheherazade_New'

                            ),
                          ),
                          SizedBox(width: 10,),
                          const Icon(

                            Icons.search,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
              // الwidgets الموضوعة داخل المساحة الجديدة في ال appbar
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25) , bottomRight: Radius.circular(25)),
                image: DecorationImage(
                  image: AssetImage('assets/images/back4.jpg'),
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            //هون منشان نقدر نحط صورة بال appbar
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25)),
            ),
          ),
        ),
        extendBodyBehindAppBar: true,
        //شكل ال appbar
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            const SizedBox(
              height: 295,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  end: 20
              ),
              child: Text(
                'الأقسام',
                style: TextStyle(
                    fontSize: 25,
                    fontFamily: 'Scheherazade_New'
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
              [
                shapesBuilder(
                  Icons.deck_rounded,
                  'ترفيهي',
                  isEntertaining,
                ),
              ],
              //المربعات اللي اسفل ال appbar
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              'الأكثر تقيمًا   ',
              style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New'
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8,start: 8),
              child: Container(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemBuilder: (context , index )=> buildMostRating(),
                  separatorBuilder: (context , index) => SizedBox(width: 20,),
                  itemCount: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }

  Widget buildMostRating() => Row(
    children:
    [
      Container(
        width: 220,
        height: 150,
        decoration:BoxDecoration(
          color: Color(0xffEDEDED),
          border: Border.all(
            width: 1.5,
            color: Color(0xffC8C6C6),
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(50),
            bottomRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
          boxShadow:
          [
            BoxShadow(
              color: Colors.grey.shade500,
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(4,3),
            ),
          ],
        ),

        child: Container(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children:
            [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children:
                    [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                            end: 20 , top: 15
                        ),
                        child: LikeButton(
                          bubblesColor: BubblesColor(
                            dotPrimaryColor: Colors.deepPurpleAccent,
                            dotSecondaryColor: Colors.yellow,
                          ),
                          //likeCount: 120,
                          countPostion: CountPostion.bottom,
                          size: 30,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          end: 20 ,
                        ),
                        child: Text(
                          '4.5',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            color: Colors.black,
                            fontSize: 25,

                          ),
                        ),),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 120,
                          height: 100,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 2,
                              color: Color(0xff9D9D9D),
                            ),
                            color: Colors.grey,
                            image: DecorationImage(
                              image: AssetImage('assets/images/house.jpg'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomRight: Radius.circular(10),
                              bottomLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Padding(
                            padding: EdgeInsetsDirectional.only(
                                end: 10
                            ),
                            child: Row(
                              children:
                              [
                                Container(
                                  alignment: AlignmentDirectional.topCenter,
                                  width: 55,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: Color(0xffB2B2B2),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                      bottomLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                  ),

                                  child: Text(
                                    'مزرعة',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Scheherazade_New',
                                      color: Color(0xffEDEDED),
                                      fontSize: 13,

                                    ),
                                  ),
                                ),
                                SizedBox(width: 5,),
                                Container(
                                  alignment: AlignmentDirectional.topCenter,
                                  width: 55,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: Color(0xffAAAAAA),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                      bottomLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    'للآجار',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Scheherazade_New',
                                      color: Color(0xffEDEDED),
                                      fontSize: 12,

                                    ),
                                  ),

                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),


      ),
    ],
  );
  Widget shapesBuilder(IconData iconeem, String title, bool flag) => InkWell(
    onTap: () {
      setState(() {
        flag = true;
      });
    },
    child: Container(
      height: 85,
      width: 85,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(
            12,
          ),
        ),
        border: Border.all(
            width: 2,
            color: Colors.grey.shade400
        ),
        gradient: LinearGradient(
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
          colors: [Color(0xffF0E5CF) ,Color(0xffF7F6F2) ,Color(0xffC8C6C6) ,Color(0xffF7F6F2),Color(0xffF0E5CF) ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            iconeem,
            size: 33,
            color: Color(0xff1A120B),
          ),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Scheherazade_New',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xff1A120B),

            ),
          ),
        ],
      ),
    ),
  );
  }

String formatPrice(double price) {
  final formatter = NumberFormat('#,##0', 'ar_SY');
  return formatter.format(price);
}