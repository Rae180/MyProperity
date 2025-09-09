import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';

import '../../models/drawer.dart';
import '../../models/places.dart';


class My_Property extends StatefulWidget {

  @override
  State<My_Property> createState() => _My_PropertyState();
}

class _My_PropertyState extends State<My_Property> {
  int index = 0 ;

  @override
  Widget build(BuildContext context) {
    final placesData = Provider.of<places>(context) ;
    return Scaffold(
      drawer: DrawerScence(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions:
        [
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.add_business_outlined,
              color: Colors.white,
            ),
          ),
          IconButton(
            onPressed: ()
            {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),),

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
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children:
            [
              Container(
                width: 150,
                height: 190,
                decoration:BoxDecoration(
                  color: Color(0xffEDEDED),
                  border: Border.all(
                    width: 1.5,
                    color: Color(0xffC8C6C6),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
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
                child: Column(
                  children:
                  [
                    SizedBox(height: 10,),
                    //الصورة
                    Container(
                      width: 140,
                      height: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: Colors.black,
                        ),
                        color: Colors.grey,
                        image: DecorationImage(
                          image: FileImage(File('${placesData.items[index].imageUrl}')),
                          fit: BoxFit.cover,
                        ),

                      ),
                    ),
                    // رقم العقار
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        end: 8, top: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                              '${placesData.items[index].id}',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                          Text(
                              "رقم العقار : ",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                        ],
                      ),
                    ),
                    //ازرار الاخفاء والحذف والتعديل
                    Row(
                      children:
                      [
                        IconButton(
                            onPressed: ()
                            {
                              placesData.deletePlace(placesData.items[index].id);
                            },
                            icon: Icon(
                              Icons.delete_outline,
                              color: Color(0xffCD0404),
                              size: 25,
                            ),
                        ),
                        IconButton(
                          onPressed: ()
                          {},
                          icon: Icon(
                            Icons.remove_red_eye_outlined,
                            color: Color(0xff7D7463),
                            size: 25,
                          ),
                        ),
                        IconButton(
                          onPressed: ()
                          {
                            Navigator.pushNamed(context, '/Edit_property_info');
                           // arguments: id,
                         // );
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: Color(0xff4B6587),
                            size: 25,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

              ),
              SizedBox(width: 20,),
              Container(
                width: 150,
                height: 190,
                decoration:BoxDecoration(
                  color: Color(0xffEDEDED),
                  border: Border.all(
                    width: 1.5,
                    color: Color(0xffC8C6C6),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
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
                child: Column(
                  children:
                  [
                    SizedBox(height: 10,),
                    //الصورة
                    Container(
                      width: 140,
                      height: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: Colors.black,
                        ),
                        color: Colors.grey,
                        image: DecorationImage(
                          image: AssetImage('assets/images/house.jpg'),
                          fit: BoxFit.cover,
                        ),

                      ),
                    ),
                    // رقم العقار
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        end: 8, top: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            '155',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                          Text(
                            "رقم العقار : ",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                        ],
                      ),
                    ),
                    //ازرار الاخفاء والحذف والتعديل
                    Row(
                      children:
                      [
                        IconButton(
                          onPressed: ()
                          {},
                          icon: Icon(
                            Icons.delete_outline,
                            color: Color(0xffCD0404),
                            size: 25,
                          ),
                        ),
                        IconButton(
                          onPressed: ()
                          {
                           // Provider.of<places>(context, listen: false).deletePlace(id);
                          },
                          icon: Icon(
                            Icons.remove_red_eye_outlined,
                            color: Color(0xff7D7463),
                            size: 25,
                          ),
                        ),
                        IconButton(
                          onPressed: ()
                          {},
                          icon: Icon(
                            Icons.edit_outlined,
                            color: Color(0xff4B6587),
                            size: 25,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

              ),
            ],
          ),
        ),
      ),

    );
  }
}

/*GridView.builder(
          itemCount: 10, // Replace with your desired item count
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Number of columns
          ),
          itemBuilder: (BuildContext context, int index) {
            if (index.isOdd) {
              // Add spacing between items
              return SizedBox.shrink();
            }

            final itemIndex = index ~/ 2;

            return Row(
              children: [
                Expanded(
                  child:
                Expanded(
                  child:
                ),
              ],
            );
          }
      ),*/