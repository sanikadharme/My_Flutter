import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DemoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DemoPage extends StatefulWidget {
  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage>
    with SingleTickerProviderStateMixin {
  int bottomIndex = 0;
  bool check = false;
  bool sw = false;
  double slide = 20;
  String gender = "Male";
  String drop = "Apple";
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("All Widgets Demo"),
          actions: [
            IconButton(icon: Icon(Icons.search), onPressed: () {}),
            PopupMenuButton(
              itemBuilder: (c) => [
                PopupMenuItem(child: Text("Edit")),
                PopupMenuItem(child: Text("Delete")),
              ],
            ),
          ],
          bottom: TabBar(
            controller: tabController,
            tabs: [
              Tab(text: "Tab 1"),
              Tab(text: "Tab 2"),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {},
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: bottomIndex,
          onTap: (i) => setState(() => bottomIndex = i),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),

        body: TabBarView(
          controller: tabController,
          children: [
            buildWidgets(),
            Center(child: Text("Second Tab Page")),
          ],
        ),
      ),
    );
  }

  Widget buildWidgets() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [

          ListTile(
            leading: Icon(Icons.person),
            title: Text("Sanika"),
            subtitle: Text("Flutter Developer"),
            trailing: Icon(Icons.arrow_forward),
          ),

          ElevatedButton(onPressed: () {}, child: Text("RaisedButton")),

          TextButton(onPressed: () {}, child: Text("FlatButton")),

          IconButton(icon: Icon(Icons.delete), onPressed: () {}),

          DropdownButton(
            value: drop,
            items: [
              DropdownMenuItem(value: "Apple", child: Text("Apple")),
              DropdownMenuItem(value: "Banana", child: Text("Banana")),
            ],
            onChanged: (v) => setState(() => drop = v!),
          ),

          ButtonBar(
            children: [
              TextButton(onPressed: () {}, child: Text("Cancel")),
              ElevatedButton(onPressed: () {}, child: Text("Save")),
            ],
          ),

          TextField(
            decoration: InputDecoration(labelText: "Enter Name"),
          ),

          CheckboxListTile(
            value: check,
            title: Text("Accept Terms"),
            onChanged: (v) => setState(() => check = v!),
          ),

          RadioListTile(
            value: "Male",
            groupValue: gender,
            title: Text("Male"),
            onChanged: (v) => setState(() => gender = v!),
          ),
          RadioListTile(
            value: "Female",
            groupValue: gender,
            title: Text("Female"),
            onChanged: (v) => setState(() => gender = v!),
          ),

          SwitchListTile(
            value: sw,
            title: Text("Enable"),
            onChanged: (v) => setState(() => sw = v),
          ),

          Slider(
            value: slide,
            min: 0,
            max: 100,
            onChanged: (v) => setState(() => slide = v),
          ),
          Text("Slider: ${slide.toInt()}"),

          ElevatedButton(
            onPressed: () async {
              await showDatePicker(
                context: context,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
                initialDate: DateTime.now(),
              );
            },
            child: Text("Pick Date"),
          ),

          ElevatedButton(
            onPressed: () async {
              await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
            },
            child: Text("Pick Time"),
          ),

          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => SimpleDialog(
                  title: Text("Choose"),
                  children: [
                    SimpleDialogOption(child: Text("Camera")),
                    SimpleDialogOption(child: Text("Gallery")),
                  ],
                ),
              );
            },
            child: Text("SimpleDialog"),
          ),

          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Delete"),
                  content: Text("Are you sure?"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: Text("No")),
                    ElevatedButton(onPressed: () {}, child: Text("Yes")),
                  ],
                ),
              );
            },
            child: Text("AlertDialog"),
          ),
        ],
      ),
    );
  }
}
