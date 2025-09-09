import 'package:flutter/material.dart';
import 'package:myproperty/modules/forget_password/forgetpassword_screen.dart';
import '../sign_up/signin_screen.dart';
import 'package:http/http.dart' as http;

class Login extends StatefulWidget {

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  var isPassword = true ;
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background5.jpg"),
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
          body: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                  children:
                  [
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 80, top: 95),
                      child: Text(
                          "تسجيل الدخول",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cormorant',
                          color: Color(0xff4B6587)
                        ),
                      ),
                    ),
                   SizedBox(height: 70,),
                   Padding(
                     padding: const EdgeInsets.symmetric(
                       horizontal: 15
                     ),
                     child: Column(
                       children: [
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
                               borderRadius: BorderRadius.circular(50.0),

                             ),
                           ),
                           validator: (value) {
                             if (value!.isEmpty || !value.contains('@')) {
                               return 'الرجاء التأكد من البريد';
                             }
                           },
                         ),
                          SizedBox(height: 15,),
                          TextFormField(
                            controller: passwordController,
                            obscureText: isPassword,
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
                                return 'الرجاء التأكد من كلمة السر';
                              }
                            },
                            ),
                          SizedBox(height: 15,),
                          Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: Color(0xffC8C6C6),
                                borderRadius: BorderRadius.vertical(top: Radius.circular(50),bottom: Radius.circular(90))
                            ),
                            child: MaterialButton(
                              onPressed: ()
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
                                     fontSize: 17
                                   ),
                                     ),
                            ),

                          ),
                       ],
                     ),
                   ),
                    TextButton(
                        onPressed: ()
                        {
                          Navigator.pushNamed(context, '/forget_password');
                        },

                        child: Text(
                            "هل نسيت كلمة المرور ؟",
                          style: TextStyle(
                            color: Color(0xff4B6587),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ),

                    Padding(
                      padding: EdgeInsets.only(
                        top: 115, left: 40
                      ),
                      child: Row(
                        children:
                        [
                          TextButton(
                              onPressed: ()
                              {
                                Navigator.pushNamed(context, '/Sing_in') ;
                              },
                              child: Text(
                                'سجل الآن',
                                style: TextStyle(
                                  fontSize:16,
                                  color: Color(0xff4B6587)
                                ),
                              )),
                          Text(
                            'لا تمتلك حساب ؟ ',
                            style: TextStyle(
                              fontSize: 16,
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
