import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:notes_app/feauters/notes_controller.dart';

class SeletedMode extends StatelessWidget {
  SeletedMode({super.key});
  final NotesController controller = Get.put(NotesController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            spreadRadius: 2,
            offset: const Offset(0, 2),
            color: Colors.black.withOpacity(0.5),
          ),
        ],
      ),
      child: Obx(() {
        if (controller.selectionMode.value) {
          // وضع التحديد (Selection Mode)
          return Row(
            children: [
              IconButton(
                onPressed: controller.clearSelection,
                icon: const Icon(Icons.close),
                color: Colors.deepPurple,
              ),
              const SizedBox(width: 8),
              Text(
                '${controller.selectedNotes.length} notes selected',
                style: TextStyle(color:Theme.of(context).colorScheme.primary),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  for (final id in controller.selectedNotes) {
                    controller.removeNoteById(id);
                  }
                  controller.clearSelection();
                },
                icon: const Icon(Icons.delete_outline),
                color: Colors.red,
              ),
            ],
          );
        } else {
          // الوضع العادي (من غير التحديد)
          return Row(
            children: [
              Obx(() {
                return CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.blue,
                  backgroundImage: controller.userImage.value != null
                      ? FileImage(File(controller.userImage.value!))
                      : null,
                  child: controller.userImage.value == null
                      ? Text(
                          controller.username.value.isNotEmpty
                              ? controller.username.value.characters.first
                              : 'm',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        )
                      : null,
                );
              }),
              const SizedBox(width: 12),
              Obx(() {
                return Text(
                  controller.username.value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                );
              }),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.dark_mode_outlined),
                onPressed: () {
                  controller.toggleTheme();
                },
              ),
            ],
          );
        }
      }),
    );
  }
}
