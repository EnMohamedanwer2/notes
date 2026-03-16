import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:get/get.dart';
import 'package:notes_app/core/note_models.dart';
import 'package:notes_app/feauters/notes_controller.dart';

// ignore: duplicate_import
import '../core/note_models.dart';

class NotesWrite extends StatefulWidget {
  final Note? note;
  const NotesWrite({super.key, this.note});

  @override
  State<NotesWrite> createState() => _NotesWriteState();
}

class _NotesWriteState extends State<NotesWrite> {
  late quill.QuillController _controller;
  final NotesController notesCtrl = Get.find();
  final TextEditingController _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;

      if (widget.note!.delta != null) {
        _controller = quill.QuillController(
          document: quill.Document.fromJson(widget.note!.delta!),
          selection: const TextSelection.collapsed(offset: 0),
        );
      } else {
        _controller = quill.QuillController(
          document: quill.Document()..insert(0, widget.note!.description),
          selection: TextSelection.collapsed(
            offset: widget.note!.description.length,
          ),
        );
      }
    } else {
      // new note
      _controller = quill.QuillController.basic();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _titleController.dispose();
    super.dispose();
  }

  void _saveNote() {
    final title = _titleController.text.trim();
    final plainText = _controller.document.toPlainText().trim();
    final deltaJson = _controller.document.toDelta().toJson();

    final normalizedText = plainText.replaceAll('\n', '').trim();

    if (title.isEmpty && normalizedText.isEmpty) {
      Get.snackbar(
        "تنبيه",
        "النوت فاضية يا باشمهندس!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (widget.note == null) {
      final newNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title.isEmpty ? "بدون عنوان" : title,
        description: plainText,
        dateTime: DateTime.now(),
        color: notesCtrl.getColor(notesCtrl.notes.length).value,
        delta: deltaJson,
      );

      notesCtrl.addNote(newNote);
    } else {
      final updatedNote = Note(
        id: widget.note!.id,
        title: title.isEmpty ? "بدون عنوان" : title,
        description: plainText,
        dateTime: DateTime.now(),
        color: widget.note!.color,
        delta: deltaJson,
      );

      notesCtrl.updateNote(updatedNote);
    }

    Get.snackbar(
      "تم الحفظ",
      "تم حفظ الملاحظة بنجاح",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {
                  if (widget.note != null) {
                    notesCtrl.toggleFavorite(widget.note!);
                    setState(() {});
                  }
                },
                icon: Icon(
                  widget.note?.isFavorite == true
                      ? Icons.star
                      : Icons.star_border,
                  color: Colors.yellow.shade700,
                ),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF8A7DFF)],
                ),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: _saveNote,
                icon: const Icon(Icons.done, color: Colors.white, size: 20),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'Title',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 2, thickness: 2, color: Colors.grey),
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    height: 48,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: quill.QuillSimpleToolbar(
                        controller: _controller,
                        config: const quill.QuillSimpleToolbarConfig(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: quill.QuillEditor.basic(
                        controller: _controller,
                        config: const quill.QuillEditorConfig(
                          padding: EdgeInsets.all(8),
                          placeholder: 'Type your note....',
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
    );
  }
}
