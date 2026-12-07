import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/providers/note_provider.dart';

class AddPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var title = "";
    var description = "";
    return Column(
      mainAxisAlignment: .center,
      children: [
        Text(
          "Add Note",
          style: TextStyle(color: Colors.indigo, fontWeight: .bold),
        ),
        TextField(
          onChanged: (value) => title = value,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            label: Text("title"),
          ),
        ),

        TextField(
          onChanged: (value) => description = value,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            label: Text("Description"),
          ),
        ),

        ElevatedButton(
          onPressed: () {
            context.read<NoteProvider>().addNote(
              title: "title",
              description: "description",
            );
          },
          child: Text("Add"),
        ),
      ],
    );
  }
}
