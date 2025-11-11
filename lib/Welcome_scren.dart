import 'package:ecommerce_fruit/Authentication.dart';
import 'package:ecommerce_fruit/Home_screen_one.dart';
import 'package:ecommerce_fruit/test.dart';
import 'package:flutter/material.dart';

class Welcome_scren extends StatelessWidget {
  const Welcome_scren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(

        children: [
          Stack(
            children: [
              Container(height: 550, color: Color(0xffFFA451)),
              Positioned(
                top: 360,
                left: 65,
                child: SizedBox(
                  height: 260,
                  width: 301,
                  child: Image.asset('assets/images/Welcome_Screen-1.png'),
                ),
              ),
              Positioned(
                top: 210,
                left: 65,
                child: SizedBox(
                  height: 260,
                  width: 301,
                  child: Image.asset('assets/images/Welcome_Screen.png'),
                ),
              ),
              Positioned(
                right: 60,
                top: 200,
                child: Image.asset('assets/images/fruit00.png'),
              ),
            ],
          ),
          SizedBox(height: 56),

          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Get The Freshest Fruit Salad Combo',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                Text(
                  'We deliver the best and freshest fruit salad in \n town. Order for a combo today!!!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 58),
                SizedBox(
                  height: 56,
                  width: 390,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Authentication()));
                    },
                    child: Text(
                      'Let’s Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFFA451),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
