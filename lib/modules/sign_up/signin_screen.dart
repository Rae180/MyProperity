import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:myproperty/models/user.dart';
import 'dart:io';

import 'package:myproperty/modules/log_in/login_screen.dart';
import 'package:myproperty/modules/questions/questions_screen.dart';
import 'package:provider/provider.dart';

class Sign_in extends StatefulWidget {

  @override
  State<Sign_in> createState() => _Sign_inState();
}

class _Sign_inState extends State<Sign_in> {




  var isPassword = true;
  var namedController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var FirstAnswer = TextEditingController();
  var SecondAnswer = TextEditingController();

  var formKey = GlobalKey<FormState>();

  Map<String,String> authData = {
    'name ':'',
    'email' : '' ,
    'password' : '' ,
    'security_answer1' : '' ,
    'security_answer2' : '',
  };

  Future<void> _submit() async {
    if(formKey.currentState!.validate())
      {
        return;
      }
    formKey.currentState!.save();
    Future<void> singup (String name , String email , String password , String security_answer1 ,String security_answer2 ) async {
      String Myurl = 'http://192.168.43.149:8000/api/register' ;
      final response = await http.post(Uri.parse(Myurl),
        headers: {
          'Content-Type': 'application/json',
          'Content-Length' : '<calculated when request is sent>',
          'Host' : '<calculated when request is sent>',
          'User-Agent' : 'PostmanRuntime/7.32.3',
          'Accept':'*/*' ,
          'Accept-Encoding':'gzip, deflate, br',
          'Connection' : 'keep-alive'
        }
        ,
        body: json.encode({
          'name' : namedController ,
          'email' : emailController ,
          'password': passwordController ,
          'security_answer1': FirstAnswer ,
          'security_answer2': SecondAnswer ,
        }),

      );
      print(json.decode(response.body));
    }
  }

  @override
  Widget build(BuildContext context) {
    final userData = Provider.of<Users>(context) ;
    return  Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background3.jpg"),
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
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children:
              [
                SizedBox(height: 80,),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 3, right: 15
                  ),
                  child: Text(
                    'إنشاء حساب',
                    style: TextStyle(
                      fontFamily: 'Scheherazade_New',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4B6587),
                    ),
                  ),
                ),
                SizedBox(height: 40,),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 15
                  ),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: namedController,
                        textAlign: TextAlign.end,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(100.0,),
                          ),
                          hintText: 'الإسم الكامل',
                          suffixIcon: Icon(
                            Icons.person_outline,
                          ),
                          suffixIconColor:
                          MaterialStateColor.resolveWith((Set<MaterialState> states) {
                            if (states.contains(MaterialState.focused)) {
                              return Color(0xff4B6587);
                            }
                            if (states.contains(MaterialState.error)) {
                              return Colors.red;
                            }
                            return Colors.grey;
                          }),

                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'الرجاء التأكد من الاسم';
                          }
                          return null;
                        },
                        onSaved: (value){
                          authData['name'] = value!;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textAlign: TextAlign.end,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5,
                                color: Color(0xff4B6587),
                              ),
                            borderRadius: BorderRadius.circular(50.0,),
                          ),
                          hintText: 'البريد الإلكتروني ',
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
                            return Colors.grey;
                          }),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(50.0,),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty || !value.contains('@')) {
                            return 'الرجاء التأكد من البريد الإلكتروني';
                          }
                          return null;
                        },
                        onSaved: (value){
                          authData['email'] = value!;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: passwordController,
                        obscureText: isPassword ,
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(50.0,),
                          ),
                          hintText:"كلمة المرور",
                          suffixIcon: Icon(
                            Icons.lock_outline,
                            color: Colors.grey[1000],
                          ),
                          suffixIconColor:
                          MaterialStateColor.resolveWith((Set<MaterialState> states) {
                            if (states.contains(MaterialState.focused)) {
                              return Color(0xff4B6587);
                            }
                            if (states.contains(MaterialState.error)) {
                              return Colors.red;
                            }
                            return Colors.grey;
                          }),
                          prefixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isPassword = !isPassword ;
                              });
                              },
                            icon: isPassword ? Icon(Icons.visibility_outlined) : Icon(Icons.visibility_off_outlined),),
                          prefixIconColor:
                          MaterialStateColor.resolveWith((Set<MaterialState> states) {
                            if (states.contains(MaterialState.focused)) {
                              return Color(0xff4B6587);
                            }
                            if (states.contains(MaterialState.error)) {
                              return Colors.red;
                            }
                            return Colors.grey;
                          }),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(50.0),

                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty ) {
                            return 'password still empty';
                          }
                          return null;
                        },
                        onSaved: (value){
                          authData['password'] = value!;
                        },
                      ),
                      SizedBox(height: 15,),
                      Column(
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
                              controller: FirstAnswer,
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
                              onSaved: (value){
                                authData['security_answer2'] = value! ;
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
                              controller: SecondAnswer,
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
                              onSaved: (value){
                                authData['security_answer2'] = value!;
                              },
                            ),
                          ),
                          SizedBox(height: 25,),
                        ],
                      ),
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
                         onPressed: _submit,
                          child: Text(
                            'دخول',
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
              ],
            ),
          ),
        ),
      ),

    );
  }
}
