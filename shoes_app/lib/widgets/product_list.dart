import 'package:flutter/material.dart';
import 'package:shoes_app/global_variables.dart';
import 'package:shoes_app/widgets/product_card.dart';
import 'package:shoes_app/pages/product_details_page.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> filters = const ["All", "Addidas", "Nike", "Bata"];
  late String selectedFilter;
  @override
  void initState() {
    super.initState();
    selectedFilter = filters[0];
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
                print(size.width);
    const border = OutlineInputBorder(
      borderSide: BorderSide(color: Color.fromARGB(255, 207, 194, 194)),
      borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
    );
    return SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.all(10.0),
                child: Text(
                  "Shoes\nCollection",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    filled: true,
                    fillColor: Color.fromARGB(255, 255, 255, 255),
                    prefixIcon: Icon(Icons.search),
                    border: border,
                    enabledBorder: border,
                    focusedBorder: border,
                    focusColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              itemCount: filters.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final filter = filters[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: GestureDetector(
                    onTap: () {
                      selectedFilter = filter;
                      setState(() {});
                    },
                    child: Chip(
                      backgroundColor:
                          selectedFilter == filter
                              ? Theme.of(context).colorScheme.primary
                              : const Color.fromARGB(255, 255, 255, 255),
                      side: BorderSide(color: Colors.white),
                      label: Text(filter),
                      labelStyle: const TextStyle(fontSize: 16),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          //  we can also use layout builder instead of MediaQuery
          // Expanded(child: LayoutBuilder(builder: (context,Constraints){
          //     print(Constraints.maxHeight);
          //     print(Constraints.maxWidth);
          //     print(Constraints.minHeight);
          //     print(Constraints.minWidth);
          //     return Text("hello");
          //   }),),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: size.width >= 620 ? 2:1 ,
                childAspectRatio: size.width >= 1300 ?2: size.width >= 950 ?1.5:1,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return ProductDetailsPage(product: product);
                        },
                      ),
                    );
                  },
                  child: ProductCard(
                    title: product['title'] as String,
                    price: product['price'] as double,
                    imageUrl: product['imgUrl'] as String,
                    backroundcolor:
                        index.isEven
                            ? Colors.blue
                            : const Color.fromARGB(255, 224, 224, 224),
                  ),
                );
              },
            ),
          
          ),

          // Expanded(
          //   child: ListView.builder(
          //     itemCount: products.length,
          //     itemBuilder: (context, index) {
          //       final product = products[index];
          //       return GestureDetector(
          //         onTap: () {
          //           Navigator.of(context).push(
          //             MaterialPageRoute(
          //               builder: (context) {
          //                 return ProductDetailsPage(product: product);
          //               },
          //             ),
          //           );
          //         },
          //         child: ProductCard(
          //           title: product['title'] as String,
          //           price: product['price'] as double,
          //           imageUrl: product['imgUrl'] as String,
          //           backroundcolor:
          //               index.isEven
          //                   ? Colors.blue
          //                   : const Color.fromARGB(255, 224, 224, 224),
          //         ),
          //       );
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}



// 20:37:45