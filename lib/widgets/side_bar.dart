import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_app/core/favourite_notes.dart';
import 'package:notes_app/feauters/notes_write.dart';
import 'package:notes_app/feauters/settings_page/setting_page.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors:[Color(0xFF6C63FF), Color(0xFF8A7DFF)],),
          ),
          child: Column(
            
            children: [
              SizedBox(height: 80,),
              IconButton(onPressed: (){},
               icon: Icon(Icons.home),color: Colors.white,),
               SizedBox(height: 20,),
              
               SizedBox(height: 20,),
              IconButton(onPressed: (){
                 Get.to(NotesWrite());
              },
               icon: Icon(Icons.add),color: Colors.white,),
               SizedBox(height: 20,),
              IconButton(onPressed: (){
                Get.to(FavoritesPage());
              },
               icon: Icon(Icons.favorite),color: Colors.white,),
               SizedBox(height: 20,),
              IconButton(onPressed: (){},
               icon: Icon(Icons.person),color: Colors.white,),
               const SizedBox(height: 410,),
               IconButton(onPressed: (){
                Get.to(SettingPage());
               },
               icon: Icon(Icons.settings),color: Colors.white,),
            ],
          ),
    );
  }
}
