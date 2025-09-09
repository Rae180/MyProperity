import 'package:flutter/material.dart';

import '../sign_up/signin_screen.dart';

class Change_password extends StatefulWidget {

  @override
  State<Change_password> createState() => _Change_passwordState();
}

class _Change_passwordState extends State<Change_password> {

  var isPassword = true ;
  var isConPassword = true ;
  var emailController = TextEditingController() ;
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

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
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 80,
              ),
              child: Padding(

                padding: const EdgeInsets.all(15.0),
                child: Container(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children:
                    [
                      Text(
                          'كلمة المرور الجديدة',
                        style: TextStyle(
                          fontSize: 35,
                          fontFamily: 'Scheherazade_New',
                          color: Color(0xff4B6587),
                        ),
                      ),
                      SizedBox(height: 55,),
                      TextFormField(
                        controller: emailController,
                        textAlign: TextAlign.right,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1.5,
                              color: Color(0xff4B6587),
                            ),
                            borderRadius: BorderRadius.circular(50.0,),
                          ),
                          hintText:"البريد الإلكتروني ",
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
                            return 'الرجاء التأكد من البريد الإلكتروني';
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
                          hintText:"كلمة المرور الجديدة",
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
                      TextFormField(
                      controller: confirmPasswordController,
                      obscureText: isConPassword,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1.5,
                            color: Color(0xff4B6587),
                          ),
                          borderRadius: BorderRadius.circular(50.0,),
                        ),
                        hintText:"تأكيد كلمة المرور",
                        suffixIcon: Icon(
                          Icons.lock,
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
                              isConPassword = !isConPassword ;
                            });
                          },
                          icon: isConPassword ? Icon(Icons.visibility_outlined) : Icon(Icons.visibility_off_outlined),),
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
                          return 'الرجاء التأكد من كلمة المرور';
                        }
                        if(value != passwordController.text)
                          return 'كلمة المرور غير متطابقة ';
                      },
                    ),
                      SizedBox(height: 15,),
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Color(0xff4B6587),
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
                            'تأكيد ',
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
      ),
    );
  }
}
