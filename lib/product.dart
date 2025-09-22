// import 'package:flutter/material.dart';
// import 'package:healthyfish/backwater.dart';
// import 'package:healthyfish/freshfish.dart';
// import 'package:healthyfish/model.dart';
// import 'package:healthyfish/seafish.dart';

// class product extends StatefulWidget {

//   String? i;
//   String? n;
//   List<dynamic>? newArrivals;

//    product({super.key,this.i,this.n, this.newArrivals});

//   @override
//   State<product> createState() => _productState();
// }

// class _productState extends State<product> {
//   bool _isTapped=false;
     
  
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(length: 3, child: Scaffold(
//       appBar: AppBar(
        
//         backgroundColor: Colors.blue,
//         title: Text("Fresh Fish",style: TextStyle(color: Colors.white),),
//         centerTitle: false,
//         leading: IconButton(icon:Icon(Icons.arrow_back,color: Colors.white,),onPressed: (){
//           Navigator.pop(context);
//         },),

// actions: [
//   IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Colors.white,)),
//   SizedBox(width: 10,),
//   IconButton(onPressed: (){
//     setState(() {
//       _isTapped=!_isTapped;
      
//     });
    
//   }, icon: Icon(Icons.favorite,color: _isTapped ? Colors.red:Colors.white)),
//   SizedBox(width: 10,),
//   IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart,color: Colors.white,)),
//   SizedBox(width: 10,)

// ],
//       ),
//       body: Column(
//         children: [
//           TabBar(
//             unselectedLabelColor: Colors.grey,
//             indicatorColor: Colors.black,
//             indicatorSize: TabBarIndicatorSize.tab,
//             indicatorWeight: 1,
//             labelColor: Colors.black,
//             labelStyle: TextStyle(fontWeight: FontWeight.bold),
            
//             tabs: [
//             Tab(text: 'SEA FISH',),
//             Tab(text: "BACKWATER FISH",),
//             Tab(text: "FRESH FISH",)
//           ]),
//           Expanded(
//             child: TabBarView(children: [
//               seafish(n: widget.newArrivals,),
//               backwater(),
//               freshfish()
            
//             ]),
//           )

          
          
          
          
          

//         ],
        
//       )
      
      
      
        

//     ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:healthyfish/backwater.dart';
import 'package:healthyfish/freshfish.dart';
import 'package:healthyfish/seafish.dart';

class product extends StatefulWidget {
  final List<dynamic>? newArrivals;
  final List<dynamic>? Category;

  const product({Key? key, this.newArrivals,this.Category}) : super(key: key);

  @override
  State<product> createState() => _productState();
}

class _productState extends State<product> {
  bool _isTapped = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Fresh Fish", style: TextStyle(color: Colors.white)),
          centerTitle: false,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white)),
            const SizedBox(width: 10),
            IconButton(
              onPressed: () {
                setState(() {
                  _isTapped = !_isTapped;
                });
              },
              icon: Icon(Icons.favorite, color: _isTapped ? Colors.red : Colors.white),
            ),
            const SizedBox(width: 10),
            IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart, color: Colors.white)),
            const SizedBox(width: 10),
          ],
        ),
        body: Column(
          children: [
            const TabBar(
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorWeight: 1,
              labelColor: Colors.black,
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              tabs: [
                Tab(text: 'SEA FISH'),
                Tab(text: "BACKWATER FISH"),
                Tab(text: "FRESH FISH"),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  seafish(n: widget.newArrivals),
                  Backwater(n: widget.newArrivals,),
                  FreshFish(n: widget.newArrivals,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
