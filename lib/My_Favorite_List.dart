import 'package:ecommerce_fruit/Provider/Favorite_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class My_Favorite_List extends StatefulWidget {
  const My_Favorite_List({super.key});

  @override
  State<My_Favorite_List> createState() => _My_Favorite_ListState();
}

class _My_Favorite_ListState extends State<My_Favorite_List> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xffFFA451),
        toolbarHeight: 100,
        title: Row(
          children: [
            Container(
              height: 32,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
              child: TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back_ios_new),
                label: Text(
                  'Go Back',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(width: 50),
            Text(
              'My Favorite',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body:Consumer<Favorite_Provider>(
        builder: (context,value,child) {
          //Provider
          final fav= context.watch<Favorite_Provider>().Favorite;
          return Column(
            children: [
              Expanded(child: ListView.builder(
                itemCount: fav.length,
                itemBuilder: (context, index) {
                  final realIndex=fav[index];
                return Card(
                  child: Container(
                    height: 80,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                       Image.asset(realIndex.Image),
                        Text(realIndex.Name),

                          IconButton(onPressed: (){

                            if(fav.contains(realIndex)){
                              context.read<Favorite_Provider>().removeList(realIndex);
                            }else{
                              context.read<Favorite_Provider>().addList(realIndex);
                            }
                          }, icon: Icon(
                            Icons.favorite,
                            size: 28,
                            color: Color(0xffFFA451),
                          )),

                      ],
                    ),
                  )
                );
              },))
            ],
          );
        }
      )
    );
  }
}
