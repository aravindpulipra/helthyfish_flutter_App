// import 'package:flutter/material.dart';
// import 'package:healthyfish/product.dart';
// import 'package:healthyfish/singleproduct.dart';
// import 'package:dio/dio.dart';
// class seafish extends StatefulWidget {

//   final dynamic user_idd;

// var n;
  
  
//    seafish({super.key,this.user_idd,this.n});

//   @override
//   State<seafish> createState() => _seafishState();
// }

// class _seafishState extends State<seafish> {
  
//   bool _isLoading=false;



 


//   // @override
//   // void initState() {
//   //   // TODO: implement initState
//   //   super.initState();
//   // //  makepostrequest();
//   // }
//   // Future<void>makepostrequest()async{
//   //   setState(() {
//   //     _isLoading=true;
//   //   });
//   //   final dio=Dio();
//   //   final url="https://meatshop.b4production.com/index.php?route=api/completeapi&api_token=";
//   //   final formData=FormData.fromMap({
//   //     'user_id':widget.user_idd,
//   //     "key":'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc'
//   //   });
//   //   try{
//   //     final response=await dio.post(url,data: formData);
//   //     print(response.data);
//   //     setState(() {
//   //       datas=response.data['data']['new_arrival']??[];
//   //       _isLoading=false;

        
        
//   //     });


//   //   }catch(e){
//   //     print(e);
//   //     _isLoading=false;
//   //   }


    


//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _isLoading
//       ? Center(child: CircularProgressIndicator(),)
//       :widget.n.isEmpty
//       ? Center(child: Text("no data found"),)
//       :
//       Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: GridView.builder(
//           //physics: NeverScrollableScrollPhysics(),
//                       itemCount: widget.n,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
//                       crossAxisSpacing: 8.0,
//                       mainAxisSpacing: 8.0,
//                       childAspectRatio: 1.0,
              
              
//                       ),
//                       itemBuilder: (BuildContext context,int index){
//                      final item = widget.n[index];
//                         print('Item at index $index : $item');
//                         return Container(
//                           decoration: BoxDecoration(
//                             color: Colors.white70,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.5),
//                                 spreadRadius: 5,
//                                 blurRadius: 7,
//                                 offset: Offset(0, 3)
        
//                               )
//                             ]
        
        
        
//                           ),
                          
                          
//                           alignment: Alignment.center,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               SizedBox(
//                                 width: double.infinity,
//                                 height: 300,
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(left: 10,right: 10),
//                                   child: InkWell(
//                                     onTap: (){
//                                       Navigator.push(context, MaterialPageRoute(builder: (context)=>singlepdct(
//                                         i: item['image']??'',
//                                         t: widget.n,
                                        
//                                       )));
//                                     },
//                                     child: Image.network(
//                                       item['image']??'',
//                                       fit: BoxFit.fill,
//                                       errorBuilder: (context,error,StackTrace)=>Icon(Icons.error),
//                                     ),
//                                   )
//                                 )),
//                               Padding(
//                                 padding: const EdgeInsets.only(left: 50),
//                                 child: Text(item['title']?? ' no name',style: TextStyle(fontWeight: FontWeight.bold),),
//                               ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 50),
//                                   child: Text("${item['price']??'no price'}",style: TextStyle(color: Colors.black),),
//                                 ),
              
              
              
//                             ],
//                           ),
//                         );
//                       },
              
              
//                     ),
//       ),

//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:healthyfish/singleproduct.dart';


class seafish extends StatefulWidget {
  final dynamic user_idd;
  final List<dynamic>? n;

  const seafish({super.key, this.user_idd, this.n});

  @override
  State<seafish> createState() => _seafishState();
}

class _seafishState extends State<seafish> {


   final List<String>fi=["assets/catla.jpeg","assets/ayla.jpeg","assets/kilimeen.jpeg","assets/tilapiaa.jpeg","assets/one.jpeg","assets/two.jpeg","assets/three.jpeg","assets/four.jpeg","assets/four.jpeg","assets/two.jpeg","assets/three.jpeg"];
  final List<String>ft=["Catla","Indian Mackerel","Pinch Perch/kilimeen","Tilapia/Jilebi Fish","catla","Indian Mackerel","pinch perch/kilimeen","tilapia/jilebi fish"];
  final List<String>fp=["199.00/500g","299.00/500g","199.00/500.g","179.00/500 g","199.oo/500g","299.00/500.g","199.00/500.g","179.00/500g"];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : (widget.n?.isEmpty ?? true)
              ? const Center(child: Text("No data found"))
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    itemCount: widget.n?.length ?? 0,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final item = widget.n![index];
                      String title;
                      String price;
                      String imagePath;
                      if(item is  Map<String,dynamic>){
                        title=item['name']??'no name';
                        price=item['price']??'no price';
                        imagePath=(item['image'] !=null && item['image'] !='')? item['image']:fi[index];

                      }else if(item is String){
                        title=item;
                        price='no price';
                        imagePath=fi[index];
                      }else{
                        title='no name';
                        price='no name';
                        imagePath=fi[index];

                      }
                      

                      //final imageUrl = fi[index] ;
                      //final title = item['name'] ?? 'No name';
                      //final price = item['price'] ?? 'No price';

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  /*final imagePath=(item['image'] !=null && item['image']!='')
                                  ? item['image']
                                  : fi[index];*/
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => singlepdct(
                                        item: item,
                                        i: fi[index] ,
                                       // i: imageUrl,
                                        //t: widget.n![index], i: imagePath,
                                      ),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(


                                     fi[index],


                                    fit: BoxFit.cover,


                                    width: double.infinity,
                                    errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.error),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Text(
                              price,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
