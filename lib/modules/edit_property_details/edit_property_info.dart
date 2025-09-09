import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myproperty/models/places.dart';
import 'package:provider/provider.dart';

class Edit_property extends StatefulWidget {
  const Edit_property({Key? key}) : super(key: key);

  @override
  State<Edit_property> createState() => _Edit_propertyState();
}

class _Edit_propertyState extends State<Edit_property> {

  int index = 0 ;

  bool Furnished = false ;
  bool SwimmingPool = false ;
  bool Gym = false ;
  bool Playground = false ;
  bool Parking = false ;

  bool rent = false ;
  bool sell = false ;

  int rooms = 1 ;
  int bathrooms = 1 ;
  int floor = 1 ;
  int NumOfFloor = 0 ;

  int year = 0;


  String selectedProperty = 'لا شيء';
  List<String> propertyType = ['طابو أخضر', 'حكم محكمة', 'وكالة كاتب العدل', 'عقد بيع قطعي فقط وساعة كهرباء', ' شراء حصة من عقار على الشيوع'];

  String type = 'لا شيء' ;
  List<String> chooseType = ['سكني', 'تجاري', 'ترفيهي'];

  String Subtype = 'لا شيء' ;
  List<String> chooseSubType = ['','',''];

  String City = 'لا شيء' ;
  List<String> chooseCity = ['دمشق', 'حلب', 'ريف دمشق'];

  String Country = 'لا شيء' ;
  List<String> chooseCountry = ['','',''];

  List<String> _selectedDirection  = ['غربي'] ;

  void _showItemSelected () async {
    final List<String> direction =
    [
      'شمالي',
      'جنوبي',
      'غربي',
      'شرقي'
    ];

    final List<String>? res = await showDialog(
        context: context ,
        builder: (BuildContext context){
          return MultiSelect(directions: direction);
        }
    );

    if (res != null){
      setState(() {
        _selectedDirection = res ;
      });
    }

  }

  List<XFile> _selectedImages = [];

  void _pickImages() async {
    final List<XFile>? pickedImages = await ImagePicker().pickMultiImage();

    if (pickedImages != null) {
      setState(() {
        _selectedImages.addAll(pickedImages);
      });
    }
  }

  List<Widget> _buildImageWidgets() {
    return _selectedImages.map((XFile image) {
      return Consumer<places>(
        builder:(_,placeD, child) => Stack(
          children: [

            Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: FileImage(File('${placeD.items[index].imageUrl}')),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              top: 60,
              left: 66,
              child: IconButton(
                icon: Icon(Icons.delete,color: Colors.red,),
                onPressed: () {
                  setState(() {
                    _selectedImages.remove(image);
                  });
                },
              ),
            ),
          ],
        ),

      );
    }).toList();
  }


  @override
  Widget build(BuildContext context) {
    final placeData = Provider.of<places>(context) ;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,

        actions:
        [
          IconButton(
            onPressed: ()
            {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Color(0xff4B6587),
            ),),

        ],
      ),
      // backgroundColor: Color(0xffF5EFE7),

      body: Container(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children:
              [
                Text(
                  'عدّل تفاصيل عقارك',
                  style: TextStyle(
                    fontSize: 30,
                    color: Color(0xff4B6587),
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: _pickImages,
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Colors.transparent),elevation: MaterialStateProperty.all<double>(0.0)),
                      child: Container(
                        height: 28,
                        width: 60,
                        child: Icon(
                          Icons.camera_alt_outlined,
                          size: 18,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Color(0xff4B6587),
                        ),
                      ),
                    ),
                    Text(
                      '⭒ عدّل على الصور ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),

                    ),
                  ],
                ),
                // الشغل هون بالصور
                SizedBox(height: 5),
                if(!_selectedImages.isEmpty)
                  Container(
                    height: 100,
                    child: GridView.count(
                      crossAxisCount: 3,
                      children: _buildImageWidgets(),
                    ),
                  ),
                SizedBox(height: 5,),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 180,
                      height: 55,
                      child: Center(
                        child:  CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          child: Text(
                            '${placeData.items[index].imageUrl}',
                          ),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(
                                  initialItem: 10,
                                ),
                                children: chooseType.map((value) => Text(value)).toList(),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    type = chooseType[value]; // Assign the selected value
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 22,),
                    Text(
                      '⭒اختر نوع العقار ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 170,
                      height: 55,
                      child: Center(
                        child:  CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          child: Text(
                            '$Subtype',
                          ),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(
                                  initialItem: 10,
                                ),
                                children: chooseSubType.map((value) => Text(value)).toList(),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    Subtype = chooseSubType[value]; // Assign the selected value
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15,),
                    Text(
                      '⭒اختر صنف العقار ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 19,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5,),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                // المحافظة والمدينة
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 180,
                      height: 55,
                      child: Center(
                        child:  CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          child: Text(
                            '$City',
                          ),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(
                                  initialItem: 10,
                                ),
                                children: chooseCity.map((value) => Text(value)).toList(),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    City = chooseCity[value]; // Assign the selected value
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15,),
                    Text(
                      '⭒اختر المحافظة ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 170,
                      height: 55,
                      child: Center(
                        child:  CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          child: Text(
                            '$Country',
                          ),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(
                                  initialItem: 10,
                                ),
                                children: chooseCountry.map((value) => Text(value)).toList(),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    Country = chooseCountry[value]; // Assign the selected value
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 38,),
                    Text(
                      '⭒اختر المدينة ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15,),
                Text(
                  '⭒ وصف الموقع ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height:8,),
                TextFormField(
                  maxLines: null,
                  maxLength: 100,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  keyboardType: TextInputType.multiline,
                  validator: (value) {{}},
                  decoration: InputDecoration(
                    hintText: 'الشارع الفلاني بجانب معلم معين',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                SizedBox(height: 5,),
                Text(
                  '⭒ الغاية من نَشر العقار ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                  [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          rent  = !rent;
                          if (sell == true)
                          {
                            sell = !sell ;
                          }
                        });
                      },
                      child: Container(
                        height: 65,
                        width: 80,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color:rent ? Color(0xff9DB2BF) : Color(0xff4B6587),
                            width: 2.5,
                          ),
                          color: rent ? Color(0xff526D82) : Color(0xffC8C6C6),
                          borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        ),
                        child: Center(
                          child: Text(
                            "للآجار",
                            style: TextStyle(fontSize: 22, color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 35,),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          sell = !sell ;
                          if(rent == true)
                          {
                            rent  = !rent;
                          }
                        });
                      },
                      child: Container(
                        height: 65,
                        width: 80,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color:sell ? Color(0xff9DB2BF) : Color(0xff4B6587),
                            width: 2.5,
                          ),
                          color: sell ? Color(0xff526D82) : Color(0xffC8C6C6),
                          borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        ),
                        child: Center(
                          child: Text(
                            "للبيع",
                            style: TextStyle(fontSize: 22, color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if(rent == true)
                  SizedBox(height: 15,),
                if(rent == true)
                  Text(
                    '⭒ مدة الآجار ',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontFamily: 'Scheherazade_New',
                    ),
                  ),
                if(rent == true)
                  SizedBox(height: 5,),
                if(rent == true)
                  TextFormField(
                    maxLines: null,
                    maxLength: 25,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    keyboardType: TextInputType.multiline,
                    validator: (value) {{}},
                    decoration: InputDecoration(
                      hintText: 'سنوياً',
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1.5,
                          color: Color(0xff4B6587),
                        ),
                        borderRadius: BorderRadius.circular(50.0,),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1.5,
                          color: Color(0xff4B6587),
                        ),
                        borderRadius: BorderRadius.circular(50.0,),
                      ),
                    ),
                  ),
                SizedBox(height: 5,),
                Text(
                  '⭒ السعر ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height: 5,),
                TextFormField(
                  maxLines: null,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  keyboardType: TextInputType.multiline,
                  validator: (value) {{}},
                  decoration: InputDecoration(
                    hintText: '${placeData.items[index].price}',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                  ),
                ),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                Text(
                  '⭒ مواصفات عقارك ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  width: double.infinity,
                  child: Column(
                    children:
                    [
                      //المساحة
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          SizedBox(
                            width: 120,
                            height: 50,
                            child: TextFormField(
                              maxLength: 6,
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              keyboardType: TextInputType.number,
                              validator: (value) {{}},
                              decoration: InputDecoration(
                                hintText: '${placeData.items[index].area}',
                                hintStyle: TextStyle(fontSize: 15),
                                helperText: ' بالمتر مربع',
                                helperStyle: TextStyle(fontSize: 10),
                                border: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1.5,
                                    color: Color(0xff4B6587),
                                  ),
                                  borderRadius: BorderRadius.circular(50.0,),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1.5,
                                    color: Color(0xff4B6587),
                                  ),
                                  borderRadius: BorderRadius.circular(50.0,),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 25,),
                          Text(
                            '⋆ المساحة :',
                            textDirection:TextDirection.rtl ,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: 5,),
                      //الغرف
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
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
                                '${placeData.items[index].rooms}',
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
                          SizedBox(width: 45,),
                          Text(
                            '⋆ الغرف :',
                            textDirection:TextDirection.rtl ,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                        ],
                      ),
                      // الحمامات
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:
                            [
                              TextButton(
                                onPressed: ()
                                {
                                  setState(() {
                                    bathrooms++;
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
                                '${placeData.items[index].baths}',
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
                                    if (bathrooms > 1) {
                                      bathrooms--;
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
                          SizedBox(width: 41,),
                          Text(
                            '⋆ الحمام :',
                            textDirection:TextDirection.rtl ,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                        ],
                      ),
                      //رقم الطابق
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:
                            [
                              TextButton(
                                onPressed: ()
                                {
                                  setState(() {
                                    floor++;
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
                                '${floor}',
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
                                    if (floor > 0) {
                                      floor--;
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
                          SizedBox(width: 18,),
                          Text(
                            '⋆ رقم الطابق :',
                            textDirection:TextDirection.rtl ,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                        ],
                      ),
                      //عدد الطوابق
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:
                            [
                              TextButton(
                                onPressed: ()
                                {
                                  setState(() {
                                    NumOfFloor++;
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
                                '${placeData.items[index].numberFloor}',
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
                                    if (NumOfFloor > 1) {
                                      NumOfFloor--;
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
                          SizedBox(width: 5,),
                          Text(
                            '⋆ عدد الطوابق :',
                            textDirection:TextDirection.rtl ,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                        ],
                      ),



                    ],
                  ),
                ),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 200,
                      height: 50,
                      child: Center(
                        child: CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          //child: Text('${placeData.items[index].ageOfPro}'),
                          child: Text('${year}'),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(),
                                children: List<Widget>.generate(
                                  DateTime.now().year - 1900 + 1,
                                      (int index) => Text('${DateTime.now().year - index}'),
                                ),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    year = DateTime.now().year - value;
                                  });
                                },
                              ),
                            ),
                          ),

                        ),

                      ),
                    ),
                    SizedBox(width: 15,),
                    Text(
                      '⭒عمر العقار ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 23,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    SizedBox(
                      width: 200,
                      height: 50,
                      child: Center(
                        child:
                        CupertinoButton(
                          color: Color(0xff4B6587),
                          borderRadius: BorderRadius.circular(25),
                          child: Text(
                            '$selectedProperty',
                          ),
                          onPressed: () => showCupertinoModalPopup(
                            context: context,
                            builder: (_) => SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: CupertinoPicker(
                                backgroundColor: Colors.white,
                                itemExtent: 40,
                                scrollController: FixedExtentScrollController(
                                  initialItem: 10,
                                ),
                                children: propertyType.map((value) => Text(value)).toList(),
                                onSelectedItemChanged: (int value) {
                                  setState(() {
                                    selectedProperty = propertyType[value]; // Assign the selected value
                                  });
                                },
                              ),
                            ),
                          ),
                        ),

                      ),
                    ),
                    SizedBox(width: 32,),
                    Text(
                      '⭒ الملكيّة ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 23,
                        color: Colors.black,
                        fontFamily: 'Scheherazade_New',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15,),
                Column(
                  children:
                  [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children:
                      [
                        ElevatedButton(
                          style: ButtonStyle(
                              padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                                EdgeInsets.symmetric(vertical: 10.0, horizontal: 25), // Adjust the padding
                              ),
                              backgroundColor: MaterialStateProperty.all<Color>(Color(0xff4B6587)), // Set the background color
                              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0), // Set the border radius
                                ),
                              )),
                          onPressed: _showItemSelected,
                          child: Text('اختر واجهه العقار '),
                        ),
                        SizedBox(width: 15,),
                        Text(
                          '⭒ واجهات العقار ',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 23,
                            color: Colors.black,
                            fontFamily: 'Scheherazade_New',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8,),
                    Wrap(
                      children: _selectedDirection
                          .map((e) =>
                          Chip(label: Text(e)
                          )).toList(),
                    ),
                  ],
                ),

                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                Text(
                  '⭒ مميزات عقارك ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:
                  [
                    CheckboxListTile(
                      checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      value: Furnished,
                      onChanged: (bool? value) {
                        setState(() {
                          Furnished = value! ;
                        });
                      },
                      activeColor: Color(0xff4B6587),
                      title: Text(
                        '⋆ عقار مفروش :',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Scheherazade_New',
                        ),
                      ),
                      contentPadding: EdgeInsets.only(left: 110),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    CheckboxListTile(
                      checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      value: SwimmingPool,
                      onChanged: (bool? value) {
                        setState(() {
                          SwimmingPool = value! ;
                        });
                      },
                      activeColor: Color(0xff4B6587),
                      title: Text(
                        '⋆ مسبح :',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Scheherazade_New',
                        ),
                      ),
                      contentPadding: EdgeInsets.only(left: 110),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    CheckboxListTile(
                      checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      value: Parking,
                      onChanged: (bool? value) {
                        setState(() {
                          Gym = value! ;
                        });
                      },
                      activeColor: Color(0xff4B6587),
                      title: Text(
                        '⋆ موقف سيارة :',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Scheherazade_New',
                        ),
                      ),
                      contentPadding: EdgeInsets.only(left: 110),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    CheckboxListTile(
                      checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      value: Gym,
                      onChanged: (bool? value) {
                        setState(() {
                          Gym = value! ;
                        });
                      },
                      activeColor: Color(0xff4B6587),
                      title: Text(
                        '⋆ نادي رياضي :',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Scheherazade_New',
                        ),
                      ),
                      contentPadding: EdgeInsets.only(left: 110),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    CheckboxListTile(
                      checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      value: Playground,
                      onChanged: (bool? value) {
                        setState(() {
                          Playground = value! ;
                        });
                      },
                      activeColor: Color(0xff4B6587),
                      title: Text(
                        '⋆ منطقة لعب أطفال :',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Scheherazade_New',
                        ),
                      ),
                      contentPadding: EdgeInsets.only(left: 110),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ],
                ),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                Text(
                  '⭒ أذكر نبذه عن عقارك ',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontFamily: 'Scheherazade_New',
                  ),
                ),
                SizedBox(height:8,),
                TextFormField(
                  maxLines: null,
                  maxLength: 150,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  keyboardType: TextInputType.multiline,
                  validator: (value) {},
                  decoration: InputDecoration(
                    hintText: 'يمكن حساب المساحة بعدد مربعات وحدة المساحة الجزئية والكاملة. في النظام الدولي للوحدات الوحدة القياسية للمساحة هو المتر المربع (كما هو مكتوب m2)، وهو مساحة مربع طول ضلعه متر واحد. شكل ذو مساحة ثلاثة متر مربع لديه نفس المساحة لثلاثة من هذه المربعات ذات المتر الواحد طولا. وهناك العديد من الصيغ المعروفة للمساحات لأشكال بسيطة مثل المثلثات والمستطيلات والدوائر. باستخدام ',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5,
                        color: Color(0xff4B6587),
                      ),
                      borderRadius: BorderRadius.circular(50.0,),
                    ),
                  ),
                ),
                Divider(thickness: 2.5,color: Color(0xff4B6587), height: 50,indent: 10.5,endIndent: 10.5,),
                //SizedBox(height: 20,),
                Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffC8C6C6),
                    borderRadius: BorderRadius.vertical(
                        top: Radius.circular(50),
                        bottom: Radius.circular(90)
                    ),
                  ),
                  child: MaterialButton(
                    onPressed: ()
                    {
                      //placeData.updatePlace(id , newPlace)
                    },
                    child: Text(
                      'نشر العقار',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 17
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MultiSelect extends StatefulWidget {
  final List<String> directions ;
  const MultiSelect({Key? key, required this.directions}) : super(key: key);

  @override
  State<MultiSelect> createState() => _MultiSelectState();
}

class _MultiSelectState extends State<MultiSelect> {

  final List<String> _selectedDirections = ['غربي'] ;

  void _itemChange(String itemValue ,bool isSelected)
  {
    setState(() {
      if (isSelected){
        _selectedDirections.add(itemValue);
      }else {
        _selectedDirections.remove(itemValue);
      }
    });
  }

  void _cancel (){
    Navigator.pop(context);
  }

  void _submit(){
    Navigator.pop(context , _selectedDirections);
  }


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('select topic'),
      content: SingleChildScrollView(
        child: ListBody(
          children: widget.directions.map((item) => CheckboxListTile(
            activeColor: Color(0xff4B6587),
            checkboxShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5)),
            value: _selectedDirections.contains(item),
            title: Text(item),
            controlAffinity: ListTileControlAffinity.leading,
            onChanged: (isChecked) => _itemChange(item, isChecked!),
          )).toList(),
        ),
      ),
      actions:
      [
        TextButton(
          onPressed: _cancel,
          child: Text(
            'إالغاء',
            style: TextStyle(
              color: Color(0xff4B6587),
              fontFamily: 'Scheherazade_New',
            ),
          ),
        ),
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(Color(0xff4B6587)),elevation: MaterialStateProperty.all<double>(0.0)),
          onPressed: _submit,
          child:
          Text(
            'تم',
            style: TextStyle(
              fontFamily: 'Scheherazade_New',
            ),
          ),
        ),
      ],
    );
  }
}
