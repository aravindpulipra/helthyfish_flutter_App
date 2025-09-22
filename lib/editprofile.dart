import 'package:flutter/material.dart';
class editprofile extends StatefulWidget {
  const editprofile({super.key});

  @override
  State<editprofile> createState() => _editprofileState();
}

class _editprofileState extends State<editprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 227, 227),
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        centerTitle: false,
        leading:IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: Colors.white,size: 30,),),
      
        title: Text("Edit Profile",style: TextStyle(color: Colors.white),),
        

      ),
      body: Expanded(
        child: Column(
          
          children: [
            Flexible
            (
              flex: 1,
              
              
              
              
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 10,),
                        Padding(
                          padding:  EdgeInsets.only(left: 10,right: 10),
                          child: TextField(
                            
                            
                            
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                  width: 1.0,
                          
                                )
                              ),
                              label: Row(
                                children: [
                                  Text("Name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                  Text("*",style: TextStyle(color: Colors.red),),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Padding(
                          padding:  EdgeInsets.only(left: 10,right: 10),
                          child: TextField(
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                  width: 1.0,
                          
                                )
                              ),
                              label: Row(
                                children: [
                                  Text("Mobile Number",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                  Text("*",style: TextStyle(color: Colors.red),),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Padding(
                          padding:  EdgeInsets.only(left: 10,right: 10),
                          child: TextField(
                            
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                  width: 1.0,
                          
                                )
                              ),
                              label: Row(
                                children: [
                                  Text("Email",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                  
                                ],
                              ),
                            ),
                          ),
                        ),
                                    
                      ],
                    ),
                  ),
                  
                ),
              )),
            Flexible(
              flex: 2,
              
              
              
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 15,),
                        Padding(
                            padding:  EdgeInsets.only(left: 10,right: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                            
                                  )
                                ),
                                label: Row(
                                  children: [
                                    Text("City",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                    Text("*",style: TextStyle(color: Colors.red),),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Padding(
                            padding:  EdgeInsets.only(left: 10,right: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                            
                                  )
                                ),
                                label: Row(
                                  children: [
                                    Text("Locality,Area or Street",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                    
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Padding(
                            padding:  EdgeInsets.only(left: 10,right: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                            
                                  )
                                ),
                                label: Row(
                                  children: [
                                    Text("Flat No, Building Name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                    Text("*",style: TextStyle(color: Colors.red),),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,right: 10),
                            child: Row(
                              children: [
                                Expanded(child: Container(
                                  child: TextField(
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.grey,
                                          width: 1.0,
                                        )
                                      ),
                                      label: Row(
                                        children: [
                                          Text("Pincode"),
                                          Text("*")
                                        ],
                                      ),
                            
                                    ),
                            
                                  ),
                            
                            
                                )),
                                Expanded(child: Container(
                                  child: TextField(
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.grey,
                                          width: 1.0,
                                        )
                                      ),
                                      label: Text("State *")
                                    ),
                                  ),
                            
                                )),
                            
                              ],
                            ),
                          ),
                          SizedBox(height: 15,),
                          Padding(
                            padding:  EdgeInsets.only(left: 10,right: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                            
                                  )
                                ),
                                label: Row(
                                  children: [
                                    Text("Landmark(optional)",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                                    
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 30,),
                          SizedBox(
                            width: double.infinity,
                            height: 70,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[700],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(0),
                            
                                  )
                            
                                ),
                                onPressed: (){}, child: Text("Update",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
                            )
                            
                          ),
                                    
                      ],
                    ),
                  ),
                ),
              ))
          ],
        ),
      ),
      // body: Expanded(
      //   child: Column(
      //     children: [
      //       Flexible(
      //         flex: 3,
      //         child: Container(
      //           height: double.infinity,
                
      //           color: Colors.white,
      //           child: Expanded(
      //             child: Column(
      //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    
      //               children: [
      //                 Padding(
      //                   padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //                   child: Padding(
      //                     padding: const EdgeInsets.only(left: 10,right: 10),
      //                     child: TextField(
                                            
                                            
      //                                       decoration: InputDecoration(
      //                     enabledBorder: UnderlineInputBorder(
      //                       borderSide: BorderSide(
      //                         color: Colors.grey,
      //                         width: 1.0,
      //                       )
      //                     ),
      //                     label: Row(
      //                       children: [
      //                         Text("Name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                         Padding(
      //                           padding: const EdgeInsets.only(left: 5),
      //                           child: Text("*",style: TextStyle(color: Colors.red),),
      //                         )
      //                       ],
                            
      //                     ),
                          
      //                                       ),
                                            
                                          
      //                                     ),
      //                   ),
      //                 ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: Padding(
      //                 padding: const EdgeInsets.only(left: 10,right: 10),
      //                 child: TextField(
                        
                        
      //                   decoration: InputDecoration(
      //                     enabledBorder: UnderlineInputBorder(
      //                       borderSide: BorderSide(
      //                         color: Colors.grey,
      //                         width: 1.0,
      //                       )
      //                     ),
      //                     label: Row(
      //                       children: [
      //                         Text("Mobile Number",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                         Padding(
      //                           padding: const EdgeInsets.only(left: 5),
      //                           child: Text("*",style: TextStyle(color: Colors.red),),
      //                         )
      //                       ],
                            
      //                     ),
                          
      //                   ),
                        
                      
      //                 ),
      //               ),
      //             ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: Padding(
      //                 padding: const EdgeInsets.only(left: 10,right: 10),
      //                 child: TextField(
                        
                        
      //                   decoration: InputDecoration(
      //                     enabledBorder: UnderlineInputBorder(
      //                       borderSide: BorderSide(
      //                         color: Colors.grey,
      //                         width: 1.0,
      //                       )
      //                     ),
      //                     label: Row(
      //                       children: [
      //                         Text("Email",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                         Padding(
      //                           padding: const EdgeInsets.only(left: 5),
      //                           child: Text("",style: TextStyle(color: Colors.red),),
      //                         )
      //                       ],
                            
      //                     ),
                          
      //                   ),
                        
                      
      //                 ),
      //               ),
      //             ),
      //               ],
      //             ),
      //           ),
      //         )),
      //       Flexible(
      //         flex: 5,
      //         child: Padding(
      //           padding: const EdgeInsets.all(16),
      //           child: Container(
      //             color: Colors.white,
      //             child: Column(
      //               children: [
      //                 Padding(
      //                   padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //                   child: TextField(
                                          
                                          
      //                                     decoration: InputDecoration(
      //                   enabledBorder: UnderlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.grey,
      //                       width: 1.0,
      //                     )
      //                   ),
      //                   label: Row(
      //                     children: [
      //                       Text("City",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                       Padding(
      //                         padding: const EdgeInsets.only(left: 5),
      //                         child: Text("*",style: TextStyle(color: Colors.red),),
      //                       )
      //                     ],
                          
      //                   ),
                        
      //                                     ),
                                          
                                        
      //                                   ),
      //                 ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: TextField(
                      
                      
      //                 decoration: InputDecoration(
      //                   enabledBorder: UnderlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.grey,
      //                       width: 1.0,
      //                     )
      //                   ),
      //                   label: Row(
      //                     children: [
      //                       Text("Locality,Areae or Street",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                       Padding(
      //                         padding: const EdgeInsets.only(left: 5),
      //                         child: Text("",style: TextStyle(color: Colors.red),),
      //                       )
      //                     ],
                          
      //                   ),
                        
      //                 ),
                      
                    
      //               ),
      //             ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: TextField(
                      
                      
      //                 decoration: InputDecoration(
      //                   enabledBorder: UnderlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.grey,
      //                       width: 1.0,
      //                     )
      //                   ),
      //                   label: Row(
      //                     children: [
      //                       Text("Flat No, Building Name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                       Padding(
      //                         padding: const EdgeInsets.only(left: 5),
      //                         child: Text("",style: TextStyle(color: Colors.red),),
      //                       )
      //                     ],
                          
      //                   ),
                        
      //                 ),
                      
                    
      //               ),
      //             ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: Row(children: [
      //                 Expanded(child: Container(
      //                   child: TextField(
      //                     decoration: InputDecoration(
      //                       enabledBorder: UnderlineInputBorder(
      //                         borderSide: BorderSide(
      //                           color: Colors.grey,
      //                           width: 1.0,
      //                         )
      //                       ),
      //                       label: Text("Pincode",style: TextStyle(
      //                         color: Colors.grey,
      //                         fontSize: 19,
      //                         fontWeight: FontWeight.bold,
      //                       ),)
      //                     ),
                    
      //                   ),
                    
      //                 )),
      //                 Expanded(child: Container(
      //                   child: TextField(
      //                     decoration: InputDecoration(
      //                       enabledBorder: UnderlineInputBorder(
      //                         borderSide: BorderSide(
      //                           color: Colors.grey,
      //                           width: 1.0,
      //                         )
      //                       ),
      //                       label: Text("State",style: TextStyle(
      //                         color: Colors.grey,
      //                         fontSize: 19,
      //                         fontWeight: FontWeight.bold,
      //                       ),)
      //                     ),
                    
      //                   ),
                    
      //                 ))
      //               ],),
      //             ),
      //             Padding(
      //               padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      //               child: TextField(
                      
                      
      //                 decoration: InputDecoration(
      //                   enabledBorder: UnderlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.grey,
      //                       width: 1.0,
      //                     )
      //                   ),
      //                   label: Row(
      //                     children: [
      //                       Text("Landmark(optional)",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
      //                       Padding(
      //                         padding: const EdgeInsets.only(left: 5),
      //                         child: Text("",style: TextStyle(color: Colors.red),),
      //                       )
      //                     ],
                          
      //                   ),
                        
      //                 ),
                      
                    
      //               ),
      //             ),
        
      //               ],
      //             ),
      //           ),
      //         )),
      //          SizedBox(
      //           width: double.infinity,
      //           height: 70,
      //           child: Padding(
      //             padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10),
      //             child: ElevatedButton(
                    
      //               style: ElevatedButton.styleFrom(
      //                 backgroundColor: Colors.blue[700],
                      
                      
      //                 shape: RoundedRectangleBorder(
                        
      //                   borderRadius: BorderRadius.circular(0),
      //                 )
      //               ),
                    
      //               onPressed: (){}, child: Text("Update",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)),
      //           ),
      //         )
      //     ],
      //   ),
      // ),
      

    );
  }
}