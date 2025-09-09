
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:like_button/like_button.dart';
import 'dart:ui' as ui;
import '../../models/drawer.dart';



class Show_InGeneral extends StatefulWidget {
  const Show_InGeneral({Key? key}) : super(key: key);

  @override
  State<Show_InGeneral> createState() => _Show_InGeneralState();
}
double price = 1425897 ;


class _Show_InGeneralState extends State<Show_InGeneral> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerScence(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20) , bottomRight: Radius.circular(20)),
            gradient: LinearGradient(
              colors: [Color(0xffC8C6C6) , Color(0xffF7F6F2),Color(0xffC8C6C6)],
            ),
          ),
        ),
        elevation: 0.0,
        actions:
        [
          Padding(
            padding: const EdgeInsetsDirectional.only(
                top: 5
            ),
            child: IconButton(
              onPressed: ()
              {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
              ),),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children:
            [
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsetsDirectional.only(
                    end: 15
                ),
                child: Text(
                  'النتائج',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xff4B6587),
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8,start: 8,bottom: 10),
                child: Container(

                  child: ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context , index )=> buildPropertyCard(),
                    separatorBuilder: (context , index) => Divider(color: Colors.grey.shade300,thickness: 1,height: 30,endIndent: 5,indent: 5),
                    itemCount: 5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
Widget buildPropertyCard() => GestureDetector(
  onTap: ()
  {
    //WARNING
    Navigator.pushNamed( BuildContext as BuildContext, '/Show_property_info');
  },
  child:   Container(
    width: 330,
    height: 120,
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


    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children:
      [
        Expanded(
          flex: 1 ,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children:
            [
              LikeButton(
                bubblesColor: BubblesColor(
                  dotPrimaryColor: Colors.deepPurpleAccent,
                  dotSecondaryColor: Colors.yellow,
                ),
                likeCount: 120,
                countPostion: CountPostion.bottom,
                size: 40,
              ),
            ],
          ),
        ),
        SizedBox(width: 10,),
        Expanded(
          flex: 2,

          child: Column(
            children:
            [
              Row(
                children:
                [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: 20 , start: 15
                    ),
                    child: Row(
                      children:
                      [
                        Container(
                          alignment: AlignmentDirectional.topCenter,
                          width: 50,
                          height: 30,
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
                            'فيلا',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              color: Color(0xffEDEDED),
                              fontSize: 15,

                            ),
                          ),
                        ),
                        SizedBox(width: 5,),
                        Container(
                          alignment: AlignmentDirectional.topCenter,
                          width: 50,
                          height: 30,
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
                            'مهاجرين',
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
              SizedBox(height: 10,),
              Flexible(
                child: Text(
                  formatPrice(price),
                  textDirection: ui.TextDirection.ltr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: 'Scheherazade_New',
                      fontWeight: FontWeight.w500,
                      fontSize: 23
                  ),
                ),
              ),

            ],
          ),
        ),

        SizedBox(width: 10,),
        Container(
          width: 110,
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
        SizedBox(width:  5,),
      ],
    ),
  ),
);

String formatPrice(double price) {
  final formatter = NumberFormat('#,##0', 'ar_SY');
  return formatter.format(price);
}

