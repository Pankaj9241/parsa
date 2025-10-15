import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_crud5/provider_screen.dart';
import 'package:sqflite_crud5/show_data.dart';

class HomeScree extends StatefulWidget {
  const HomeScree({super.key});

  @override
  State<HomeScree> createState() => _HomeScreeState();
}

class _HomeScreeState extends State<HomeScree> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderScreen>(context);
    return Scaffold(
      appBar: AppBar(title: Text("HomeScreen",style: TextStyle(color: Colors.white),),backgroundColor: Colors.greenAccent,),
    body: Center(
      child: Card(shape:OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          height: 500,color: Colors.greenAccent,
          child: Column(
            children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(controller: provider.nameController,decoration: InputDecoration(labelText: "Enter name",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(controller: provider.emailController,decoration: InputDecoration(labelText: "Enter email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(controller: provider.passwordController,decoration: InputDecoration(labelText: "Enter password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(controller: provider.addressController,decoration: InputDecoration(labelText: "Enter address",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
            ),
              ElevatedButton(onPressed: () {
                provider.insertData(context);
                // Navigator.push(context, MaterialPageRoute(builder: (context) => ShowData()));
              }, child: Text("Add now")),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
