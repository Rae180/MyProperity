import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Contact extends StatefulWidget {

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {

  var whatsapp =TextEditingController() ;
  var telegram =TextEditingController() ;
  var facebook =TextEditingController() ;
  var formKey = GlobalKey<FormState>();

  File? image;
  var imagePicker = ImagePicker();

  Future<void> uploadImage() async {
    XFile? pickedImage = await imagePicker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
      });
    } else {
      // Handle case where no image was picked
    }

  }

  @override
  Widget build(BuildContext context) {
    return Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
        image: DecorationImage(
        image: AssetImage("assets/images/backgroud8.jpg"),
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
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                   children:
                   [
                     Text(
                         'أهلا وسهلا بنشر أول عقار ',
                       style: TextStyle(
                         color: Color(0xff4B6587),
                         fontSize: 25,
                         fontWeight: FontWeight.bold,
                         fontFamily: 'Scheherazade_New',
                       ),
                     ),
                     Text(
                       'قم بملأ معلومات التواصل  ',
                       style: TextStyle(
                           fontSize: 20,
                           fontFamily: 'Scheherazade_New',
                       ),
                     ),
                     SizedBox(height: 18,),
                     Text(
                       '   * إجباري ',
                       textDirection: TextDirection.rtl,
                       style: TextStyle(
                           fontSize: 19,
                           fontFamily: 'Scheherazade_New',
                       ),
                     ),
                     SizedBox(height: 10,),
                     Center(
                       child: Stack(
                         alignment: AlignmentDirectional.center,
                         children:
                         [
                           CircleAvatar(
                             radius: 60,
                             backgroundColor: Color(0xff4B6587),
                           ),
                           if (image ==null )
                             CircleAvatar(
                               radius: 55,
                               backgroundImage:AssetImage('assets/images/person.jpg'),
                             )else
                             CircleAvatar(
                               radius: 55,
                               backgroundImage:FileImage(image!),
                             ),

                           Padding(
                             padding: const EdgeInsetsDirectional.only(
                                 start: 80, top: 60
                             ),
                             child: IconButton(
                               onPressed: () {
                                 uploadImage();
                               },
                               icon: Icon(
                                 Icons.camera,
                                 size: 35,
                                 color: Color(0xffC8C6C6),
                               ),
                             ),
                           )
                         ],
                       ),
                     ),
                     SizedBox(height: 10,),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children:
                       [
                         Container(
                           width: 35,
                           height: 35,
                           child: Icon(Icons.contact_mail_outlined, size: 20,),
                           decoration: BoxDecoration(
                               shape: BoxShape.circle,
                               color: Color(0xFFC8C6C6)),
                         ),
                         SizedBox(width: 8,),
                         Text(
                           'Phone number',
                           style: TextStyle(
                             fontSize: 25,
                             fontFamily: 'Scheherazade_New',

                           ),
                         ),
                       ],

                     ),
                     SizedBox(height: 15,),
                     Center(
                       child: SizedBox(
                         height: 60,
                         width: 310 ,
                         child: TextFormField(
                           decoration: InputDecoration(
                             focusedBorder: UnderlineInputBorder(
                               borderSide: BorderSide(
                                 width: 1.5,
                                 color: Color(0xff4B6587),
                               ),),
                             hintText:'09* **** ***',
                             prefixIcon: Icon(
                               Icons.chat_bubble_outline_rounded,
                             ),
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
                             border: UnderlineInputBorder(

                               borderSide: BorderSide(
                                 color: Colors.grey,
                               ),
                             ),

                           ),
                           validator: (value) {
                             if (value!.isEmpty && value.length != 10 ) {
                               return ' الرجاء التأكد من ملأ هذه الخانة بشكل صحيح';
                             }
                           },
                         ),
                       ),
                     ),
                     SizedBox(height: 25 ,),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children:
                       [
                         Container(
                           width: 35,
                           height: 35,
                           child: Icon(Icons.contact_mail_outlined, size: 20,),
                           decoration: BoxDecoration(
                               shape: BoxShape.circle,
                               color: Color(0xFFC8C6C6)),
                         ),
                         SizedBox(width: 8,),
                         Text(
                           'whatsapp',
                           style: TextStyle(
                               fontSize: 25,
                             fontFamily: 'Scheherazade_New',

                           ),
                         ),
                       ],

                     ),
                     SizedBox(height: 15,),
                     Center(
                       child: SizedBox(
                         height: 60,
                         width: 310 ,
                         child: TextFormField(
                           controller: whatsapp ,
                           decoration: InputDecoration(
                             focusedBorder: UnderlineInputBorder(
                             borderSide: BorderSide(
                             width: 1.5,
                             color: Color(0xff4B6587),
                           ),),
                             hintText: 'https://wa.me/<your number> ',
                             prefixIcon: Icon(
                               Icons.chat_bubble_outline_rounded,
                             ),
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
                             border: UnderlineInputBorder(

                               borderSide: BorderSide(
                                   color: Colors.grey,
                               ),
                              ),

                             ),
                           validator: (value) {
                             if (value!.isEmpty ) {
                               return ' الرجاء التأكد من ملأ هذه الخانة بشكل صحيح';
                             }
                           },
                           ),
                         ),
                     ),
                     SizedBox(height: 25,),
                     Text(
                       '   * إختياري   ',
                       textDirection: TextDirection.rtl,
                       style: TextStyle(
                           fontSize: 19,
                           fontFamily: 'Scheherazade_New',
                       ),
                     ),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children:
                       [

                         Container(
                           width: 35,
                           height: 35,
                           child: Icon(Icons.contact_mail_outlined, size: 20,),
                           decoration: BoxDecoration(
                               shape: BoxShape.circle,
                               color: Color(0xFFC8C6C6)),
                         ),
                         SizedBox(width: 8,),
                         Text(
                           'Telegram',
                           style: TextStyle(
                               fontSize: 25,
                             fontFamily: 'Scheherazade_New',

                           ),
                         ),
                       ],

                     ),
                     SizedBox(height: 15,),
                     Center(
                       child: SizedBox(
                         height: 60,
                         width: 310 ,
                         child: TextFormField(
                           controller: telegram,
                           decoration: InputDecoration(
                             focusedBorder: UnderlineInputBorder(
                               borderSide: BorderSide(
                                 width: 1.5,
                                 color: Color(0xff4B6587),
                               ),),
                             hintText: 'https://t.me/username ',
                             prefixIcon: Icon(
                               Icons.chat_bubble_outline_rounded,
                             ),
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

                             border: UnderlineInputBorder(

                               borderSide: BorderSide(
                                 color: Colors.grey,
                               ),
                             ),
                           ),
                           validator: (value) {
                             if (value!.isEmpty ) {
                               return null;
                             }
                           },
                         ),
                       ),
                     ),
                     SizedBox(height: 25,),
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
                             Navigator.pushNamed(context, '/Add_place');
                          }
                         },
                         child: Text(
                           'دخول ',
                           style: TextStyle(
                               color: Colors.white,
                               fontFamily: 'Scheherazade_New',

                               fontWeight: FontWeight.w500,
                               fontSize: 17
                           ),
                         ),
                       ),

                     ),/**/

                   ],
                 ),
              ),
            ),
          ),
    ));
  }
}
