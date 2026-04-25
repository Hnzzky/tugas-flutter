import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const NoteCard({super.key, required this.note, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44, height: 44,
          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)),
          child: Center(child: Text('#${note.id}', style: TextStyle(color: Colors.blue.shade600, fontWeight: FontWeight.bold, fontSize: 13))),
        ),
        title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: Icon(Icons.edit_outlined, color: Colors.orange.shade600), onPressed: onEdit, tooltip: 'Edit'),
            IconButton(icon: Icon(Icons.delete_outline, color: Colors.red.shade600), onPressed: onDelete, tooltip: 'Hapus'),
          ],
        ),
      ),
    );
  }
}