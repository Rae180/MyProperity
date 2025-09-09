import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:myproperty/modules/navigation_home_page/home.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';

class Questions extends StatelessWidget {

  var firstQuestion =TextEditingController();
  var secondQuestion =TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final userData = Provider.of<Users>(context) ;
    return  Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/backgroud7.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          actions:
          [
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  top: 15
              ),
              child: IconButton(
                onPressed: ()
                {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xff4B6587),
                ),),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Form(
            key: formKey ,
            child: Column(
              children:
              [
                Padding(
                  padding: const EdgeInsets.only(right: 28),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children:
                    [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                            top: 20,end: 5
                        ),

                        child: GestureDetector(
                          onTap: () {
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.infoReverse,
                              animType: AnimType.scale,
                              btnOkColor: Color(0xff4B6587),
                              title: 'ما فائدة أسئلة الأمان؟',
                              desc: 'تم وضعها لتتمكن من استرداد حسابك في حال نسيت كلمة المرور',
                              titleTextStyle: TextStyle(
                                  fontFamily: 'Scheherazade_New',
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold
                              ),
                              descTextStyle: TextStyle(
                                  fontFamily: 'Scheherazade_New'
                              ),
                              btnOkText: 'حسنًا',
                              btnOkOnPress: () {},
                            )..show();
                          },
                          child: Icon(
                            Icons.info,
                            color: Color(0xff4B6587),
                          ),
                        ),
                      ),
                      Text(
                        'أسئلة الأمان',
                        style: TextStyle(
                          fontSize: 40,
                          fontFamily: 'Scheherazade_New',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [
                          Text(
                            'ما هو لونك المفضلة؟',
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: 'Scheherazade_New',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8,),
                          Container(
                            width: 35,
                            height: 35,
                            child: Center(
                              child: Text(
                                '💭',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18
                                ),
                              ),
                            ),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xff4B6587)),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        height: 75,
                        width:240 ,
                        child: TextFormField(
                          key: formKey,
                          textAlign: TextAlign.end,
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5,
                                color: Color(0xff4B6587),
                              ),
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                            helperText: '',
                            hintText: 'الإجابة الأولى ',
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5,
                                color: Color(0xff4B6587),
                              ),
                              borderRadius: BorderRadius.circular(50.0),

                            ),
                          ),
                          validator: (value)
                          {
                            if (value!.isEmpty ) {
                              return 'الرجاء ملأ هذه الخانة';
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 25,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children:
                        [

                          Text(
                            'ما هو اسم حيوانك الأليف المفضل؟',
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: 'Scheherazade_New',
                            ),
                          ),
                          SizedBox(width: 8,),
                          Container(
                            width: 35,
                            height: 35,
                            child: Center(
                              child: Text(
                                '💭',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18
                                ),
                              ),
                            ),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xff4B6587)),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        height: 75,
                        width:240 ,
                        child: TextFormField(
                          key: formKey,
                          textAlign: TextAlign.end,
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5,
                                color: Color(0xff4B6587),
                              ),
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                            helperText: '',
                            hintText: 'الإجابة الثانية ',
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5,
                                color: Color(0xff4B6587),
                              ),
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                          ),
                          validator: (value)
                          {
                            if (value!.isEmpty ) {
                              return 'الرجاء ملأ هذه الخانة';
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 25,),
                    ],
                  ),
                ),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(
                      color: Color(0xff4B6587),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(50),bottom: Radius.circular(90))
                  ),
                  child: MaterialButton(onPressed: ()
                  {
                    if(formKey.currentState!.validate())
                    {
                      Navigator.pushNamed(context, '/Home_page');
                    }
                  },
                    child: Text(
                      'دخول',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Scheherazade_New',
                          fontSize: 25
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),);
  }
}
