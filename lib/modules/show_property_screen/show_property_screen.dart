import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:like_button/like_button.dart';
import 'dart:ui' as ui;
import '../../models/drawer.dart';

class Show_Screen extends StatefulWidget {
  const Show_Screen({Key? key}) : super(key: key);

  @override
  State<Show_Screen> createState() => _Show_ScreenState();
}
    double price = 1425897 ;
    double min = 100000 ;
    double max = 1000000000 ;
    int rooms = 1 ;
    bool isFurnished = false ;
    bool isNotFurnished = false ;

// List<String> dropdownOptions = ['حسب التايب', 'حسب التايب1 ', 'حسب التايب2 ', '4 حسب التايب'];
    // String selectedValue = 'لا شيء';



class _Show_ScreenState extends State<Show_Screen> {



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
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,vertical: 5
                ),
                child: SingleChildScrollView(
                  reverse: true,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 300,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'حالة العقار',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        SizedBox(height: 20,),

                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children:
                                          [
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  isNotFurnished = !isNotFurnished ;
                                                  if(isFurnished == true)
                                                  {
                                                    isFurnished  = !isFurnished;
                                                  }
                                                });
                                              },
                                              child: Container(
                                                height: 65,
                                                width: 80,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color:isNotFurnished ? Color(0xff9DB2BF) : Color(0xff4B6587),
                                                    width: 2.5,
                                                  ),
                                                  color: isNotFurnished ? Color(0xff526D82) : Color(0xffC8C6C6),
                                                  borderRadius: BorderRadius.all(Radius.circular(20.0)),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    "غير مفروش",
                                                    style: TextStyle(fontSize: 18, color: Colors.white,fontFamily: 'Scheherazade_New'),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 35,),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  isFurnished  = !isFurnished;
                                                  if (isNotFurnished == true)
                                                  {
                                                    isNotFurnished = !isNotFurnished ;
                                                  }
                                                });
                                              },
                                              child: Container(
                                                height: 65,
                                                width: 80,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color:isFurnished ? Color(0xff9DB2BF) : Color(0xff4B6587),
                                                    width: 2.5,
                                                  ),
                                                  color: isFurnished ? Color(0xff526D82) : Color(0xffC8C6C6),
                                                  borderRadius: BorderRadius.all(Radius.circular(20.0)),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    "مفروش",
                                                    style: TextStyle(fontSize: 20, color: Colors.white,fontFamily: 'Scheherazade_New'),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 20,),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 65,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'مفروش',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 200,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'حدد عدد الغرف ',
                                            style: TextStyle(
                                              fontSize: 22,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children:
                                          [
                                            TextButton(
                                              onPressed: ()
                                              {
                                                setState(() {
                                                  rooms++;
                                                });
                                              },
                                              child: Text(
                                                '+',
                                                style: TextStyle(
                                                    fontSize: 20,
                                                    color: Color(0xff4B6587),
                                                    fontFamily: 'Scheherazade_New',
                                                    fontWeight: FontWeight.bold
                                                ) ,
                                              ),
                                              style: ButtonStyle(
                                                overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                                              ),
                                            ),
                                            Text(
                                              '${rooms}',
                                              style: TextStyle(
                                                fontSize: 25,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Scheherazade_New',
                                              ) ,
                                            ),
                                            TextButton(
                                              onPressed: ()
                                              {
                                                setState(() {
                                                  if (rooms > 1) {
                                                    rooms--;
                                                  }
                                                });
                                              },
                                              child: Text(
                                                '－',
                                                style: TextStyle(
                                                  fontSize: 30,
                                                  color: Color(0xff4B6587),
                                                  fontFamily: 'Scheherazade_New',
                                                ) ,
                                              ),
                                              style: ButtonStyle(
                                                overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 15,),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 95,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'عدد الغرف',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              String selectedValue2 = 'حسب التايب 1';
                              List<String> dropdownOptions2 = ['حسب التايب 1', 'حسب التايب 2', 'حسب التايب 3', 'حسب التايب 4'];
                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 300,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أختر المدينة ',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Center(
                                            child: DropdownButton<String>(
                                              value: selectedValue2,
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedValue2 = newValue ?? '';
                                                });
                                              },

                                              items: dropdownOptions2.map<DropdownMenuItem<String>>((String value) {
                                                return DropdownMenuItem<String>(

                                                  value: value,
                                                  child: Text(
                                                    value,
                                                    textAlign: ui.TextAlign.center,

                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 15,),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 75,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'المدينة',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              String selectedValue1 = 'حسب التايب 1';
                              List<String> dropdownOptions1 = ['حسب التايب 1', 'حسب التايب 2', 'حسب التايب 3', 'حسب التايب 4'];
                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 300,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أختر المحافظة ',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Center(
                                            child: DropdownButton<String>(
                                              value: selectedValue1,
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedValue1 = newValue ?? '';
                                                });
                                              },

                                              items: dropdownOptions1.map<DropdownMenuItem<String>>((String value) {
                                                return DropdownMenuItem<String>(

                                                  value: value,
                                                  child: Text(
                                                    value,
                                                    textAlign: ui.TextAlign.center,

                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 15,),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 90,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'المحافظَة',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              String selectedValue = 'حسب التايب 1';
                              List<String> dropdownOptions = ['حسب التايب 1', 'حسب التايب 2', 'حسب التايب 3', 'حسب التايب 4'];
                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 300,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                      Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        start: 220,
                                      ),
                                          child: Text(
                                            'أختر الصنف ',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Center(
                                            child: DropdownButton<String>(
                                              value: selectedValue,
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedValue = newValue ?? '';
                                                });
                                              },

                                              items: dropdownOptions.map<DropdownMenuItem<String>>((String value) {
                                                return DropdownMenuItem<String>(

                                                  value: value,
                                                  child: Text(
                                                      value,
                                                    textAlign: ui.TextAlign.center,

                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 15,),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'الصنف',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              double sliderValueArea1 = 100.0;
                              double sliderValueArea2 = 500000.0;

                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 500,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أقل مساحة',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        Text(
                                          formatPrice(sliderValueArea1),
                                          style: TextStyle(
                                            fontSize: 25,
                                            fontFamily: 'Scheherazade_New',
                                          ),
                                        ),
                                        Slider(
                                          value: sliderValueArea1,
                                          onChanged: (newValue) {
                                            setState(() {
                                              sliderValueArea1 = newValue;
                                            });
                                          },
                                          min: 50.0,
                                          max: 1000.0,
                                          divisions: 100,
                                          activeColor: Color(0xee4B6587),
                                          inactiveColor: Color(0xffC8C6C6),
                                        ),
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أعلى مساحة',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 200,),
                                        Text(
                                          formatPrice(sliderValueArea2),
                                          style: TextStyle(
                                            fontSize: 25,
                                            fontFamily: 'Scheherazade_New',
                                          ),
                                        ),
                                        Slider(
                                          value: sliderValueArea2,
                                          onChanged: (newValue) {
                                            setState(() {
                                              sliderValueArea2 = newValue;
                                            });
                                          },
                                          min: 1000.0,
                                          // عشره مليار :)
                                          max: 999999.0,
                                          divisions: 100,
                                          activeColor: Color(0xee4B6587),
                                          inactiveColor: Color(0xffC8C6C6),
                                        ),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 90,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'المسَاحة',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              double sliderValue1 = 1200000.0;
                              double sliderValue2 = 9500000000.0;

                              return StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Container(
                                    height: 500,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أقل سعر',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 210,),
                                        Text(
                                          formatPrice(sliderValue1),
                                          style: TextStyle(
                                            fontSize: 25,
                                            fontFamily: 'Scheherazade_New',
                                          ),
                                        ),
                                        Slider(
                                          value: sliderValue1,
                                          onChanged: (newValue) {
                                            setState(() {
                                              sliderValue1 = newValue;
                                            });
                                          },
                                          min: 100000,
                                          //
                                          max: 10000000.0,
                                          divisions: 100000,
                                          activeColor: Color(0xee4B6587),
                                          inactiveColor: Color(0xffC8C6C6),
                                        ),
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(
                                            start: 220,
                                          ),
                                          child: Text(
                                            'أعلى سعر',
                                            style: TextStyle(
                                              fontSize: 25,
                                              color: Color(0xff4B6587),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                        Divider(thickness: 0.5,color: Colors.grey,indent: 210,),
                                        Text(
                                          formatPrice(sliderValue2),
                                          style: TextStyle(
                                            fontSize: 25,
                                            fontFamily: 'Scheherazade_New',
                                          ),
                                        ),
                                        Slider(
                                          value: sliderValue2,
                                          onChanged: (newValue) {
                                            setState(() {
                                              sliderValue2 = newValue;
                                            });
                                          },
                                          min: 10000000.0,
                                          // عشره مليار :)
                                          max: 100000000000.0,
                                          divisions: 100000,
                                          activeColor: Color(0xee4B6587),
                                          inactiveColor: Color(0xffC8C6C6),
                                        ),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            primary: Color(0xff4B6587), // Background color of the button
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(50), // Border radius of the button
                                            ),
                                          ),
                                          onPressed: () {
                                            // إغلاق BottomSheet هنا
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                              'إرسال',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Scheherazade_New',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 40,
                          width: 65,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEEEE),
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffC8C6C6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'السّعر',
                              textDirection: ui.TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade800,
                                fontFamily: 'Scheherazade_New',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Divider(color: Color(0xffC8C6C6),thickness: 1,),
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

