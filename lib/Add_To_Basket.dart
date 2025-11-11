
import 'package:ecommerce_fruit/My_Basket_List.dart';
import 'package:ecommerce_fruit/Product.dart';
import 'package:ecommerce_fruit/Provider/Busket_provider.dart';
import 'package:ecommerce_fruit/Provider/Favorite_Provider.dart';
import 'package:ecommerce_fruit/Provider/providerData.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class Add_To_Basket extends StatefulWidget {

//previues Page Data
  final String image;
  final double fixedPrice;
  final String Name;
  const Add_To_Basket({super.key, required this.image, required this.fixedPrice, required this.Name});
  @override
  State<Add_To_Basket> createState() => _Add_To_BasketState();
}

class _Add_To_BasketState extends State<Add_To_Basket> {


  @override
  Widget build(BuildContext context) {
    // final Data=Provider.of<providerData>(context);
    final List<Product> data = Product.product;
    return Scaffold(
      backgroundColor: Color(0xffFFA451),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80),
            Padding(
              padding: EdgeInsets.all(24),
              child: Container(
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
            ),

            Center(
              child: SizedBox(
                height: 176,
                width: 180,
                child: Image.asset(widget.image,fit: BoxFit.cover,),)
            ),
            SizedBox(height: 50),
            Container(
              height: 650,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                     widget.Name,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 40),
                    Consumer<providerData>(
                      builder: (context,value,child) {
                        final value=Provider.of<providerData>(context);

                        final double totalPrice=value.value*widget.fixedPrice;
                        return Row(
                          children: [
                            IconButton(
                              onPressed: () {
                               value.dicrement();
                              },
                              icon: Icon(
                                Icons.remove_circle_outline_outlined,
                                size: 34,
                              ),
                            ),
                            SizedBox(width: 24),
                            Text(
                              value.value.toString(),
                              style: TextStyle(fontSize: 24),
                            ),
                            SizedBox(width: 24),

                            Container(
                              height: 36,
                              width: 36,
                              decoration: BoxDecoration(
                                color: Color(0xFFFFF3E9),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: IconButton(
                                onPressed: () {
                                value.increment();
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Color(0xffFFA451),
                                  size: 24,
                                ),
                              ),
                            ),
                            SizedBox(width: 140),
                            Text(
                              '₦',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                           totalPrice.toString(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        );
                      }
                    ),
                    SizedBox(height: 70),
                    Text(
                      'One Pack Contains:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Red Quinoa, Lime, Honey, Blueberries, Strawberries,\n Mango, Fresh mint.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      'If you are looking for a new fruit salad to eat today,\nquinoa is the perfect brunch for you. make',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                              height: 48,
                              width: 48,
                              decoration: BoxDecoration(
                                color: Color(0xFFFFF3E9),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: IconButton(
                                onPressed: () {

                                },
                                icon: Icon(Icons.favorite_border,
                                  color: Color(0xffFFA451),
                                ),
                              ),
                        ),
                        SizedBox(width: 40),
                        SizedBox(
                          height: 56,
                          width: 250,
                          child: Consumer(
                            builder: (context,value,child) {
                              return ElevatedButton(
                                onPressed: () {},
                                child: Text(
                                  'Add to basket',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xffFFA451),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(12),
                                  ),
                                ),
                              );
                            }
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
