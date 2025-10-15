import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_crud5/db_helper.dart';
import 'package:sqflite_crud5/show_data.dart';

class ProviderScreen with ChangeNotifier {
  ProviderScreen() {
    viewData();
  }
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  List<dynamic> userList = [];
  int? id;
  insertData(BuildContext context) async {
    var data = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "address": addressController.text.trim(),
    };
    id = await DbHelper.insertData(data);
    if (id != 0) {
      await viewData();
      clearField();
    }
    notifyListeners();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ShowData()),
    );
  }

  clearField() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    addressController.clear();
  }

  viewData() async {
    var user = await DbHelper.viewData();
    if (user != null) {
      userList.clear();
      userList.addAll(user);
      notifyListeners();
    }
  }

  updateData(int id, BuildContext context) async {
    var data = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "address": addressController.text.trim(),
    };
    var update =await DbHelper.updateData(id, data);
    if (update != null) {
      await viewData();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Update data successfully")));
      notifyListeners();
    }
  }

  deleteData(int id, BuildContext context) async {
    var user =await DbHelper.deleteData(id,);
    if (user != null) {
      await viewData();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Delete data successfully")));
    }
  }
}
