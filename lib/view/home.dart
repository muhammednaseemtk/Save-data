import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage extends StatefulWidget {
  const LocalStorage({super.key});

  @override
  State<LocalStorage> createState() => _LocalStorageState();
}

class _LocalStorageState extends State<LocalStorage> {
  String name = "";
  final controller = TextEditingController();
  
  //Save Data
  void saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("user", controller.text);
    setState(() {
      
    });
  } 

  //Load Data
  void loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString("user") ?? "No user";
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        centerTitle: true,
        title: Text('Local Storage'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Enter your name'
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: saveData, child: Text('Save data')),
            SizedBox(height: 20,),
            Text('Save name: $name')
          ],
        ),
      ),
    );
  }
}