import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../authentication/authprovider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isLogOuted = false;
  @override
  void initState() {
    super.initState();
    Provider.of<Authprovider>(context,listen: false).getProfile();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text("Your Profile"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        leading: Icon(Icons.arrow_back),
        actions: [
          Icon(Icons.more_vert)
        ],
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            CircleAvatar(
              radius: 100,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person,size: 100,color: Colors.white,),
            ),
            Positioned(
                child: Row(
                  children: [
                    IconButton(onPressed: () {

                    },icon: Icon(Icons.camera_alt,color: Colors.blueAccent,size: 25,),),
                    IconButton(onPressed: () {

                    },icon: Icon(Icons.photo,color: Colors.blueAccent,size: 25,),),
                  ],
                )
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Consumer<Authprovider>(builder: (context, value, child) {
                    return  Container(
                      height: 20,
                      width: double.infinity,
                      decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                      child: Text(value.email),
                    );
                  },),
                 Consumer<Authprovider>(builder: (context, value, child) {
                   return  Container(
                     height: 20,
                     width: double.infinity,
                     decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                     child: Text("data"),
                   );
                 },),

                  ElevatedButton(
                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.redAccent)),
                      onPressed: () {

                  }, child: Text("Logout"))
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
