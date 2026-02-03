import 'package:flutter/material.dart';
import 'package:sqflite_db1/Data/Local/db_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // controllers
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  List<Map<String, dynamic>> allNotes = [];
  DbHelper? dbref;

  @override
  void initState() {
    super.initState();
    dbref = DbHelper.getInstance;
    getNotes();
  }

  void getNotes() async {
    allNotes = await dbref!.getAllNotes();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      // All notes viewed here
      body: allNotes.isNotEmpty
          ? ListView.builder(
              itemCount: allNotes.length,
              itemBuilder: (_, index) {
                return ListTile(
                  leading: Text('${index + 1}'),
                  title: Text(allNotes[index][DbHelper.COLUMN_NOTE_TITLE]),
                  subtitle: Text(allNotes[index][DbHelper.COLUMN_NOTE_DESC]),
                  trailing: SizedBox(
                    width: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                titleController.text =
                                    allNotes[index][DbHelper.COLUMN_NOTE_TITLE];
                                descController.text =
                                    allNotes[index][DbHelper.COLUMN_NOTE_DESC];
                                return getBottomsheetWidget(
                                  isupdate: true,
                                  sno:
                                      allNotes[index][DbHelper.COLUMN_NOTE_SNO],
                                );
                              },
                            );
                          },
                          child: Icon(Icons.edit),
                        ),
                        InkWell(
                          onTap: () async {
                            bool check = await dbref!.deletenote(
                              sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO],
                            );
                            if (check) {
                              getNotes();
                            }
                          },
                          child: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(child: Text("No notes yet")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Notes to be added from here
          showModalBottomSheet(
            context: context,
            builder: (context) {
              titleController.clear();
              descController.clear();
              return getBottomsheetWidget();
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget getBottomsheetWidget({bool isupdate = false, int sno = 0}) {
    return Container(
      padding: EdgeInsets.all(10),
      width: double.infinity,
      child: Column(
        children: [
          Text(
            isupdate ? "update Note" : "Add Note",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          TextField(
            controller: titleController,
            decoration: InputDecoration(
              hintText: "Enter title here",
              label: Text("Title *"),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: descController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Enter description here",
              label: Text("Description *"),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    var title = titleController.text;
                    var desc = descController.text;
                    if (title.isNotEmpty && desc.isNotEmpty) {
                      bool check = isupdate
                          ? await dbref!.updatenote(
                              mTitle: title,
                              mDesc: desc,
                              sno: sno,
                            )
                          : await dbref!.addNote(mTitle: title, mDesc: desc);
                      if (check) {
                        getNotes();
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "* please enter all required details !",
                          ),
                        ),
                      );
                    }
                    Navigator.pop(context);
                    titleController.clear();
                    descController.clear();
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(width: 4, color: Colors.black),
                    ),
                  ),
                  child: Text(isupdate ? "Update Note" : "Add Note"),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(width: 1, color: Colors.black),
                    ),
                  ),
                  child: Text("Cancel"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
