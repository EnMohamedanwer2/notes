import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:notes_app/core/note_models.dart';

class NotesController extends GetxController {
  final box = GetStorage();
  var isDarkMode = false.obs;
  var username = 'UserName'.obs;
  var userImage = Rx<String?>(null);
  var notes = <Note>[].obs;
  var selectionMode = false.obs;
  var selectedNotes = <String>[].obs;
  var favoriteNotes = <Note>[].obs; 

 final List<Color> notecolor = Colors.primaries;

  Color getColor(int index) => notecolor[index % notecolor.length];

  @override
  void onInit() {
    super.onInit();

    // تحميل الملاحظات من التخزين
    final storedNotes = box.read('notes');
    if (storedNotes is List) {
      notes.value = storedNotes
          .map((item) => Note.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      notes.clear();
    }
    
    _loadFavoriteNotes();

    final savedTheme = box.read('isDarkMode');
    if (savedTheme is bool) {
      isDarkMode.value = savedTheme;
      Get.changeThemeMode(savedTheme ? ThemeMode.dark : ThemeMode.light);
    }
  }

  // دالة لتحميل الملاحظات المفضلة من الـ notes الأساسية
  void _loadFavoriteNotes() {
    favoriteNotes.assignAll(
      notes.where((note) => note.isFavorite).toList(),
    );
  }

  void toggleSelection(String noteId) {
    if (selectedNotes.contains(noteId)) {
      selectedNotes.remove(noteId);
    } else {
      selectedNotes.add(noteId);
    }
    if (selectedNotes.isEmpty) {
      selectionMode.value = false;
    }
  }

  void enterSelectionMode(String noteId) {
    selectionMode.value = true;
    selectedNotes.add(noteId);
  }

  void clearSelection() {
    selectionMode.value = false;
    selectedNotes.clear();
  }

  // حفظ الملاحظات بعد التعديل
  void _saveNotes() {
    final list = notes.map((n) => n.toJson()).toList();
    box.write('notes', list);
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    box.write('isDarkMode', isDarkMode.value);
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  // إضافة ملاحظة جديدة
  void addNote(Note note) {
    notes.add(note);
    _saveNotes(); // حفظ الملاحظات بعد إضافتها
  }

  // حذف ملاحظة
  void removeNote(Note note) {
    notes.remove(note);
    favoriteNotes.remove(note); // نحذفها من المفضلة لو موجودة
    _saveNotes(); // حفظ الملاحظات بعد الحذف
  }

  // تحديث ملاحظة
  void updateNote(Note updated) {
    final index = notes.indexWhere((n) => n.id == updated.id);
    if (index != -1) {
      notes[index] = updated;
      _saveNotes(); // حفظ الملاحظات بعد التحديث
      _loadFavoriteNotes(); // تحديث قائمة المفضلة
    }
  }

  // حذف ملاحظة باستخدام الـ id
  void removeNoteById(String id) {
    final note = notes.firstWhereOrNull((n) => n.id == id);
    if (note != null) {
      favoriteNotes.remove(note); // نحذفها من المفضلة لو موجودة
    }
    notes.removeWhere((n) => n.id == id);
    _saveNotes(); // حفظ الملاحظات بعد الحذف
  }

  // تغيير حالة المفضلة
  void toggleFavorite(Note note) {
    
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      // نعمل نسخة جديدة من النوت بحالة المفضلة المعكوسة
      final updatedNote = Note(
        id: note.id,
        title: note.title,
        description: note.description,
        dateTime: note.dateTime,
        color: note.color,
        delta: note.delta,
        isFavorite: !note.isFavorite, 
      );

      
      notes[index] = updatedNote;
      
      // تحديث المفضله
      if (updatedNote.isFavorite) {
        favoriteNotes.add(updatedNote);
      } else {
        favoriteNotes.removeWhere((n) => n.id == updatedNote.id);
      }
      
     
      _saveNotes();
    }
  }
}