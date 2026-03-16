import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:notes_app/feauters/notes_controller.dart';
import 'package:notes_app/feauters/notes_write.dart';
import 'package:notes_app/widgets/notes_details.dart';

class FavoritesPage extends StatelessWidget {
    final NotesController notesCtrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملاحظات المفضلة'),
      ),
      body: Obx(() {
        final favoriteNotes = notesCtrl.favoriteNotes;

        return favoriteNotes.isEmpty
            ? const Center(child: Text('لا توجد ملاحظات مفضلة'))
            : ListView.builder(
                itemCount: favoriteNotes.length,
                itemBuilder: (context, index) {
                  final note = favoriteNotes[index];
                  return InkWell(
                    onTap: () {
                      Get.to(NotesWrite(note: note));
                    },
                    child: NotesDetails(note: note, isSelected: false));
                },
              );
      }),
    );
  }
}
