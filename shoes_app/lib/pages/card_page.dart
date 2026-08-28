import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_app/providers/card_provider.dart';

class CardPage extends StatelessWidget {
  const CardPage({super.key});

  @override
  Widget build(BuildContext context) {

//  final card = context.watch<CardProvider>().card; // this will work as the below line does
 final card = Provider.of<CardProvider>(context).card;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Card",style: TextStyle(fontSize: 20),),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: card.length,
        itemBuilder: (context,index){
          final cardItem = card [index];
          return ListTile(
            leading: CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(cardItem['imgUrl'] as String),
            ),
            trailing: IconButton(
              onPressed: (){
                showDialog(
                  // barrierDismissible: false, //this will not remove the dialog box on clicking the outside
                  context: context, builder: (context){
                  return AlertDialog(
                    
                    title: Text("Delete Product",style: Theme.of(context).textTheme.titleMedium,),
                    content: Text("Are your sure you want to remove the product from the card?"),
                    actions: [
                      TextButton(onPressed: (){ 
                        Navigator.of(context).pop();
                         },
                          child: Text("No",style: TextStyle(color: Colors.blue),)),
                      TextButton(onPressed: (){
                        // context.read<CardProvider>().removeProduct(cardItem); // thid will work as the below line does
                         Provider.of<CardProvider>(context,listen: false).removeProduct(cardItem);
                          Navigator.of(context).pop();
                           },
                            child: Text("Yes",style: TextStyle(color: Colors.red))),
                    ],
                    );
                });
              },
               icon: Icon(Icons.delete,color: Colors.red,)),
            title: Text(
              cardItem['title'].toString(),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            subtitle: Text('Size ${cardItem['size']}'),
          );
        },
        )
    );
  }
}