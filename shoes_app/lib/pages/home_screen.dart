import 'package:flutter/material.dart';
import 'package:shoes_app/pages/card_page.dart';
import 'package:shoes_app/widgets/product_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currrentpage = 0 ;

List<Widget> pages = const [
  ProductList(),
  CardPage()
];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: IndexedStack(
        index: currrentpage,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 35,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        onTap: (value){
          setState(() {
            currrentpage = value;
          });
        },
        currentIndex: currrentpage,
        items: const[
        BottomNavigationBarItem(icon: Icon(Icons.home), label:  " " ),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label:  " " ),
      ]),
    );

  }
}


