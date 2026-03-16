import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_app/feauters/notes_controller.dart';
import 'package:notes_app/feauters/notes_write.dart';
import 'package:notes_app/widgets/notes_details.dart';
import 'package:notes_app/widgets/side_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NotesController controller = Get.put(NotesController());

  // حساب عدد الملاحظات المضافة اليوم
  int get todayNotesCount {
    final today = DateTime.now();
    return controller.notes.where((note) {
      final noteDate = note.dateTime;
      return noteDate.year == today.year &&
          noteDate.month == today.month &&
          noteDate.day == today.day;
    }).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const SideBar(),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        const Text(
                          "Overview",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Statistics Cards
                        _buildStatisticsCards(),
                        
                        const SizedBox(height: 30),
                        const Text(
                          'Recent Notes',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Notes List
                        _buildNotesList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        onPressed: () => Get.to(() => const NotesWrite()),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildStatisticsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            label: "Notes",
            value: Obx(() => Text(
              '${controller.notes.length}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            )),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            label: "Today",
            value: Obx(() => Text(
              '$todayNotesCount',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            )),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({required String label, required Widget value}) {
    return Card(
      elevation: 2,
      child: Container(
        height: 80,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            value,
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesList() {
    return Obx(() {
      final notes = controller.notes;
      
      if (notes.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              children: [
                Icon(
                  Icons.note_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  "No notes found",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return InkWell(
            onTap: () {
              if (controller.selectionMode.value) {
                controller.toggleSelection(note.id);
              } else {
                Get.to(() => NotesWrite(note: note));
              }
            },
            onLongPress: () {
              controller.enterSelectionMode(note.id);
            },
            child: Obx(() {
              final isSelected = controller.selectedNotes.contains(note.id);
              return NotesDetails(
                note: note,
                isSelected: isSelected,
              );
            }),
          );
        },
      );
    });
  }
}