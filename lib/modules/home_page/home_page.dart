import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../models/drawer.dart';



class DemoScreen extends StatefulWidget {
  static const String namedRoute = '/demo-screen';

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {

  TutorialCoachMark? tutorialCoachMark;
  List<TargetFocus> targets = [];
  GlobalKey searchKey = GlobalKey();
  GlobalKey entertainmentKey = GlobalKey();
  GlobalKey st = GlobalKey();
  GlobalKey darkMode = GlobalKey();
  GlobalKey Sections = GlobalKey();

  final bool isRent = false;
  final bool isBuy = false;
  final bool isGood = false;
  // متحولات من اجل الفلتلرة

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 1), () {
      _showTutorial();
    });

    super.initState();
  }

  void _showTutorial() {
    _initTarget();
    tutorialCoachMark = TutorialCoachMark(targets: targets,hideSkip: true,)..show(context: context);
  }

  void _initTarget() {
    targets = [
      TargetFocus(
        identify: "entertainment-key",
        keyTarget: entertainmentKey,
        contents: [
          TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return CoachMarkDesc(
                  text: 'تفقد القسم الترفيهي الخاص بتطبيقنا !',
                  onnext: () {
                    controller.next();
                  },
                  onskip: () {
                    controller.skip();
                  },
                );
              })
        ],
      ),
      TargetFocus(
        identify: "search-key",
        keyTarget: searchKey,
        contents: [
          TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return CoachMarkDesc(
                  text: 'اضغط هنا و ابحث عما تريد من العقارات ',
                  onnext: () {
                    controller.next();
                  },
                  onskip: () {
                    controller.skip();
                  },
                );
              }),
        ],
      ),
      TargetFocus(
        identify: "darkmodekey-key",
        keyTarget: darkMode,
        contents: [
          TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return CoachMarkDesc(
                  text: 'يمكنك تجريب الوضع الداكن لتطبيقنا من هنا ! ',
                  onnext: () {
                    controller.next();
                  },
                  onskip: () {
                    controller.skip();
                  },
                );
              }),
        ],
      ),
      TargetFocus(
        identify: "sectionkey-key",
        keyTarget: Sections,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return CoachMarkDesc(
                  text: ' اختر اي نوع من العقارات تريده',
                  onnext: () {
                    controller.next();
                  },
                  onskip: () {
                    controller.skip();
                  },
                );
              }),
        ],
      ),
      TargetFocus(
        identify: "st-key",
        keyTarget: st,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
              align: ContentAlign.top,
              builder: (context, controller) {
                return CoachMarkDesc(
                  next: 'Finish',
                  text:
                  ' اختر احدى المحافظات لترى جميع العقارات المتوفرة ضمنها',
                  onnext: () {
                    controller.next();
                  },
                  onskip: () {
                    controller.skip();
                  },
                );
              }),
        ],
      ),
    ];
  }
  
  @override
  Widget build(BuildContext context) {
    final Size devicSize = MediaQuery.of(context).size;
    final double appBarHeight = devicSize.height / 3;

    // متحولات من اجل حساب قياس طول الموبايل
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
                key: darkMode,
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
              icon: Icon(Icons.deck_sharp,color: Colors.white,),
              key: entertainmentKey,)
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
                      key: searchKey,
                      width: 270,
                      child: Row(
                        children: [
                          Text(
                            'أبحث عمّا تريد ...                                     ',
                            textDirection: TextDirection.rtl,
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
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25) , bottomRight: Radius.circular(25)),
                image: DecorationImage(
                  image: Theme.of(context).brightness == Brightness.dark ? AssetImage('assets/images/back4.jpg') : AssetImage('assets/images/back2.jpg'),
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
              key: Sections,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                shapesBuilder(
                  Icons.real_estate_agent_outlined,
                  'تجاري',
                  isBuy,
                ),
                SizedBox(width: 50,),
                shapesBuilder(
                  Icons.home_outlined,
                  'سكني',
                  isRent,
                ),

              ],
              //المربعات اللي اسفل ال appbar
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              'المحافظات   ',
              style: TextStyle(
                fontSize: 25,
                fontFamily: 'Scheherazade_New'
              ),
            ),
            SizedBox(
              height: 10,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Row(
                key: st,
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      Navigator.pushNamed(context, '/Show_property');
                    },
                    child: Container(
                      height: 130,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Colors.grey.shade400,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                        image: DecorationImage(
                          alignment: Alignment.centerLeft,
                          fit: BoxFit.fitHeight,
                          image: AssetImage(
                            'assets/images/aleppo.jpg',
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                            top: 84, end: 10
                        ),
                        child: Text(
                          "حلب",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize:25,
                            fontFamily: 'Scheherazade_New',
                            color: Color(0xffF7F6F2 ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      Navigator.pushNamed(context, '/Show_property');
                    },
                    child: Container(
                      height: 130,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Colors.grey.shade400,

                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                        image: DecorationImage(
                          alignment: Alignment.centerLeft,
                          fit: BoxFit.contain,
                          image: AssetImage(
                            'assets/images/rif_damas1.jpg',
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                            top: 84, end: 10
                        ),
                        child: Text(
                        "ريف دمشق",
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize:23,
                          fontFamily: 'Scheherazade_New',
                          color: Color(0xffF7F6F2),
                        ),
                       ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      Navigator.pushNamed(context, '/Show_property');
                    },
                    child: Container(
                      height: 130,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Colors.grey.shade400,

                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                        image: DecorationImage(
                          alignment: Alignment.centerLeft,
                          fit: BoxFit.contain,
                          image: AssetImage(
                            'assets/images/damas1.jpg',
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                          top: 80, end: 10
                        ),
                        child: Text(
                          "دمشق",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize:25,
                            fontFamily: 'Scheherazade_New',
                            color: Color(0xffF7F6F2 ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                ],
              ),
              //العقارات المشهورة
            ),
          ],
        ),
      ),
    );
  }
  Widget shapesBuilder(IconData iconeem, String title, bool flag) => InkWell(
    onTap: () {
      setState(() {
        flag = true;
      });
    },
    child: GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, '/Show_property_with_filter');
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
    ),
  );

}


class CoachMarkDesc extends StatefulWidget {
  const CoachMarkDesc({
    this.text = '',
    this.skip = 'Skip',
    this.next = 'Next',
    this.onskip,
    this.onnext,
  });

  final String text;
  final String skip;
  final String next;
  final void Function()? onskip;
  final void Function()? onnext;

  @override
  State<CoachMarkDesc> createState() => _CoachMarkDescState();
}

class _CoachMarkDescState extends State<CoachMarkDesc>
    with SingleTickerProviderStateMixin {
  late AnimationController animationcontroller;

  @override
  void initState() {
    animationcontroller = AnimationController(
      vsync: this,
      lowerBound: 0,
      upperBound: 20,
      duration: const Duration(
        milliseconds: 800,
      ),
    )..repeat(
      min: 0,
      max: 20,
      reverse: true,
    );
    super.initState();
  }

  @override
  void dispose() {
    animationcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationcontroller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            animationcontroller.value,
          ),
          child: child,
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.text,
            ),
            const SizedBox(
              height: 17,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: widget.onskip,
                  child: Text(widget.skip),
                ),
                const SizedBox(
                  width: 17,
                ),
                ElevatedButton(
                  onPressed: widget.onnext,
                  child: Text(widget.next),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}