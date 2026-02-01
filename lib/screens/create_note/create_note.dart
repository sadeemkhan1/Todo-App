import 'package:flutter/material.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart' show BottomBar;
import 'package:todo_app/services/note_service.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class CreateNote extends StatefulWidget {
  final String? noteId;
  final String? initialTitle;
  final String? initialDescription;
  const CreateNote({
    super.key,
     this.noteId,
     this.initialTitle,
     this.initialDescription,
  });

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController = TextEditingController(text: widget.initialTitle);
    descriptionController = TextEditingController(text: widget.initialDescription);
  }
  bool saveButton = false;
  @override
  Widget build(BuildContext context) {
    NoteService note = NoteService();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BottomBar()),
            );
          },
          icon: Icon(Icons.arrow_back, color: Constraints.buttonColor),
        ),
        title: UiHelper.customText(
          text: 'Editor',
          color: Constraints.headingText,
          size: 18,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: InkWell(
              onTap: () async {
                if (titleController.text.isNotEmpty &&
                    descriptionController.text.isNotEmpty) {
                  await note.createUpdateNote(
                      titleController.text,
                      descriptionController.text,
                      widget.noteId, context);
                }
                setState(() {
                  saveButton = !saveButton;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Constraints.buttonColor),
                  borderRadius: BorderRadius.circular(5),
                  color: saveButton ? Colors.white : Constraints.buttonColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 6, left: 6),
                  child: Row(
                    children: [
                      Icon(
                        Icons.save_outlined,
                        color: saveButton
                            ? Constraints.buttonColor
                            : Colors.white,
                        size: 18,
                      ),
                      UiHelper.customText(
                        text: 'save',
                        color: saveButton
                            ? Constraints.buttonColor
                            : Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              color: Colors.white,
              child: Column(
                children: [
                  TextFormField(
                    controller: titleController,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 13),
                      hintText: 'Note title',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Divider(),
                  ),
                  TextFormField(
                    maxLines: 22,
                    controller: descriptionController,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      hintText: 'Note Description',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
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
