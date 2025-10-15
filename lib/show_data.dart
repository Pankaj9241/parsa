import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_crud5/provider_screen.dart';
import 'package:sqflite_crud5/update_screen.dart';

class ShowData extends StatefulWidget {
  const ShowData({super.key});

  @override
  State<ShowData> createState() => _ShowDataState();
}

class _ShowDataState extends State<ShowData> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderScreen>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("ShowScreen", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.greenAccent,
      ),
      body: Consumer<ProviderScreen>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: value.userList.length,
            itemBuilder: (context, index) {
              var indexbase = value.userList[index];
              return Card(
                child: Container(
                  height: 130,color: Colors.greenAccent,
                  child: ListTile(
                    title: Text("Name:- ${indexbase["name"]}"),
                    subtitle: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Email:- ${indexbase["email"]}"),
                        Text("Password:- ${indexbase["password"]}"),
                        Text("Address:- ${indexbase["address"]}"),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            provider.updateData(indexbase["id"], context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    UpdateScreen(id: indexbase["id"]),
                              ),
                            );
                          },
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            provider.deleteData(indexbase["id"], context);
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
