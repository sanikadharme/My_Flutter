import 'package:counter_provider_application/add_data.dart';
import 'package:counter_provider_application/listmap_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Listpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Consumer<ListmapProvider>(
        builder: (ctx, provider, __) {
          var allData = Provider.of<ListmapProvider>(ctx).getData();
          return allData.isNotEmpty
              ? ListView.builder(
                  itemCount: allData.length,
                  itemBuilder: (_, index) {
                    return ListTile(
                      title: Text("${allData[index]['name']}"),
                      subtitle: Text("${allData[index]['mobno']}"),
                    );
                  },
                )
              : Center(child: Text("No Contacts yet!!"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder:(context)=> AddDataPage(),));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
