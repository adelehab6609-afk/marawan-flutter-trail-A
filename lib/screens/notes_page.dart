import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/providers/note_provider.dart';
import 'package:trial_a/screens/add_page.dart';
import 'package:trial_a/widgets/custom_home_page.dart';

class NotesPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.indigo),
      body: Container(
        color: Colors.indigo,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: .start,
                children: [
                  Icon(Icons.playlist_add),
                  Text(
                    "Notes",
                    style: TextStyle(fontWeight: .bold, color: Colors.white),
                  ),
                  Icon(Icons.person),
                ],
              ),
            ),

            Expanded(
              child: Container(
                alignment: .center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Consumer<NoteProvider>(
                  builder: (context, value, child) {
                    final notes = value.note?.notes;

                    if (notes == null) {
                      value.getNotes();
                      return Center(child: CircularProgressIndicator());
                    }

                    return ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: ((context, index) {
                        return Expanded(
                          child: CustomHomePage(model: notes[index]),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: .centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => AddPage(),
          );
        },
      ),
    );
  }
}
