import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/models/note_model.dart';
import 'package:trial_a/providers/note_provider.dart';

class CustomHomePage extends StatelessWidget {
  final NoteModel model;

  const CustomHomePage({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListTile(
        title: Text(model.title),
        subtitle: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(model.description),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(model.date),
            ),
          ],
        ),
        trailing: Container(
          width: 50,
          child: IconButton(
            onPressed: () {
              context.read<NoteProvider>().deleteNote(id: model.id);
            },
            icon: Icon(Icons.delete_outline),
          ),
        ),
      ),
    );
  }
}
