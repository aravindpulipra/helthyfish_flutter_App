import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:healthyfish/about.dart';
import 'package:healthyfish/product.dart';
import 'package:healthyfish/recepies.dart';
import 'package:healthyfish/singleproduct.dart';
import 'package:healthyfish/sociallogin.dart';
import 'package:dio/dio.dart';


class home extends StatefulWidget {
  final dynamic user_idd;

  var userid;
   home({super.key,this.userid,this.user_idd});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List<String>carouselImage=[];
  int indexnum=0;
  List mylist=[
    Text("Home",style: TextStyle(color: Colors.blue),),
    Text("Category",style: TextStyle(color: Colors.grey),),
    Text("Settings",style: TextStyle(color: Colors.grey),)


  ];
  List<Color>myc=[Colors.red,Colors.green,Colors.blue];
  final CarouselSliderController mcc=CarouselSliderController();
  int scroll=0;
  String? selectedoption;
  List datas=[];
  final List<String>options=["","optionb","optionc"];
  final List<String>ci=["assets/freshfish.jpeg","assets/seefish.jpeg","assets/crb.jpeg","assets/pomfrett.jpeg"];
  final List<String>ct=["Fresh Fish","See Fish","Crab","pomfret"];
  final List<String>fi=["assets/catla.jpeg","assets/ayla.jpeg","assets/kilimeen.jpeg","assets/tilapiaa.jpeg"];
  final List<String>ft=["Catla","Indian Mackerel","Pinch Perch/kilimeen","Tilapia/Jilebi Fish"];
  final List<String>fp=["199.00/500g","299.00/500g","199.00/500.g","179.00/500 g"];
  bool _isLoading = true;
  
var newarrivals;
var Category;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    makePostRequest();
    // selectedoption=options.first;
  }
  Future<void>makePostRequest()async{
    final dio=Dio();
  
    final url="https://meatshop.b4production.com/index.php?route=api/completeapi&api_token=";
    final formData=FormData.fromMap({
      'user_id':widget.user_idd,
      "key": 'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc',
      

    });
    try{
      final response=await dio.post(url,data: formData);
      print("=======================================================$response  ");
      final data=response.data['data'];
      print("==========datass $data");
      final Category = data['categories'];
      print("categories ====================$Category");
          newarrivals = data['new_arraivals'];
           print("new arrivalsss ==============  $newarrivals");
//             for (var item in newarrivals) {
//   print("New arrival====================================: ${item['name']}");
// }
      List<String>banners=[];
      for(var item in data){
        if(item['banner_image']!=null && 
        item['banner_image'].toString().isNotEmpty){
          banners.add(item['banner_image'].toString());
        }

      }
      print(response.data);
      setState(() {
        carouselImage=banners;
        datas=data;
        
        _isLoading=false;


        
        
      });



    }
    catch(e){
      print(e);
      setState(() {
        _isLoading=false;
      });
    }



  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
      backgroundColor: Color.fromRGBO(7, 7, 58, 1),
        title: Image.asset("assets/healthyfishlogoo.jpeg",fit: BoxFit.contain,height: 100,),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 25),
            child: IconButton(onPressed:(){}, icon: Icon(Icons.notifications,color: Colors.white,)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 25),
            child: IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart,color: Colors.white,)),
          ),

        ],
        

      ),
      // body: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
        
      //   children: [
      //     Container(
      //       width: double.infinity,
      //       height: 50,
      //       color: Color.fromRGBO(7, 7, 58, 1),
      //       child: Padding(
      //         padding: const EdgeInsets.only(left: 20,right: 20,bottom: 10),
      //         child: TextField(
      //           decoration: InputDecoration(
      //             filled: true,
      //             fillColor: Colors.white,
      //             focusColor: Colors.white,
      //             focusedBorder: OutlineInputBorder(
      //               borderRadius: BorderRadius.circular(1),
      //             ),
      //             hintText: 'Search for Fish',
      //             hintStyle: TextStyle(color: Colors.grey),
      //             prefixIcon: Icon(Icons.search,color: Colors.grey,)
              
              
              
      //           ),
              
      //         ),
      //       ),
      //     ),
      //    CarouselSlider(
      //     carouselController: mcc,
      //     items: [
      //       Container(
             
      //         margin: EdgeInsets.all(6.0),
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(8.0),
      //           image: DecorationImage(image: AssetImage("assets/barbequed.jpeg"),
      //           fit: BoxFit.fill,
      //           ),
                
      //         ),
      //       ),
      //       Container(
         
              
      //         margin: EdgeInsets.all(6.0),
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(8.0),
      //           image: DecorationImage(image: AssetImage("assets/drawer.jpeg"),
      //           fit: BoxFit.fill,
      //           ),
                
      //         ),
      //       ),
      //       Container(
              
      //         margin: EdgeInsets.all(6.0),
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(8.0),
      //           image: DecorationImage(image: AssetImage("assets/duff goldman.jpeg"),
      //           fit: BoxFit.fill,
      //           ),
                
      //         ),
      //       ),
      //     ], 
      //     options: CarouselOptions(
      //       onPageChanged: (index,reason){
      //         setState(() {
      //           scroll=index;
      //         });
      //       },
      //       height: 200,
      //       enlargeCenterPage: true,
      //       autoPlay: true,
      //       aspectRatio: 16/9,
      //       autoPlayCurve: Curves.fastOutSlowIn,
      //       enableInfiniteScroll: true,
         
      //       autoPlayAnimationDuration: Duration(milliseconds:100),
      //       autoPlayInterval: Duration(seconds: 3),
      //       viewportFraction: 0.8,
         
         
         
         
         
         
      //     )),
      //     Padding(
      //       padding: const EdgeInsets.only(left: 0),
      //       child: Center(
      //         child: DotsIndicator(
      //           onTap: (index){
      //             mcc.animateToPage(index);
      //             setState(() {
      //               scroll=index;
                    
      //             });
      //           },
      //           dotsCount: 3,
      //           position: scroll.toDouble(),
              
      //           ),
      //       ),
      //     ),
          
         
      //     Expanded(
      //       child: Padding(
      //         padding: const EdgeInsets.only(left: 15,right: 15),
      //         child: Container(
      //           child: GridView.builder(
                  
                  
      //             itemCount: 4,
      //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      //             crossAxisSpacing: 8.0,
      //             mainAxisSpacing: 8.0,
      //             childAspectRatio: 1.0,


      //             ),
      //             itemBuilder: (BuildContext context,int index){
      //               return Container(
      //                 color: const Color.fromARGB(255, 229, 226, 226),
      //                 alignment: Alignment.center,
      //                 child: Column(
      //                   mainAxisAlignment: MainAxisAlignment.spaceAround,
      //                   children: [
      //                     Flexible(
      //                       flex: 1,
      //                       child: SizedBox(
      //                         width: double.infinity,
      //                         child: Padding(
      //                           padding: const EdgeInsets.only(left: 10,right: 10),
      //                           child: Image.asset(ci[index],fit: BoxFit.fill,),
      //                         ))),
      //                     Flexible(
      //                       flex: 2,
      //                       child: Text(ct[index],style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),


      //                   ],
      //                 ),
      //               );
      //             },


      //           ),
      //         ),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.only(left: 40,right: 40),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: [
      //           Text("Fresh Arrivals",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 17),),
      //           Text("View all",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold,fontSize: 17),)
      //         ],
      //       ),
            
      //     ),
      //     Expanded(
      //       child: Padding(
      //         padding: const EdgeInsets.only(left: 15,right: 15),
      //         child: Container(
      //           child: GridView.builder(
      //             shrinkWrap: true,
      //             physics: NeverScrollableScrollPhysics(),
      //             itemCount: 4,
      //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      //             crossAxisSpacing: 8.0,
      //             mainAxisSpacing: 8.0,
      //             childAspectRatio: 1.0,


      //             ),
      //             itemBuilder: (BuildContext context,int index){
      //               return Container(
      //                 color: const Color.fromARGB(255, 229, 226, 226),
      //                 alignment: Alignment.center,
      //                 child: Column(
      //                   mainAxisAlignment: MainAxisAlignment.spaceAround,
      //                   children: [
      //                     Flexible(
      //                       flex: 1,
      //                       child: SizedBox(
      //                         width: double.infinity,
      //                         child: Padding(
      //                           padding: const EdgeInsets.only(left: 10,right: 10),
      //                           child: Image.asset(fi[index],fit: BoxFit.fill,),
      //                         ))),
      //                     Flexible(
      //                       flex: 2,
      //                       child: Text(ft[index],style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
      //                       Text(fp[index],style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),



      //                   ],
      //                 ),
      //               );
      //             },


      //           ),
      //         ),
      //       ),
      //     ),


          
          
            
          
      //   ],
      // ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
        BottomNavigationBarItem(
          backgroundColor: Colors.greenAccent,
          icon: Icon(Icons.home),label: "Home"


        ),
        BottomNavigationBarItem(
          backgroundColor: Colors.greenAccent,
          icon: InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder:(context)=>product()));
            },
            child: Icon(Icons.category)),label: "Category"


        ),
        BottomNavigationBarItem(
          backgroundColor: Colors.greenAccent,
          icon: Icon(Icons.settings),label: "Setting"


        ),

      ],
      currentIndex: indexnum,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      onTap: (int val){
        setState(() {
          indexnum=val;
        });

      },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                
              ),
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/drawer.jpeg",),fit: BoxFit.fill)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color.fromARGB(255, 1, 23, 42),
                        child: Icon(Icons.person,size: 40,color:Colors.white),
                        
                      
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("Welcome To Healthy Fish",style: TextStyle(color: Colors.white,fontSize: 20),),
                    ),

                  ],
                ),
                
              ),

            ),
            ListTile(
              leading: Icon(Icons.lock,color: Colors.red,),
              title: Text("Login"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>sociallogin()));
              },
            ),
            ListTile(
              leading:  Icon(Icons.lock,color: Colors.red,),
             title: DropdownButtonFormField<String>(
               
                               
                decoration: InputDecoration(
                  border: InputBorder.none,
                ),
                    
                    items: [
                    DropdownMenuItem(
                      
                      child: Text("all product"  ),
                    value:'all products',
                    ),
                   DropdownMenuItem(child: Text("katla"),value: "ll",), 
                   DropdownMenuItem(child: Text("mackerel")),
                   DropdownMenuItem(child: Text("Thilapia" ),value: "kk",),
                   
                  
                  
                  
                  ],
                     onChanged: (String?  newvalue) {
                       setState(() {
                         selectedoption = newvalue; 
                       });
                     },
                     value: selectedoption,
                  
                  ),
             ),
            
            // ListTile(
            //   leading: Icon(Icons.home),
            //   trailing:
              //  DropdownfotButton(
              //   value: selectedoption,
              //   items: options.map<DropdownMenuItem<String>>((String value){
              //     return DropdownMenuItem<String>(
              //       value: value,
                    
              //       child: Text(value),
              //     );
                // }).toList(),
               
            //   title: Text("All Product"),
            //   onTap: (){
            //     Navigator.pop(context);
            //   },
            // ),
            ListTile(
              leading: Icon(Icons.card_giftcard),
              title: Text("Refer & Earn"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.local_offer),
              title: Text("Offers"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Recepies"),
              onTap: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Recepies(user_idd: widget.userid,)));
              },
            ),
            ListTile(
              leading: Icon(Icons.question_mark),
              title: Text("FAQ"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("About"),
              onTap: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>About()));
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_phone_rounded),
              title: Text("Contact"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>sociallogin()));
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        Container(
          width: double.infinity,
          height: 50,
          color: Color.fromRGBO(7, 7, 58, 1),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(1),
                ),
                hintText: 'Search for Fish',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
        ),
        
        // Carousel Slider
        CarouselSlider(
          carouselController: mcc,
          items: [
            buildImageContainer("assets/barbequed.jpeg"),
            buildImageContainer("assets/two.jpeg"),
            buildImageContainer("assets/three.jpeg"),
          ],
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                scroll = index;
              });
            },
            height: 200,
            enlargeCenterPage: true,
            autoPlay: true,
            aspectRatio: 16 / 9,
            enableInfiniteScroll: true,
            autoPlayAnimationDuration: Duration(milliseconds: 100),
            autoPlayInterval: Duration(seconds: 3),
            viewportFraction: 0.8,
          ),
        ),
        
        Center(
          child: DotsIndicator(
            onTap: (index) {
              mcc.animateToPage(index);
              setState(() {
                scroll = index;
              });
            },
            dotsCount: 3,
            position: scroll.toDouble(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Categories",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17)),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>product(newArrivals: newarrivals,Category: Category,)));
       
        
                },
                child: Text("View all",
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 17)),
              )
            ],
          ),
        ),
        
        Padding(
          padding: const EdgeInsets.all(15),
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 4,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
              childAspectRatio: MediaQuery.of(context).size.width/
              (MediaQuery.of(context).size.height/2.5),
              
            ),
            itemBuilder: (BuildContext context, int index) {
              return InkWell(onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>product(newArrivals: newarrivals,Category: Category)));
              },
                child: buildGridTile(ci[index], ct[index]));
            },
          ),
        ),
        
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Fresh Arrivals",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17)),
              InkWell(
                onTap: (){
                  //Navigator.push(context, MaterialPageRoute(builder: (context)=>product()));
                  //Navigator.push(context, MaterialPageRoute(builder: (context)=>singlepdct(i: fi[indexnum], item: )));
                  
                },
                child: Text("View all",
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 17)),
              )
            ],
          ),
        ),
        
        Padding(
          padding: const EdgeInsets.all(15),
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 4,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
              childAspectRatio: 1.0,
            ),
            itemBuilder: (BuildContext context, int index) {
              return buildFreshArrivalTile(fi[index], ft[index], fp[index]);
            },
          ),
        ),
            ],
          ),
        ),
      ),

      

    );
  }
}

Widget buildImageContainer(String imagePath) {
  return Container(
    margin: EdgeInsets.all(6.0),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8.0),
      image: DecorationImage(
        image: AssetImage(imagePath),
        fit: BoxFit.fill,
      ),
    ),
  );
}

Widget buildGridTile(String imagePath, String title) {
  return Container(
    color: Color.fromARGB(255, 229, 226, 226),
    //alignment: Alignment.center,
    child: Column(
      //mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(imagePath,fit: BoxFit.cover,),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
          child: Text(title,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          ),
        )
        
        
      ],
    ),
  );
}

Widget buildFreshArrivalTile(String imagePath, String title, String price) {
  return Container(
    color: const Color.fromARGB(255, 229, 226, 226),
    //alignment: Alignment.center,
    child: Column(
      //mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(imagePath,fit: BoxFit.cover,),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(title,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
          child: Text(price,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
        )

        
        
      ],
    ),
  );
}
