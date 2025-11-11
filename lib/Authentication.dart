import 'package:ecommerce_fruit/Home_screen_one.dart';
import 'package:flutter/material.dart';

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  final _textController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late String userPost;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                  child: Image.asset('assets/images/Authentication-1.png'),
                ),
              ),
              Positioned(
                top: 210,
                left: 65,
                child: SizedBox(
                  height: 260,
                  width: 301,
                  child: Image.asset('assets/images/Authentication.png'),
                ),
              ),
              Positioned(
                right: 70,
                top: 200,
                child: Image.asset('assets/images/fruit00.png'),
              ),
            ],
          ),
          SizedBox(height: 56),
          Padding(
            padding: EdgeInsets.only(left: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What is your firstname?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 16),
                      SizedBox(
                        height: 56,
                        width: 390,
                        child: TextFormField(
                          controller: _textController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.grey,
                                width: 0,
                              ),
                            ),
                            hint: Text('Name'),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(style: BorderStyle.none),
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(style: BorderStyle.none),
                            ),
                            filled: true,
                            fillColor: Color(0xffF3F1F1),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 42),
                SizedBox(
                  height: 56,
                  width: 390,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        userPost = _textController.text;
                      });
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Home_Screen_One(userPost: userPost),
                        ),
                      );
                      // if (_formKey.currentState!.validate()) {
                      //
                      // }
                    },
                    child: Text(
                      'Start Ordering',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffFFA451),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
