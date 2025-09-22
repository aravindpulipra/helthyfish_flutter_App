import 'package:flutter/material.dart';
class png extends StatefulWidget {
  final String? h;
  final String? i;
  final List<String>? ingrediants;
  final List<String>? dis;
  

  
  
  png({super.key,  this.h,  this.i,this.ingrediants,this.dis});

  @override
  State<png> createState() => _pngState();
}

class _pngState extends State<png> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        centerTitle: false,
       
        leading:IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back,color: Colors.white,size: 30,),),
        
        
      
        title: Text(widget.h ?? '',style: TextStyle(color: Colors.white),),
        

      ),
      body: Column(
        
        children: [
          Flexible(
            flex: 1,
            child: Container(
              child: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Image.asset(widget.i ??'',fit: BoxFit.fill,)),
                    Positioned
                    (
                      left: 10,
                      bottom: 35,
                      child: Text(widget.h ??'',style: TextStyle(color: Colors.white,fontSize: 30),)),
                    Positioned(
                      left: 10,
                      bottom: 10,
                      child: Row(
                        
                        children: [
                          Icon(Icons.access_alarm_outlined,color: Colors.white,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,right: 10),
                            child: Text("3hr 45 min",style: TextStyle(color: Colors.white),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,right: 10),
                            child: Icon(Icons.architecture,color: Colors.white,),
                          ),
                          Text("480 cals",style: TextStyle(color: Colors.white),)
                      
                        ],
                      ),
                    ),
                ],
              ),
            )),
          Flexible(
            flex: 2,
            child: SingleChildScrollView(
              child: Container(
                color: Colors.white,
                child: Column(
                  
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("Ingrediants",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                    ),
                    if(widget.ingrediants!=null && widget.ingrediants!.isNotEmpty)
                    ...widget.ingrediants!.map((ingrediant)=>Padding(
                      padding: const EdgeInsets.only(left: 20,top: 5),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.check,size: 15,color: Colors.white,),
                          ),
                          SizedBox(width: 10,),
                          Expanded(child: Text(ingrediant,style: TextStyle(fontSize: 16),))
                        ],
                      ),
                    )),
              
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("How to Cook",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                    ),
                    if(widget.dis!=null && widget.dis!.isNotEmpty)
                    ...widget.dis!.map((discription)=>Padding(
                      padding: const EdgeInsets.only(left: 20,top: 5),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.check,size: 15,color: Colors.white,),
                          ),
                          SizedBox(width: 10,),
                          Expanded(child: Text(discription,style: TextStyle(fontSize: 16),))
                        ],
                      ),
                    )),
                    
                    
                    
                    
                    
                    
                    
                    
                  ],
                ),
              ),
            )),
        ],
      ),

    );
  }
}