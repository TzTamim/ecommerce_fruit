import 'package:ecommerce_fruit/Welcome_scren.dart';
import 'package:flutter/material.dart';

class splash_screen extends StatelessWidget {
  const splash_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: InkWell(child: Image.asset('assets/images/Splash_Screen.png',),
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Welcome_scren(),));
        },
        )
      )
    );
  }
}

