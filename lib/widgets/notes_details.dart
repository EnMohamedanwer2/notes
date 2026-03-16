import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:notes_app/core/note_models.dart';


class NotesDetails extends StatelessWidget {
  final Note note;
  final bool isSelected;
  const NotesDetails({super.key, required this.note, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 109,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            spreadRadius: 5,
            offset: const Offset(0, 2),
            color: Colors.deepPurpleAccent.withOpacity(0.2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            if (isSelected)
              const Padding(
                padding: EdgeInsetsGeometry.only(left: 4),
                child: Icon(Icons.check_circle, color: Colors.green),
              )
            else
              const SizedBox(width: 8),
            Container(
              width: 6,
              decoration: BoxDecoration(
                color: Color(note.color),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column( 
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        note.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        note.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'آخر تحديث: ${DateFormat('yyyy-MM-dd HH:mm').format(note.dateTime)}',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
