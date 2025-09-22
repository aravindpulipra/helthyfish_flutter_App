import 'package:flutter/material.dart';
import 'package:healthyfish/home.dart';
import 'package:healthyfish/registration.dart';
import 'package:dio/dio.dart';
import 'package:motion_toast/motion_toast.dart';
class sociallogin extends StatefulWidget {
  const sociallogin({super.key});

  @override
  State<sociallogin> createState() => _socialloginState();
}

class _socialloginState extends State<sociallogin> {
  String _responseMessage="";
  final TextEditingController emailcontroller=TextEditingController();
  final TextEditingController passcontroller=TextEditingController();
  Future<void>login()async{
    final dio=Dio();
    final url="https://meatshop.b4production.com/index.php?route=api/login&api_token=";
    final formdata=FormData.fromMap({
      'email':emailcontroller.text,
      'password':passcontroller.text,
      'key':'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc',
    });
    try{
      final response=await dio.post(url,data: formdata);
      setState(() {
        print("response $response");
      });
      if(response.statusCode==200){
        final responsedata=response.data;
        final useriddd= responsedata['user_id'];
        print("$useriddd  ==========================");
        final apiresponse=ApiResponse.fromJson(responsedata);
        if(apiresponse.status=='success'){
          setState(() {
            _responseMessage='login succesful';

             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>home(userid: useriddd,)));
             MotionToast.success(description: Text("login success"),toastAlignment: Alignment.bottomCenter,
             animationType: AnimationType.slideInFromTop,
             ).show(context);

            
          });
        }else{
          setState(() {
            _responseMessage='login failed${responsedata}';
            MotionToast.warning(
              
              
              
              description: Text("login failed"),toastAlignment:Alignment.topCenter,
            animationType: AnimationType.slideInFromTop,
            ).show(context);
          });
        }


      }else{
        setState(() {
          _responseMessage='error${response.statusCode}';
        });
      }
    }catch(e){
      print(e);

    }



  }
  

  bool? value=false;
  bool _ispasswordvisible=false;
  @override
  Widget build(BuildContext context) {
    final screenwidth=MediaQuery.of(context).size.width;
    final screenheight=MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      /*
      
      body: Expanded(
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                child: Stack(
                  
                  children: [
                    Center(
                      child: SizedBox(
                        width: 150,
                        height: 150,
                        child: Opacity(
                          opacity: 0.4,
                          child: Image.asset("assets/healthyfishlogoo.jpeg")),
                        
                        ),
                    ),
                  ],
                ),
                
                
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Color.fromARGB(255, 50, 121, 235),
                    Color.fromARGB(255, 19, 37, 140)
                  ],
                  begin: FractionalOffset(0.0, 0.0),
                  end: FractionalOffset(1.0, 0.0),
                  stops: [0.0,1.0],
                  tileMode: TileMode.clamp
                  )
                ),
              )),
            Expanded(
              flex: 2,
              
              child: Container(
                child: Column(
                  children: [
                    
                  ],
                ),
              )),
            
          ],
        ),
      ),
      */
      body: Stack(
        children: [
          Column(
            
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Center(
                        child: SizedBox(
                          width: 150,
                          height: 150,
                          child: Opacity(opacity: 0.4,
                          child: Image.asset("assets/healthyfishlogoo.jpeg"),
                          ),
                        ),

                      )
                    ],
                  ),
                  decoration: BoxDecoration(
                    
                    gradient: LinearGradient(colors: [
                      Color.fromARGB(255, 50, 121, 235),
                      Color.fromARGB(255, 19, 37, 140)
                      
                    ],
                    begin: FractionalOffset(0.0, 0.0),
                    end: FractionalOffset(1.0, 0.0),
                    stops: [0.0,1.0],
                    tileMode: TileMode.clamp,

                    )
                  ),

                  
                )),
              Expanded(
                flex: 2,
                child: Container(
                  color: Colors.white,
                )),
            ],
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: 155),
              
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Container(width: screenwidth*0.9,
                  //height: screenheight*0.6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        offset: Offset(0.0, 1.0),
                        blurRadius: 0.5,
                      )
                    ]
                  
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50,vertical: 50),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          TextField(
                            controller: emailcontroller,
                            
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey,width: 1)
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.5),
                              hintText: "Email Address",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                              border: OutlineInputBorder(
                                
                                borderSide: BorderSide.none,
                              )
                      
                            ),
                          ),
                          TextField(
                            controller: passcontroller,
                            
                            decoration: InputDecoration(
                              suffixIcon: IconButton(onPressed: (){
                                setState(() {
                                  _ispasswordvisible=!_ispasswordvisible;
                                });
                              }, icon: Icon(
                                _ispasswordvisible ? Icons.visibility_off:Icons.visibility,color: Colors.grey,
                                )),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey,width: 1
                                )
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.5),
                              hintText: "Password",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none
                              )
                            ),
                            obscureText: !_ispasswordvisible,
                          ),
                          SizedBox(height: 10,),
                          Text("Forgot Password?",style: TextStyle(color: Colors.teal,fontWeight: FontWeight.bold),),
                          Row(
                            children: [
                              Checkbox(
                                checkColor: Colors.blue,
                                activeColor: Colors.white,
                                value: value, onChanged: (bool? newValue){
                                setState(() {
                                  value=newValue;
                                });
                              }),
                              Text("Remember Me"),
                      
                            ],
                            
                          ),
                          Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              gradient: LinearGradient(colors: [Colors.teal,Colors.tealAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              )
                            ),
                            child: ElevatedButton(
                              
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(Colors.transparent),
                                
                               // foregroundColor: MaterialStateProperty.all(Colors.white),
                                
                                shape: MaterialStateProperty.all(RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.0)
                                ))
                              ),
                              onPressed: (){
                                login();
                                //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>home()));
                              }, child: Text("Login",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            
                            children: [
                              
                              Padding(
                                padding: const EdgeInsets.only(left: 0,right: 0),
                                child: TextButton(onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>registration()));
                                }, child: Text("New User?",style: TextStyle(color: Colors.teal),)),
                              ),
                              Padding(
                                padding:  EdgeInsets.only(left: 0,right: 0),
                                child: TextButton(onPressed: (){}, child: Text("SIGNUP",style: TextStyle(color: Colors.teal),)),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                
                                radius: 20,
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.facebook,color: Colors.white,),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 15),
                                child: CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Colors.red,
                                  child: Icon(Icons.g_mobiledata,color: Colors.white,),
                                ),
                              ),
                            ],
                          ),
                          Container(
                      
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("OR",style: TextStyle(fontWeight: FontWeight.bold),),
                              ],
                            ),
                          ),
                          Container(
                      
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Text("Guest Login",style: TextStyle(color: Colors.teal,fontWeight: FontWeight.bold),),
                                ),
                              ],
                            ),
                          ),
                      
                      
                      
                        ],
                      ),
                    ),
                  ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
