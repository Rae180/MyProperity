import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/drawer.dart';
import '../../models/user.dart';
import '../setting/setting_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class edit_person_info extends StatefulWidget {

  @override
  State<edit_person_info> createState() => _edit_person_infoState();
}

class _edit_person_infoState extends State<edit_person_info> {

  File? image;
  var imagePicker = ImagePicker();

  Future<void> updateImage() async {
    XFile? pickedImage = await imagePicker.pickImage(
        source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
      });
    } else {
      // Handle case where no image was picked
    }
  }

  int index = 1 ;
  @override
  Widget build(BuildContext context) {
    final usersData = Provider.of<Users>(context);
    return Scaffold(
      drawer: DrawerScence(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions:
        [
          Padding(
            padding: const EdgeInsets.only(
              right: 5 , top: 3,
            ),
            child: Text(
              'الملف الشخصي',
              style: TextStyle(
                  fontFamily: 'Scheherazade_New',
                  fontSize: 22
              ),
            ),
          ),
          IconButton(
            onPressed: ()
            {
              Navigator.pop(
                context,
                MaterialPageRoute(builder: (context) => Setting()),
              );
            },
            icon: Icon(
              Icons.arrow_forward_ios,
            ),)
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20) , bottomRight: Radius.circular(20)),
            gradient: LinearGradient(
              colors: [Color(0xffC8C6C6) , Color(0xff4B6587)],
            ),
          ),
        ),
        elevation: 0.0,
      ),
      body: Container(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: TextDirection.rtl,
            children:
            [
              if(usersData.users[index].isSeller)
              SizedBox(height: 40,),
              if(usersData.users[index].isSeller)
              const Text(
                '   ◍ الصورة الشخصية',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',

                ),
              ),
              if(usersData.users[index].isSeller)
              const SizedBox(
                width: 220,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              const SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
                Center(
                child: Stack(
                  children:
                  [
                    if (image ==null )
                    Container(
                     width: 130.0,
                     height: 130.0,
                      decoration: BoxDecoration(
                        border: Border.all(
                        color: Color(0xffC8C6C6),
                        width: 2
                        ),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(10.0),
                        image: const DecorationImage(
                        fit: BoxFit.cover,
                        // هنا أثناء الربط سنضع الصورة الموجودة في الداتا بيز , واذا لم يكون هنالك صورة سنضع الصورة الافتراضية لجميع المستخدمين التس باسم person
                        image:AssetImage("assets/images/background6.jpg"),
                       ),
                        ),)else
                             Container(
                               width: 130.0,
                               height: 130.0,
                               decoration: BoxDecoration(
                                 border: Border.all(
                                   color: Color(0xffC8C6C6),
                                      width: 2
                                   ),
                                   shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(10.0),
                                    image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image:FileImage(image!),
                                ),
                              ),
                          ),

                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 90, top: 95
                    ),
                   child:Container(
                      width: 40,
                     height: 35,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        bottomRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                  padding: const EdgeInsetsDirectional.only(
                      start: 88, top: 89
                  ),
                  child: IconButton(
                    onPressed: () {
                      updateImage();
                    },
                    icon: Icon(
                      Icons.camera_enhance,
                      size: 30,
                      color: Color(0xffC8C6C6),
                    ),
                  ),
                )
              ],
                ),
              ),
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              SizedBox(height: 20,),
              Text(
                '   ◑ الإسم الكامل ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              SizedBox(
                width: 180,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              SizedBox(height: 15,),
              TextFormField(
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: '${usersData.users[index].userName}',
                  suffixIcon: Icon(
                    Icons.edit,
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
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0,),
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              SizedBox(height: 20,),
              Text(
                '   ◑ البريد الإلكتروني ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              SizedBox(
                width: 210,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              SizedBox(height: 15,),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: '${usersData.users[index].email}',
                  suffixIcon: Icon(
                    Icons.edit,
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
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0,),
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              //WARNINING
              // المعلومات من هون لتحت ما بتطلع الا اذا كان المستخدم مالك عقار
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ رقم الهاتف ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)
              TextFormField(
                keyboardType: TextInputType.phone,
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: '${usersData.users[index].phoneNumber}',
                  suffixIcon: Icon(
                    Icons.edit,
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
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0,),
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ Whatsapp ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)
              TextFormField(
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: '${usersData.users[index].whatsapp}',
                  suffixIcon: Icon(
                    Icons.edit,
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
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0,),
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Divider(
                thickness: 0.5,
                color: Color(0xffC8C6C6),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 20,),
              if(usersData.users[index].isSeller)
              Text(
                '   ◑ Telegram ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Scheherazade_New',
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(
                width: 170,
                child: Divider(
                  thickness: 2,
                  color: Color(0xff4B6587),
                ),
              ),
              if(usersData.users[index].isSeller)
              SizedBox(height: 15,),
              if(usersData.users[index].isSeller)

              TextFormField(
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: '${usersData.users[index].telegram}',
                  suffixIcon: Icon(
                    Icons.edit,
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
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0,),
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5,
                      color: Color(0xff4B6587),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              SizedBox(height: 40,),
              Center(
                child: Container(
                  height: 50,
                  width: 310,
                  decoration: BoxDecoration(
                      color: Color(0xffC8C6C6),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(50),bottom: Radius.circular(90))
                  ),
                  child: MaterialButton(
                    onPressed: ()
                    {
                      // محل التحديث من البروفايدر
                     // usersData.updatePlace(usersData.findById(index), User newPlace);
                    },
                    child: Text(
                      'تحديث الملف الشخصي',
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
        ),
      ),

    );
  }
}
