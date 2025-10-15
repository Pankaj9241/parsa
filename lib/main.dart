 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_crud5/home_scree.dart';
import 'package:sqflite_crud5/provider_screen.dart';

void main(){
  runApp(MultiProvider(providers: [ChangeNotifierProvider(create: (context) => ProviderScreen(),)],child: MyApp(),));
 }
 class MyApp extends StatelessWidget {
   const MyApp({super.key});

   @override
   Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       home: HomeScree(),
     );
   }
 }
