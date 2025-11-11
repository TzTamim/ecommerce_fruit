import 'dart:ui';

import 'package:ecommerce_fruit/Add_To_Basket.dart';
import 'package:ecommerce_fruit/My_Basket_List.dart';
import 'package:ecommerce_fruit/My_Favorite_List.dart';
import 'package:ecommerce_fruit/Provider/Favorite_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Product.dart';

class Home_Screen_One extends StatefulWidget {
  final String userPost;
  Home_Screen_One({super.key, required this.userPost});

  @override
  State<Home_Screen_One> createState() => _Home_Screen_OneState();
}

class _Home_Screen_OneState extends State<Home_Screen_One> {
  final List<Product> dataList = Product.productList;
  final List<Product> data = Product.product;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 75,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  GestureDetector(
                    child: Column(
                      children: [
                        SizedBox(height: 26),
                        Icon(Icons.favorite, color: Color(0xffFFA451)),
                        Text(
                          'fav',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => My_Favorite_List(),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 18),
                  GestureDetector(
                    child: Column(
                      children: [
                        SizedBox(height: 26),
                        Icon(Icons.shopping_basket, color: Color(0xffFFA451)),
                        Text(
                          'My Basket',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MY_Basket_List(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              Text(
                'Hello ${widget.userPost}, What fruit salad \n combo do you want today?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  SizedBox(
                    height: 56,
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey, width: 2),
                        ),
                        filled: true,
                        fillColor: Color(0xffF3F1F1),
                        hint: Text(
                          'Search for fruit salad combos',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff86869E),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(style: BorderStyle.none),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(style: BorderStyle.none),
                        ),
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  ),
                  SizedBox(width: 30),
                  Icon(Icons.tune, size: 40),
                ],
              ),
              SizedBox(height: 40),

              Text(
                'Recommended Combo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 25),

              /// List................................
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    // Change 2: বর্তমান product অবজেক্টটি নিন
                    final product = dataList[index];
                    return Consumer<Favorite_Provider>(
                      builder: (context, value, child) {
                        var favList = context
                            .watch<Favorite_Provider>()
                            .Favorite;
                        return Container(
                          width: 180,
                          margin: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 28,
                                left: 40,
                                child: Image.asset(product.Image),
                              ),
                              Positioned(
                                top: 16,
                                right: 10,
                                child: IconButton(
                                  onPressed: () {
                                    if (favList.contains(product)) {
                                      context
                                          .read<Favorite_Provider>()
                                          .removeList(product);
                                    } else {
                                      context.read<Favorite_Provider>().addList(
                                        product,
                                      );
                                    }
                                  },
                                  icon: favList.contains(product)
                                      ? Icon(
                                          Icons.favorite,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        )
                                      : Icon(
                                          Icons.favorite_border,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ),
                                ),
                              ),
                              Positioned(
                                top: 110,
                                left: 16,
                                child: Text(
                                  product.Name,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 16,
                                left: 18,
                                child: Text(
                                  product.Price.toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                right: 16,
                                child: InkWell(
                                  child: Container(
                                    height: 32,
                                    width: 32,
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFF2E7),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Color(0xffFFA451),
                                    ),
                                  ),
                                  onTap: () {
                                    Navigator.push(context,MaterialPageRoute(builder: (context) => Add_To_Basket(image: product.Image, fixedPrice: product.Price, Name: product.Name),));
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 50),

              ///Tab Bar...................................................
              Align(
                alignment: Alignment.bottomLeft,
                child: Transform.translate(
                  offset: Offset(-60, 0),
                  child: TabBar(
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.orangeAccent,
                      ),
                    ),

                    isScrollable: true,
                    padding: EdgeInsets.zero,

                    tabs: [
                      Tab(
                        child: Text(
                          'Hottest',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Tab(
                        child: Text(
                          'Popular',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Tab(
                        child: Text(
                          'New combo',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      Tab(
                        child: Text(
                          'Top',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),

              ///Tab BarView.............................................
              ///Hottest.......
              SizedBox(
                height: 180,
                child: TabBarView(
                  children: [
                    SizedBox(
                      height: 200,
                      child: GridView.builder(
                        itemCount: data.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 10,
                          crossAxisCount: 1,
                          crossAxisSpacing: 10,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final product = data[index];
                          return Consumer<Favorite_Provider>(
                            builder: (context, value, child) {
                              var favList = context
                                  .watch<Favorite_Provider>()
                                  .Favorite;
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color(0xffFFFAEB),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 28,
                                      left: 40,
                                      child: Image.asset(product.Image),
                                    ),
                                    Positioned(
                                      top: 16,
                                      right: 10,
                                      child: IconButton(
                                        onPressed: () {
                                          if (favList.contains(product)) {
                                            context
                                                .read<Favorite_Provider>()
                                                .removeList(product);
                                          } else {
                                            context
                                                .read<Favorite_Provider>()
                                                .addList(product);
                                          }
                                        },
                                        icon: favList.contains(product)
                                            ? Icon(
                                                Icons.favorite,
                                                size: 28,
                                                color: Color(0xffFFA451),
                                              )
                                            : Icon(
                                                Icons.favorite_border,
                                                size: 28,
                                                color: Color(0xffFFA451),
                                              ),
                                      ),
                                    ),

                                    Positioned(
                                      top: 118,
                                      left: 16,
                                      child: Text(
                                        product.Name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 16,
                                      left: 18,
                                      child: Text(
                                        product.Price.toString(),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      right: 16,
                                      child: InkWell(
                                        child: Container(
                                          height: 32,
                                          width: 32,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFFF2E7),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Color(0xffFFA451),
                                          ),
                                        ),
                                        onTap: () {
                                          Navigator.push(context,MaterialPageRoute(builder: (context) => Add_To_Basket(image: product.Image, fixedPrice: product.Price, Name: product.Name),));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    /// Popular
                    SizedBox(
                      height: 200,
                      child: GridView.builder(
                        itemCount: data.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 10,
                          crossAxisCount: 1,
                          crossAxisSpacing: 10,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final product = data[index];
                          return Consumer<Favorite_Provider>(
                            builder: (context,value,child) {
                              final Popular=context.watch<Favorite_Provider>().Favorite;
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color(0xffFEF0F0),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 28,
                                      left: 40,
                                      child: Image.asset(product.Image),
                                    ),
                                    Positioned(
                                      top: 16,
                                      right: 10,
                                      child: IconButton(
                                        onPressed: () {
                                          if(Popular.contains(product)){
                                            context.read<Favorite_Provider>().removeList(product);
                                          }else{
                                            context.read<Favorite_Provider>().addList(product);
                                          }
                                        },
                                        icon:Popular.contains(product)? Icon(
                                          Icons.favorite,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ):Icon(
                                          Icons.favorite_border,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      top: 118,
                                      left: 16,
                                      child: Text(
                                        product.Name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 16,
                                      left: 18,
                                      child: Text(
                                        product.Price.toString(),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      right: 16,
                                      child: InkWell(
                                        child: Container(
                                          height: 32,
                                          width: 32,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFFF2E7),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Color(0xffFFA451),
                                          ),
                                        ),
                                        onTap: () {
                                          Navigator.push(context,MaterialPageRoute(builder: (context) => Add_To_Basket(image: product.Image, fixedPrice: product.Price, Name: product.Name),));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                          );
                        },
                      ),
                    ),

                    /// New Combo.............
                    SizedBox(
                      height: 200,
                      child: GridView.builder(
                        itemCount: 2,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 10,
                          crossAxisCount: 1,
                          crossAxisSpacing: 10,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final product = data[index];
                          return Consumer(
                            builder: (context,value,child) {
                              final NewCombo= context.watch<Favorite_Provider>().Favorite;
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color(0xffF1EFF6),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 28,
                                      left: 40,
                                      child: Image.asset(product.Image),
                                    ),
                                    Positioned(
                                      top: 16,
                                      right: 10,
                                      child: IconButton(
                                        onPressed: () {
                                          if(NewCombo.contains(product)){
                                            context.read<Favorite_Provider>().removeList(product);
                                          }else{
                                            context.read<Favorite_Provider>().addList(product);
                                          }
                                        },
                                        icon:NewCombo.contains(product)? Icon(
                                          Icons.favorite,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ):Icon(
                                          Icons.favorite_border,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      top: 118,
                                      left: 16,
                                      child: Text(
                                        product.Name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 16,
                                      left: 18,
                                      child: Text(
                                        product.Price.toString(),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      right: 16,
                                      child: InkWell(
                                        child: Container(
                                          height: 32,
                                          width: 32,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFFF2E7),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Color(0xffFFA451),
                                          ),
                                        ),
                                        onTap: () {
                                          Navigator.push(context,MaterialPageRoute(builder: (context) => Add_To_Basket(image: product.Image, fixedPrice: product.Price, Name: product.Name),));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                          );
                        },
                      ),
                    ),

                    /// Top.............
                    SizedBox(
                      height: 200,
                      child: GridView.builder(
                        itemCount: dataList.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 10,
                          crossAxisCount: 1,
                          crossAxisSpacing: 10,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final product = dataList[index];
                          return Consumer(
                            builder: (context,value,child) {
                              final Top=context.watch<Favorite_Provider>().Favorite;
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color(0xffFFFAEB),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 28,
                                      left: 40,
                                      child: Image.asset(product.Image),
                                    ),
                                    Positioned(
                                      top: 16,
                                      right: 10,
                                      child: IconButton(
                                        onPressed: () {
                                          if(Top.contains(product)){
                                            context.read<Favorite_Provider>().removeList(product);
                                          }else{
                                            context.read<Favorite_Provider>().addList(product);
                                          }
                                        },
                                        icon:Top.contains(product)? Icon(
                                          Icons.favorite,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ):Icon(
                                          Icons.favorite_border,
                                          size: 28,
                                          color: Color(0xffFFA451),
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      top: 118,
                                      left: 16,
                                      child: Text(
                                        product.Name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 16,
                                      left: 18,
                                      child: Text(
                                        product.Price.toString(),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      right: 16,
                                      child: InkWell(
                                        child: Container(
                                          height: 32,
                                          width: 32,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFFF2E7),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Color(0xffFFA451),
                                          ),
                                        ),
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => Add_To_Basket(image: product.Image, fixedPrice: product.Price, Name: product.Name),));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        drawer: Drawer(),
      ),
    );
  }
}
