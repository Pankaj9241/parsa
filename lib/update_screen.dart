import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_crud5/provider_screen.dart';

class UpdateScreen extends StatefulWidget {
  final int id;
  const UpdateScreen({super.key, required this.id});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderScreen>(context);
    return Scaffold(
      appBar: AppBar(title: Text("UpdateScreen"),backgroundColor: Colors.greenAccent,),
      body: Column(
        children: [
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.nameController,decoration: InputDecoration(labelText: "Enter name",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.emailController,decoration: InputDecoration(labelText: "Enter email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.passwordController,decoration: InputDecoration(labelText: "Enter password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: provider.addressController,decoration: InputDecoration(labelText: "Enter address",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          ElevatedButton(onPressed: () {
            provider.updateData(widget.id , context);
            Navigator.pop(context);

          }, child: Text("update now")),
        ],
      ),
    );
  }
}
