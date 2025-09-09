import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Forget_password extends StatefulWidget {

  @override
  State<Forget_password> createState() => _Forget_passwordState();
}

class _Forget_passwordState extends State<Forget_password> {

  var firstAns = TextEditingController();
  var secondAns = TextEditingController();
  var emailController = TextEditingController();


  var formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Container(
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
    ),
      backgroundColor: Colors.transparent,
      body:SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Container(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children:
                [
                  Text(
                    'قُم بإدخال البريد الإلكتروني ',
                    style: TextStyle(
                        fontSize: 25,
                      fontFamily: 'Scheherazade_New',
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    textAlign: TextAlign.end,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.5,
                          color: Color(0xff4B6587),
                        ),
                      ),
                      hintText: 'البريد الإلكتروني',
                      suffixIcon: Icon(
                        Icons.email_outlined,
                      ),
                      suffixIconColor:
                      MaterialStateColor.resolveWith((Set<MaterialState> states) {
                        if (states.contains(MaterialState.focused)) {
                          return Color(0xff4B6587);
                        }
                        if (states.contains(MaterialState.error)) {
                          return Colors.red;
                        }
                        return Color(0xff4B6587);
                      }),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.5,
                          color: Color(0xff4B6587),
                        ),

                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty || !value.contains('@')) {
                        return 'الرجاء التأكد من البريد الإلكتروني';
                      }
                    },
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Divider(color: Colors.grey,height: 50,thickness: 0.5,endIndent: 25,indent:25),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    'أجب عن الأسئلة ',
                    style: TextStyle(
                      fontSize: 25,
                      fontFamily: 'Scheherazade_New',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: 5
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children:
                      [
                        Text(
                          'سؤال رقم واحد للمستخدم',
                          style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'Scheherazade_New',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 8,),
                        Container(
                          width: 25,
                          height: 25,
                          child: Center(
                            child: Text(
                              '💭',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12
                              ),
                            ),
                          ),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xff4B6587)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  TextFormField(
                    controller: firstAns,
                    textAlign: TextAlign.end,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.5,
                          color: Color(0xff4B6587),
                        ),
                      ),
                      hintText: 'الجواب الأول',
                      suffixIcon: Icon(
                        Icons.question_answer_outlined,
                      ),
                      suffixIconColor:
                      MaterialStateColor.resolveWith((Set<MaterialState> states) {
                        if (states.contains(MaterialState.focused)) {
                          return Color(0xff4B6587);
                        }
                        if (states.contains(MaterialState.error)) {
                          return Colors.red;
                        }
                        return Color(0xff4B6587);
                      }),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.5,
                          color: Color(0xff4B6587),
                        ),

                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty ) {
                        return 'الرجاء التأكد من الإجابة ';
                      }
                    },
                  ),
                  SizedBox(height: 25,),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                        end: 5
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children:
                      [
                        Text(
                          'سؤال رقم واحد للمستخدم',
                          style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'Scheherazade_New',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 8,),
                        Container(
                          width: 25,
                          height: 25,
                          child: Center(
                            child: Text(
                              '💭',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12
                              ),
                            ),
                          ),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xff4B6587)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25,),
                  TextFormField(
                    controller: secondAns,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.5,
                          color: Color(0xff4B6587),
                        ),
                      ),
                      hintText:"الجواب الثاني",
                      suffixIcon: Icon(
                        Icons.question_answer_outlined,
                      ),
                      suffixIconColor:
                      MaterialStateColor.resolveWith((Set<MaterialState> states) {
                        if (states.contains(MaterialState.focused)) {
                          return Color(0xff4B6587);
                        }
                        if (states.contains(MaterialState.error)) {
                          return Colors.red;
                        }
                        return Color(0xff4B6587);
                      }),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(
                         color: Color(0xff4B6587),
                        ),

                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty ) {
                        return 'الرجاء التأكد من الإجابة الثانية';
                      }
                    },
                  ),
                  SizedBox(height: 35,),
                  Container(
                    height: 50,
                    width: 340,
                    decoration: BoxDecoration(
                        color: Color(0xff4B6587),
                        borderRadius: BorderRadius.vertical(top: Radius.circular(50),bottom: Radius.circular(90))
                    ),
                    child: MaterialButton(
                      onPressed: ()
                      {
                        if(formKey.currentState!.validate())
                        {
                          Navigator.pushNamed(context, '/Update_password');
                        }
                      },
                      child: Text(
                        'التالي ',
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
       ),
      ),
    );
  }
}
