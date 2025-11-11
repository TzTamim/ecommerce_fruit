import 'package:ecommerce_fruit/Provider/Busket_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MY_Basket_List extends StatefulWidget {
  const MY_Basket_List({super.key});
  @override
  State<MY_Basket_List> createState() => _MY_Basket_ListState();
}

class _MY_Basket_ListState extends State<MY_Basket_List> {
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
              'My Basket',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: Consumer<Busket_Provider>(
          builder: (context,value,child) {
            //Provider
            final Cut= context.watch<Busket_Provider>().Add;
            // final Cut =Busket_Provider().Add; // 🧺 সব item এখান থেকে নাও
            return Column(
              children: [
                Expanded(child: ListView.builder(
                  itemCount: Cut.length,
                  itemBuilder: (context, index) {
                    final realIndex=Cut[index];
                    return Card(
                        child: Container(
                          height: 80,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Image.asset(realIndex.Image),
                              Text(realIndex.Name),

                              IconButton(onPressed: (){

                                if(Cut.contains(realIndex)){
                                  context.read<Busket_Provider>().removeList(realIndex);
                                }else{
                                  context.read<Busket_Provider>().addList(realIndex);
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
