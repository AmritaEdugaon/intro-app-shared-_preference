import 'package:flutter/material.dart';
import 'package:intro_app_sharedpref/screen/splash_screen.dart';
import 'package:provider/provider.dart';

import 'authentication/authprovider.dart';
import 'authentication/themeprovider.dart';

void main(){
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => Authprovider(),),
  ChangeNotifierProvider(create: (context) =>Themeprovider(),)
  ],child:MyApp()));
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<Themeprovider>(context,listen: false);
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      theme:ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: provider.isDark?ThemeMode.dark:ThemeMode.light,
    );
  }
}
