import 'package:counter_provider_application/listmap_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddDataPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text("Add Data"),
    ),
    body: Center(
      child: IconButton(onPressed: (){
        Provider.of<ListmapProvider>(
            context,
            listen: false,
          ).addData({"name": "Contact Name", "mobno": "9875684986"});
      }, icon: Icon(Icons.add)),
    ),
   );
  }
  
}