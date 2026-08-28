import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_app/providers/card_provider.dart';

class ProductDetailsPage extends StatefulWidget {
final Map<String,Object> product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSize = 0;

  void onTap(){
    if (selectedSize!=0) {
    Provider.of<CardProvider>(context, listen: false).addProduct(

      {
    'id':widget.product['id'],
    'title':widget.product['title'],
    'price': widget.product['price'],
    'size': selectedSize,
    'imgUrl': widget.product['imgUrl'],
    'company': widget.product['company'],
      }
    );
      
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Product added successfuly")));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select a size!")));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details"),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(widget.product['title'] as String,style: Theme.of(context).textTheme.titleLarge,),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(widget.product['imgUrl'] as String, height: 250,),
          ),
          Spacer(flex: 2,),
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 165, 243, 243),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('\$${widget.product['price']}',style: Theme.of(context).textTheme.titleLarge,),
                const SizedBox(height:10),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (widget.product['sizes'] as List<int>).length,
                    itemBuilder: (context,index){
                      final size = (widget.product['sizes'] as List<int>)[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: (){
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Chip(label: Text(size.toString()),backgroundColor: selectedSize == size? Theme.of(context).colorScheme.primary: null,)
                          ),
                      );
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      minimumSize: Size(double.infinity, 50),
                    ),
                   child: Text("Add To Card",style: TextStyle(color: Colors.black,fontSize: 20),)),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}