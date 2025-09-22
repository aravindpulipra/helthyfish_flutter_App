import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:healthyfish/sociallogin.dart';
class registration extends StatefulWidget {
 registration({super.key});

  @override
  State<registration> createState() => _registrationState();
}





  bool _passwordvisible=false;
  bool _cpasswordvisible=false;



  String _responseMessage="";



 TextEditingController _firstnamecontroller=TextEditingController();

  final TextEditingController _lastnamecontroller=TextEditingController();
  final TextEditingController _emailcontroller=TextEditingController();
  final TextEditingController _mobilecontroller=TextEditingController();
  final TextEditingController passwordcontroller=TextEditingController();






  Future<void>makepostrequest(BuildContext context)async{

    print("jheyyyyyyyyyyyyyyyy");
    final dio=Dio();
    final url="https://meatshop.b4production.com/index.php?route=api/register&api_token=";
    final formData = FormData.fromMap({
      'firstname':_firstnamecontroller.text,
      'lastname' :_lastnamecontroller.text,
      'email'    :_emailcontroller.text,
      'telephone':_mobilecontroller.text,
      'password' :passwordcontroller.text,
      'type':1,
      'referal_code':11,
      'key':'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc'
    });
    try{
      final response=await dio.post(url,data: formData);
   print("response $response");
     // Navigator.push(context, MaterialPageRoute(builder: (context)=>sociallogin()));
      if(response.statusCode==200){
        final responseData=response.data;
        final apiresponse=ApiResponse.fromJson(responseData);
      
        if(apiresponse.status=='success'){
                 _responseMessage='request was succesfull';
                Navigator.push(context, MaterialPageRoute(builder: (context)=>sociallogin(

        )
        ));
             

        }else{
             _responseMessage='request failed ${responseData}';
        }
      }else{

     
       } }catch(e){
        print(e);
       }
   } 
  

  
 





class _registrationState extends State<registration> {

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        centerTitle: false,
        leading:IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: Colors.white,size: 30,),),
      
        title: Text("Sign Up",style: TextStyle(color: Colors.white),),
        

      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 10,left: 20,right: 20),
              child: TextField(
                controller: _firstnamecontroller,
                
                
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    )
                  ),
                  label: Row(
                    children: [
                      Text("First Name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text("*",style: TextStyle(color: Colors.red),),
                      )
                    ],
                    
                  ),
                  
                ),
                
              
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 10,left: 20,right: 20),
              child: TextField(
                controller: _lastnamecontroller,
                
                
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    )
                  ),
                  label: Row(
                    children: [
                      Text("Last name",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text("*",style: TextStyle(color: Colors.red),),
                      )
                    ],
                    
                  ),
                  
                ),
                
              
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 
              10,left: 20,right: 20),
              child: TextField(
                controller: _emailcontroller,
                
                
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    )
                  ),
                  label: Row(
                    children: [
                      Text("E-mail",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text("*",style: TextStyle(color: Colors.red),),
                      )
                    ],
                    
                  ),
                  
                ),
                
              
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 10,left: 20,right: 20),
              child: TextField(
                controller:_mobilecontroller ,
                
                
                decoration: InputDecoration(
                  
                  
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    )
                  ),
                  label: Row(
                    children: [
                      Text("Mobile Number",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text("*",style: TextStyle(color: Colors.red),),
                      )
                    ],
                    
                  ),
                  
                ),
                keyboardType: TextInputType.number,
                
              
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 10,left: 20,right: 20),
              child: TextField(
                controller: passwordcontroller,
                
                
                decoration: InputDecoration(
                  suffixIcon: InkWell(
                    onTap: (){
                      setState(() {
                        _passwordvisible=!_passwordvisible;
                      });
                    },
                    child: Icon(_passwordvisible?Icons.visibility_off:Icons.visibility)),
                  suffixIconColor: Colors.grey,
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    )
                  ),
                  label: Row(
                    children: [
                      Text("Password",style: TextStyle(color: Colors.grey,fontSize: 17,fontWeight: FontWeight.bold),),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text("*",style: TextStyle(color: Colors.red),),
                      )
                    ],
                    
                  ),
                  
                ),
                obscureText: _passwordvisible,
                
              
              ),
            ),
            SizedBox(height: 10,),
            
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 70,
              child: ElevatedButton(
                
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[900],
                  
                  
                  shape: RoundedRectangleBorder(
                    
                    borderRadius: BorderRadius.circular(0),
                  )
                ),
                
                onPressed: (){
                  // Navigator.pop(context);
                  makepostrequest(context);
                }, child: Text("Register",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)),
            )
        
            
          ],
        ),
      ),
    );
  
}

  }
  //apiresponseclass
  class ApiResponse {
  String? _status;
  String? _message;

  Apiresponse({String? status, String? message}) {
    if (status != null) {
      this._status = status;
    }
    if (message != null) {
      this._message = message;
    }
  }

  String? get status => _status;
  set status(String? status) => _status = status;
  String? get message => _message;
  set message(String? message) => _message = message;

  ApiResponse.fromJson(Map<String, dynamic> json) {
    _status = json['status'];
    _message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this._status;
    data['message'] = this._message;
    return data;
  }
}
 
