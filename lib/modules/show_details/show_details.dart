import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:like_button/like_button.dart';
import 'package:myproperty/modules/favorite/favoriteScreen.dart';
import 'dart:ui' as ui;
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

//new Tab(icon: new Image.asset("assets/img/logo.png"), text: "Browse"),

class Show_Details extends StatefulWidget {

  final int maxLines = 6;
  final String text =  'الشارع الفلاني بجانب المكان الفلاني امامه الشيء الفلاني ولون المبنى الشيء الفلاني يوجد محل بجانبه ومشفى ومسجد وكل ما هو موجود بالحي ';
  final String description =  'مسلمة مساحة المستطيل والتي تنص على أن مساحة المستطيل تساوى طوله×عرضه وهذا شيء بديهى يمكن إدراكه بدون البرهنة عليه وذلك بملاحظة أنه عند فرض مستطيل عرضه الوحدة (لكى يكون عرضه غير مؤثر في المساحة بحيث يكون الطول وحده هو الذي يتحكم في قيمة المساحة) ';


  @override
  State<Show_Details> createState() => _Show_DetailsState();
}

class _Show_DetailsState extends State<Show_Details> {

  final List<String> images = [
    'assets/images/house.jpg',
    'assets/images/house.jpg',
    'assets/images/damas1.jpg',
    'assets/images/house.jpg',
    'assets/images/damas1.jpg',
    'assets/images/house.jpg',
  ];
  final PageController _pageController = PageController();

  double? _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // عالاغلب توصلنا id من الباك
  bool rent = false ;

  bool Playground = true ;
  bool SwimmingPool = true ;
  bool Parking = false ;
  bool Gym = true ;
  bool Furnished = true ;
  bool isExpanded = true ;
  bool isExpanded1 = true ;
  double price = 10000000000000000000000;
  double rating = 0.0 ;
  double rate = 4.2 ;
  bool telegram = false ;

  bool isFavorite = false;

  //مشان اذا كانت الصورة فاضيه من الباك نعرض صورة افتراضية من عنا مبدئيا عرفتها هيك
  int image = 0 ;
  int NumOfComments = 0 ;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                title: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: 280
                  ),
                  child: LikeButton(
                    bubblesColor: BubblesColor(
                      dotPrimaryColor: Colors.deepPurpleAccent,
                      dotSecondaryColor: Colors.yellow,
                    ),
                    //likeCount: 120,
                    countPostion: CountPostion.bottom,
                    size: 40,
                  ),
                ),
                // leading: IconButton(
                //     onPressed: ()
                //     {
                //       Navigator.pop(
                //         context,
                //         MaterialPageRoute(builder: (context) => favoriteScreen()),
                //       );
                //     },
                //
                //     icon: Icon(Icons.arrow_forward_ios_outlined)
                // ),
                automaticallyImplyLeading: false,
                backgroundColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                ),
                clipBehavior: Clip.hardEdge,
                expandedHeight: 250,
                flexibleSpace: FlexibleSpaceBar(
                  background: ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                    child:  Stack(
                      children: [
                        PageView.builder(
                          reverse: true,
                          controller: _pageController,
                          scrollDirection: Axis.horizontal,
                          itemCount: images.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              margin: EdgeInsets.all(0),
                              child: Image.asset(
                                images[index],
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        ),
                        Positioned(
                          bottom: 10,
                          left: 200,
                          right: 15,
                          child: SmoothPageIndicator(
                            textDirection: ui.TextDirection.rtl,
                              controller: _pageController,
                              count: images.length,
                            effect: SwapEffect(
                              activeDotColor: Color(0xff4B6587),
                              dotColor: Colors.white,
                              dotHeight: 15,
                              dotWidth: 15,
                              spacing: 15
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                floating: true,
                snap: true,
              ),
            ];
          },
          body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // here for the line of location+
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'المدينة',
                        style: TextStyle(
                          fontFamily: 'Scheherazade_New',
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 15),
                      Icon(
                        Icons.location_city,
                        size: 20,
                        color: Color(0xff4B6587),
                      ),
                      SizedBox(width: 30),
                      Text(
                        'المحافظة',
                        style: TextStyle(
                          fontFamily: 'Scheherazade_New',
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 15),
                      Icon(
                        Icons.location_on,
                        size: 20,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (56 <= widget.text.length)
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isExpanded = !isExpanded;
                              });
                            },
                            child: Text(
                              isExpanded ? 'أعرض المزيد' : 'أخفي',
                              style: TextStyle(
                                color: Color(0xff4B6587),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Scheherazade_New',

                              ),
                            ),
                          ),
                        Flexible(
                          child: Text(
                            widget.text,
                            textDirection: ui.TextDirection.rtl,
                            maxLines: isExpanded ? null : widget.maxLines,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 15,),
                        Icon(
                          Icons.streetview,
                          size: 20,
                          color: Color(0xff4B6587),
                        ),
                      ],
                    ),

                  SizedBox(height: 15,),
                  Divider(
                    thickness: 1,
                  ),
                  //the price and rent or buy
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Flexible(
                        child: Text(
                          formatPrice(price),
                          textDirection: ui.TextDirection.ltr,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: TextStyle(
                            fontSize: 30,
                            fontFamily: 'Scheherazade_New',

                          ),
                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                        Icons.monetization_on,
                        size: 25,
                        color: Color(0xff4B6587),

                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (rent == true )
                      Text(
                        'عدة أشهر',
                        style: TextStyle(
                          fontFamily: 'Scheherazade_New',
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 15),
                      if (rent == true )
                      Icon(
                        Icons.av_timer_outlined,
                        size: 20,
                        color: Color(0xff4B6587),
                      ),
                      if (rent == true )
                      SizedBox(width: 20),
                      Text(
                        rent ? 'آجار' : 'بيع',
                        style: TextStyle(
                          fontFamily: 'Scheherazade_New',
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 15),
                      Icon(
                        Icons.monetization_on_outlined,
                        size: 20,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Divider(
                    height: 50,
                    thickness: 1,
                  ),
                  //مواصفات العقار المهمه
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Text(
                          'مواصفات العقار',
                        style: TextStyle(
                          fontSize: 33,
                          fontFamily: 'Scheherazade_New',

                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                          Icons.hdr_strong_rounded,
                        size: 30,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Column(
                    children:
                    [
                      //الغرف
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            '4',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 25,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'الغرف : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          SizedBox(width: 15),
                          Icon(
                            Icons.family_restroom,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //الحمامات
                      Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '2',
                          style: TextStyle(
                            fontFamily: 'Scheherazade_New',
                            fontSize: 25,
                          ),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'الحمامات : ',
                          textDirection: ui.TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 22,
                            fontFamily: 'Scheherazade_New',
                          ),


                        ),
                        SizedBox(width: 10,),
                        Icon(
                          Icons.bathtub,
                          size: 25,
                          color: Color(0xff4B6587),
                        ),
                      ],
                    ),
                      //رقم الطابق
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '0',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 25,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'رقم الطابق : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10,),
                          Icon(
                            Icons.location_city,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //عدد الطوابق
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            '5',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 25,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'عدد الطوابق : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),

                          Icon(
                            Icons.family_restroom,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //عمر العقار
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            '2010',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 25,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'عمر العقار : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.date_range,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      // الملكية
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            'طابو أخضر ',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            'الملكيّة : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.real_estate_agent,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //واجهه العقار
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            'شمالي شرقي ',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            'واجهة العقار : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.home,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //المساحة
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            ' م²',
                            style: TextStyle(
                              fontSize: 18,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          SizedBox(width: 5,),
                          Text(
                            '15897',
                            style: TextStyle(
                              fontSize: 25,
                              fontFamily: 'Scheherazade_New',

                            ),

                          ),
                          SizedBox(width: 5,),
                          Text(
                            'المساحة : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                                fontSize: 22,
                                fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 5,),
                          Icon(
                            Icons.square_foot_outlined,
                            color: Color(0xff4B6587),
                            size: 30,
                          ),
                        ],
                      ),

                    ],
                  ),
                  Divider( height: 50,  thickness: 1,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Text(
                        'مميزات العقار',
                        style: TextStyle(
                          fontSize: 33,
                          fontFamily: 'Scheherazade_New',

                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                        Icons.hdr_strong_rounded,
                        size: 30,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Column(
                    children:
                    [
                      // مفروش
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            Furnished ? 'مفروش' : 'غير مفروش',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'مفروش : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          SizedBox(width: 15),
                          Icon(
                            Icons.table_chart_outlined,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      // مسبح
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            SwimmingPool ? 'يوجد' : 'لا يوجد',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'مسبح : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10,),
                          Icon(
                            Icons.pool,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      // نادي رياضي
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            Gym ? 'يوجد' : 'لا يوجد',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'نادي رياضي : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10,),
                          Icon(
                            Icons.sports_mma_outlined,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      // موقف سيارات
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            Parking ? 'يوجد' : 'لا يوجد',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'موقف سيارات : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),

                          Icon(
                            Icons.directions_car_outlined,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      //منطقة لعب اطفال
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            Playground ? 'يوجد' : 'لا يوجد',
                            style: TextStyle(
                              fontFamily: 'Scheherazade_New',
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'منطقة لعب أطفال : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 21,
                              fontFamily: 'Scheherazade_New',
                            ),


                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.toys_outlined,
                            size: 25,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // نبذه عن العقار
                  Divider( height: 50,  thickness: 1,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Text(
                        'نبذة عن العقار',
                        style: TextStyle(
                          fontSize: 30,
                          fontFamily: 'Scheherazade_New',

                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                        Icons.hdr_strong_rounded,
                        size: 30,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (56 <= widget.text.length)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isExpanded1 = !isExpanded1;
                            });
                          },
                          child: Text(
                            isExpanded1 ? 'أعرض المزيد' : 'أخفي',
                            style: TextStyle(
                              color: Color(0xff4B6587),
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                        ),
                      Flexible(
                        child: Text(
                          widget.description,
                          textDirection: ui.TextDirection.rtl,
                          maxLines: isExpanded1 ? 2 : widget.maxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                        Icons.note,
                        size: 20,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  Divider( height: 50,  thickness: 1,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Text(
                        'مالك العقار',
                        style: TextStyle(
                          fontSize: 30,
                          fontFamily: 'Scheherazade_New',

                        ),
                      ),
                      SizedBox(width: 15,),
                      Icon(
                        Icons.hdr_strong_rounded,
                        size: 30,
                        color: Color(0xff4B6587),
                      ),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children:
                        [
                          Text(
                            'اسم مالك العقار الكامل',
                            style: TextStyle(
                              fontSize: 25,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          Row(
                            children:
                            [
                              if (telegram == true )
                              GestureDetector(
                                onTap: ()
                                {
                                  _launchURL('https://t.me/itsnoor5');
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xff4B6587),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image:AssetImage("assets/images/telegram.png"),
                                    ),
                                  ),
                                ),
                              ),
                              if (telegram == true )
                              SizedBox(width: 15,),
                              GestureDetector(
                                onTap: ()
                                {
                                  _launchWhatsApp('http://wa.me/963941478833');
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff4B6587),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image:AssetImage("assets/images/whatsapp.png"),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15,),
                              GestureDetector(
                                onTap: ()
                                {
                                  _launchURLPhone('0985221985');
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff4B6587),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image:AssetImage("assets/images/phone.png"),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15,),
                              GestureDetector(
                                onTap: ()
                                {
                                  _launchEmail('itsnoor1@hotmail.com');
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff4B6587),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image:AssetImage("assets/images/email.png"),
                                    ),
                                  ),
                                ),
                              ),


                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      // اذا كانت الصورة فارغه من الباك
                      if (image == 0)
                        Container(
                          width: 90.0,
                          height: 90.0,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Color(0xffC8C6C6),
                                width: 2
                            ),
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(10.0),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image:AssetImage("assets/images/person.jpg"),
                            ),
                          ),
                        )else
                          //اذا موجود صورة
                        Container(
                          width: 90.0,
                          height: 90.0,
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

                    ],
                  ),
                  Divider( height: 50,  thickness: 1,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children:
                    [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children:
                        [
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                                top: 15
                            ),
                            child: Text(
                              'من 5',
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: 'Scheherazade_New',
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            '${rate}',
                            style: TextStyle(
                              fontSize: 35,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          SizedBox(width: 10,),
                          Text(
                            'تقييم العقار : ',
                            textDirection: ui.TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 25,
                              fontFamily: 'Scheherazade_New',

                            ),
                          ),
                          SizedBox(width: 5,),
                          Icon(
                            Icons.star_rate_outlined,
                            size: 30,
                            color: Color(0xff4B6587),
                          ),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          end: 15,
                        ),
                        child: Text(
                            '💭 التعليقات ',
                          textDirection: ui.TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 18
                          ),
                        ),
                      ),
                      SizedBox(height: 8,),
                      Container(
                        width: 350,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Color(0xffEFEFEF),
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                          border: Border.all(
                            width: 1,
                            color: Colors.grey.shade400,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: 15 , top: 5
                          ),
                          // child: Column(
                          //   crossAxisAlignment: CrossAxisAlignment.end,
                          //   children:
                          //   [
                          //     Text(
                          //       'اسم المستخدم',
                          //       style: TextStyle(
                          //         fontSize: 10,
                          //         fontFamily: 'Scheherazade_New',
                          //         color: Colors.black26,
                          //       ),
                          //     ),
                          //     SizedBox(height: 4,),
                          //     Text(
                          //       'هذا العقار جيد نسبيا لقد كانت الخدمة مريحة للغاية أنصح به ',
                          //       maxLines: 2,
                          //       overflow: TextOverflow.ellipsis,
                          //       style: TextStyle(
                          //         fontSize: 15,
                          //         fontFamily: 'Scheherazade_New',
                          //         color: Colors.black,
                          //       ),
                          //     ),
                          //
                          //   ],
                          // ),
                        ),
                      ),

                    ],
                  ),

                  Divider( height: 50,  thickness: 1,),
                  Container(
                    height: 380 ,
                    width: 350,
                    decoration: BoxDecoration(
                      color: Color(0xffEFEFEF),
                      borderRadius: BorderRadius.all(Radius.circular(40)),
                      boxShadow:
                      [
                        BoxShadow(
                            color: Colors.grey.shade500,
                            blurRadius: 5,
                            offset: Offset(2,0)
                        ),
                      ],

                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children:
                        [

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children:
                            [
                              Text(
                                'أعطنا رأيك' ,
                                style: TextStyle(
                                  fontSize: 25,
                                  fontFamily: 'Scheherazade_New',

                                ),
                              ),
                              SizedBox(height: 2,),
                              Center(
                                child: RatingBar.builder(
                                  textDirection: ui.TextDirection.rtl,
                                  glow: false,
                                  itemSize: 35,
                                  minRating: 0,
                                  itemPadding: EdgeInsets.symmetric(horizontal: 4.5) ,
                                  itemBuilder: (context,_) => Icon(Icons.star, color: Color(0xffF0E5CF),),
                                  onRatingUpdate: (rating)
                                  {
                                    setState(() {
                                      this.rating = rating ;
                                      print(rating);
                                    });
                                  },
                                ),
                              ),
                              SizedBox(height: 5,),
                              Text(
                                'تعليق',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontFamily: 'Scheherazade_New',

                                ),
                              ),
                              SizedBox(height: 10,),
                              TextFormField(
                                maxLines: null,
                                maxLength: 60,
                                textAlign: TextAlign.right,
                                textDirection:ui.TextDirection.rtl,
                                keyboardType: TextInputType.multiline,
                                validator: (value) {{}},
                                decoration: InputDecoration(
                                  hintText: 'شاركنا برأيك',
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
                              SizedBox(height: 15,),
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  end: 200 ,
                                ),
                                child: Container(
                                  height: 50,
                                  width: 100,
                                  decoration: BoxDecoration(
                                      color: Color(0xff4B6587),
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(50),bottom: Radius.circular(90))
                                  ),
                                  child: MaterialButton(
                                    onPressed: ()
                                    {},
                                    child: Text(
                                      'مشاركة',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 17
                                      ),
                                    ),
                                  ),

                                ),
                              ),

                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider( height: 50,  thickness: 0,),






                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String formatPrice(double price) {

  final formatter = NumberFormat('#,##0', 'ar_SY');
  return formatter.format(price);

}

void _launchURL(String url) async {

  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }

}

void _launchURLPhone (String phoneNumber) async {

  final url = 'tel:$phoneNumber';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

void _launchWhatsApp(String WhatsappLink ) async {

  String message = 'السلام عليكم, لقد أحببت العقار الخاص بك وأود التواصل معه بشأنه';
  String url = '$WhatsappLink?text=${Uri.parse(message)}';

  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

void _launchEmail(String recipientEmail) async {
  String subject = 'التواصل لأجل العقار صاحب الرقم101  ';
  String body = 'مرحبًا، لقد وجدت عقارك على LUX وأريد التواصل معه بشأنه .';

  String url = 'mailto:$recipientEmail?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}';

  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}



