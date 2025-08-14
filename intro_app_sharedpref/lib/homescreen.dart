import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  // final VoidCallbackontoggle
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  var nameController = TextEditingController();
  var nameValue="No Value saved";
  //this static key who not any time you can use where local and do some change.
  // static const NameKey="KEYNAME";

  @override
  void initState() {
    super.initState();
    getvalue();
  }
  @override
  Widget build(BuildContext context) {

    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("SharedPref"),
      ),
      body: Center(
        child: Column(
          children: [
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(hintText: "your name"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () async {
              var name = nameController.text.toString();
              var prefs = await SharedPreferences.getInstance();
              prefs.setString("name", name);
              print("data saved");
            }, child: Text("done")),
            SizedBox(height: 20,),
            Text(nameValue),
          ],
        ),
      ),
    ));
  }

  void getvalue()async {
    var prefs = await SharedPreferences.getInstance();
    var getname = prefs.getString("name");
    // print(getname);
    // you can use for check null value
    nameValue = getname ?? "No Value saved";
    // nameValuegetname =  ?? "No Value saved";
    setState(() {});
  }
}
