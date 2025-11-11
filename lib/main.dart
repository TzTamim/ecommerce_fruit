import 'package:ecommerce_fruit/Provider/Busket_provider.dart';
import 'package:ecommerce_fruit/Provider/Favorite_Provider.dart';
import 'package:ecommerce_fruit/Welcome_scren.dart';
import 'package:ecommerce_fruit/Provider/providerData.dart';
import 'package:ecommerce_fruit/splash_screen.dart';
import 'package:ecommerce_fruit/test.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => providerData(),),
      ChangeNotifierProvider(create: (context) => Favorite_Provider(),),
      ChangeNotifierProvider(create: (context) => Busket_Provider(),),
    ],
    child: const MyApp(),
    )
  );
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  PageController _controller=PageController(
    initialPage: 0,
  );
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: PageView(
          children: [
            splash_screen(),
            Welcome_scren(),
            test()
          ],
        ),
      ),
    );
  }
}
