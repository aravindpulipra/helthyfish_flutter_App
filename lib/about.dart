import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'dart:math';




class About extends StatefulWidget {
  final dynamic user_idd;
  
  const About({super.key,this.user_idd});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  
  Map<String,dynamic>datas={};
  
  
  bool _isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    makePostRequest();

  }
  Future<void>makePostRequest()async{
    
    final dio=Dio();
    final url="https://meatshop.b4production.com/index.php?route=api/completeapi/aboutUs&api_token";
    final formData=FormData.fromMap({
      'user_id':widget.user_idd,
      'key':'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc'

    });
    try{
      final response=await dio.post(url,data: formData);
      print(response.data);
      setState(() {
        datas=response.data['data'];
        _isLoading=false;

        
      });
    }catch(e){
      print(e);
      setState(() {
        _isLoading=false;
        
      });
    }



  }
  @override
  Widget build(BuildContext context,) {
    
    
    
    
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    double horizontalPadding = screenWidth * 0.05;
    double titleFontSize = min(screenWidth * 0.05, 24);
    double bodyFontSize = min(screenWidth * 0.035, 16);
    double sectionTitleFontSize = min(screenWidth * 0.04, 18);
    double verticalSpacing = screenHeight * 0.03;

    

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
        ),
        title: const Text("About Company", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: verticalSpacing),
                Center(
                  child: Text(
                    "HealthFish Pvt Ltd",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: titleFontSize),
                  ),
                ),
                SizedBox(height: verticalSpacing),
                Text(
                  "What is Lorem Ipsum",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 122, 122, 122),
                    fontWeight: FontWeight.bold,
                    fontSize: sectionTitleFontSize,
                  ),
                ),
                SizedBox(height: verticalSpacing),
               /* Text(datas['description']??'no description available',style: TextStyle(
                  color: Color.fromARGB(255, 122, 122, 122),
                  fontSize: bodyFontSize,
                  fontWeight: FontWeight.normal,

                ),),*/
                Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                  "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                  "when an unknown printer took a galley of type and scrambled it to make a type specimen book. "
                  "It has survived not only five centuries, but also the leap into electronic typesetting, "
                  "remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset "
                  "sheets containing Lorem Ipsum passages, and more recently with desktop publishing software "
                  "like Aldus PageMaker including versions of Lorem Ipsum.",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 123, 121, 121),
                    fontSize: bodyFontSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                
                
                
                
                /*Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                  "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                  "when an unknown printer took a galley of type and scrambled it to make a type specimen book. "
                  "It has survived not only five centuries, but also the leap into electronic typesetting, "
                  "remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset "
                  "sheets containing Lorem Ipsum passages, and more recently with desktop publishing software "
                  "like Aldus PageMaker including versions of Lorem Ipsum.",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 123, 121, 121),
                    fontSize: bodyFontSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),*/
                SizedBox(height: verticalSpacing),
                Text(
                  "Where does it come from?",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 123, 121, 121),
                    fontSize: sectionTitleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: verticalSpacing),
                Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                  "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                  "when an unknown printer took a galley of type and scrambled it to make a type specimen book. "
                  "It has survived not only five centuries, but also the leap into electronic typesetting, "
                  "remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset "
                  "sheets containing Lorem Ipsum passages, and more recently with desktop publishing software "
                  "like Aldus PageMaker including versions of Lorem Ipsum.",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 123, 121, 121),
                    fontSize: bodyFontSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                SizedBox(height: verticalSpacing),
                Text(
                  "The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. "
                  "Sections 1.10.32 and 1.10.33 from “de Finibus Bonorum et Malorum” by Cicero are also reproduced in "
                  "their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 123, 121, 121),
                    fontSize: bodyFontSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                SizedBox(height: verticalSpacing),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
