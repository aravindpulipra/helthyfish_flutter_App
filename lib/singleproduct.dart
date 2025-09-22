import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:healthyfish/home.dart';
import 'package:healthyfish/payment.dart';
import 'package:healthyfish/product.dart';
import 'package:healthyfish/seafish.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class singlepdct extends StatefulWidget {
  final String i;
  final Map<String,dynamic>item;
  singlepdct({super.key, required this.i, required this.item});

  @override
  State<singlepdct> createState() => _singlepdctState();
}

class _singlepdctState extends State<singlepdct> {
  int _selectedindex = 0;

  Color _containera = Colors.white;
  Color _containerb = Colors.grey;
  Color _containerc = Colors.orange;
    final List<String>options=["","optionb","optionc"];
  final List<String>ci=["assets/freshfish.jpeg","assets/seefish.jpeg","assets/crb.jpeg","assets/pomfrett.jpeg"];
  final List<String>ct=["Fresh Fish","See Fish","Crab","pomfret"];
  final List<String>fi=["assets/catla.jpeg","assets/ayla.jpeg","assets/kilimeen.jpeg","assets/tilapiaa.jpeg"];
  final List<String>ft=["Catla","Indian Mackerel","Pinch Perch/kilimeen","Tilapia/Jilebi Fish"];
  final List<String>fpp=["199.00/500g","299.00/500g","199.00/500.g","179.00/500 g"];
  bool _isLoading = true;
  
var newarrivals;
var Category;

  int vk = 0;
  int vg = 0;
  int wpr=580;
  double wastage=0.769;
  int fw=27;
  int dc=50;
  double  fp = 0;
  
  String? _selecteditem;
  final List<String> _items = ["Fillet", "Supreme", "Goujun"];
    late Razorpay _razorpay;
  var txtcontrol = TextEditingController();
  void opencheckout(amount) async {
    amount = amount * 100;
    var options = {
      'key': 'rzp_test_1DP5mmOlF5G5ag',
      'amount': amount,
      'name': 'Meat Shop',
      'description': 'Payment',
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': '8888888888', 'email': 'test@razorpay.com'},
      'external': {
        'wallets': ['paytm']
      }
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('error:e');
    }
  }

  void handlePaymentsuccess(PaymentSuccessResponse response) {
    Fluttertoast.showToast(
        msg: "Payment successful" + response.paymentId!,
        toastLength: Toast.LENGTH_SHORT);
        Navigator.push(context, MaterialPageRoute(builder: (context)=>home()));
  }

  void handlepaymenterror(PaymentSuccessResponse response) {
    Fluttertoast.showToast(
        msg: "Payment failed" + response.paymentId!,
        toastLength: Toast.LENGTH_SHORT);
  }

  void handleExternalwallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(
        msg: "Payment failed" + response.walletName!,
        toastLength: Toast.LENGTH_SHORT);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _razorpay.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentsuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlepaymenterror);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalwallet);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 223, 223),
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        centerTitle: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
        ),
        title: Text(
          "See Fish/King Fish",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(  // <--- Wrap the whole body in scroll view
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 200, // set fixed height for image container
                      child: widget.i.toString().startsWith('http')
                      ? Image.network(widget.i,fit: BoxFit.cover)
                      :Image.asset(widget.i,fit: BoxFit.cover,)
                    ),
                    SizedBox(height: 8),
                    Text(
                      "See Fish/King Fish/Surmal/Neymeen/Vanjaram/",
                      style:
                          TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    Text(widget.item['name']?? 'no name'),
                    Text(
                      "price: ${widget.item['price'] ??  'no price'}"
                    )
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Choose Your Cut",
                      style:
                          TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    DropdownButton(
                      value: _selecteditem,
                      hint: Text(
                        "Select",
                        style: TextStyle(color: Colors.black),
                      ),
                      items: _items.map((String item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (String? newvalue) {
                        setState(() {
                          _selecteditem = newvalue;
                        });
                      },
                    )
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("Request Your Quantity"),
                    ),
                    // Row(
                    //   children: [
                    //     // Padding(
                    //     //   padding: const EdgeInsets.only(left: 35),
                    //     //   child: Text(
                    //     //     "Whole: 180/500 grams",
                    //     //     style: TextStyle(color: Colors.blue),
                    //     //   ),
                    //     // ),
                    //     SizedBox(width: 20),
                    //     Text(
                    //       "₹ 360",
                    //       style: TextStyle(color: Colors.blue),
                    //     )
                    //   ],
                    // ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Text(
                            "Kilogram",
                            style: TextStyle(
                                color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 45),
                          child: Text(
                            "Grams",
                            style: TextStyle(
                                color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  wpr--;
                                  if(wpr>0) wpr--;
                                  
                                  if (vk > 0) vk--;
                                  fp=(wpr*wastage).clamp(0,double.infinity);
                                });
                              },
                              child: Text(
                                "-",
                                style: TextStyle(
                                    color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text("$vk"),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  vk++;
                                  wpr++;
                                  fp=(wpr*wastage).clamp(0, double.infinity);
                                  
                                });
                              },
                              child: Text(
                                "+",
                                style: TextStyle(
                                    color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  
                                  if(wastage>0) wastage --;
                                  if (vg > 0) vg--;
                                  fp=(wpr*wastage).clamp(0, double.infinity);
                                });
                              },
                              child: Text(
                                "-",
                                style: TextStyle(
                                    color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text("$vg"),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  vg++;
                                  wastage++;
                                  fp=(wpr*wastage).clamp(0, double.infinity);
                                });
                              },
                              child: Text(
                                "+",
                                style: TextStyle(
                                    color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            )
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                color: Colors.white,
              ///  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: 
                
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                    // Container(
                    //  // height: 200,
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         "Price Summary",
                    //         style: TextStyle(fontWeight: FontWeight.bold),
                    //       ),
                    //       Text("Whole Product price"),
                    //       Text("Whole Product Required"),
                    //       Text("Wastage"),
                    //      // Text("Final Weight"),
                    //       Text("Delivery charge"),
                    //       Text("Final price"),
                    //     ],
                    //   ),
                    // ),
                    // Container(  height: 200,
                    //   child: Column(mainAxisAlignment: MainAxisAlignment.start,
                    //     children: [
                    //          Text(
                    //         "Price Summary",
                    //         style: TextStyle(fontWeight: FontWeight.bold),
                    //       ),
                    //       Text("${wpr}/kg"),
                    //       Text("${wastage.clamp(0, double.infinity).toInt()}kg"),
                    //     //  
                    
                    //       Text("${dc}kg"),
                    //       Text("Free"),
                    //       Text("${(fp=(wpr*wastage).clamp(0, double.infinity)).toInt()}")
                    //     ],
                    //   ),
                    // ),

                    Column(mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        
                        Text(
                            "Price Summary",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [ Text("Whole Product price") ,Text("${wpr}/kg"),],)
                    , Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                           Text("Whole Product Required"), Text("${wpr}/kg"),
                    ],),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                       Text("Wastage"),  Text("${wastage.clamp(0, double.infinity).toInt()}kg"),
                    ],)

  //  , Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
  //   children: [  Text("Final Weight"), 
  //  Text("${fw.clamp(0, double.infinity).toInt()}"),
  //   ],),,
  ,  Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text("Delivery Charge"),
        Text("${dc.clamp(0, double.infinity).toInt()}"),
      ],
    ),
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text("Final Price"),
        Text("${fp.clamp(0, double.infinity).toInt()}"),
      ],
    ),



                     
                      ],
                    )
                //   ],
                // ),
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Description"),
                    SizedBox(height: 8),
                    Text(
                      "simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting simply dummy text of the printing and typesetting",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.all(10),
                child: Column(
                  
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Text("Similar Product"),
                    SizedBox(
                      height: 500,
                                         
                    
                      child: seafish(),
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.center,
                
                width: double.infinity,
                height: 30,
                color: Colors.white,
                child: TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>product(newArrivals: newarrivals,Category: Category)));

                }, child: Text("View More",style: TextStyle(color: Colors.blue),)),
              ),
              
             
              // SizedBox(height: 80), // give space above bottom nav so content not hidden
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        child: Row(
          children: [
            Expanded(
              child: InkWell
              (
                onTap: (){},
                child: Container(
                  color: _containera,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite,color: Colors.red,),
                        SizedBox(width: 5,),
                        Text("Save",style: TextStyle(color: Colors.black),)
                      ],
                    ),
                  ),

                )),
            ),
            Expanded(
              child: InkWell
              (
                onTap: (){
                  setState(() {
                    _containerb=_containerb==Colors.grey?Colors.white:Colors.grey;
                  });
                },
                child: Container(
                  color: _containerb,
                  child: Center(
                    child: 
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                        SizedBox(width: 5,),
                        Text("Add To Cart",style: TextStyle(color: Colors.black),)
                      ],
                    ),
                  ),

                )),
            ),
            Expanded(
              child: InkWell
              (
                onTap: (){
                  setState(() {
                    _containerc=_containerc==Colors.orange?Colors.white:Colors.orange;
                  });
                },
                child: Container(
                  color: _containerc,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                        SizedBox(width: 5,),
                      //  Text("Buy Now",style: TextStyle(color: Colors.black),)
                      TextButton(onPressed: (){
// Navigator.push(context, MaterialPageRoute(builder: (context)=>Payment()));
setState(() {
                    double amount = fp;
                    opencheckout(amount);
                  });
                      }, child:Text("Buy Now",style: TextStyle(color: Colors.black)))
                      ],
                    ),
                  ),

                )),
            ),

          ],
        ),
      ),
    );
  }
}
