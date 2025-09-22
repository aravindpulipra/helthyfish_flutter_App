import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:healthyfish/home.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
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
      appBar: AppBar(),
      body: ListView(
        children: [
          SizedBox(
            height: 100,
          ),
          
          SizedBox(
            height: 10,
          ),
          Text("Meat Shop"),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              cursorColor: Colors.white,
              autofocus: false,
              controller: txtcontrol,
              decoration: InputDecoration(
                  border: OutlineInputBorder(), label: Text("enter amount")),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          ElevatedButton(
              onPressed: () {
                if (txtcontrol.text.isNotEmpty) {
                  setState(() {
                    int amount = int.parse(txtcontrol.text);
                    opencheckout(amount);
                  });
                }
                ;
              },
              child: Text("Pay Now"))
        ],
      ),
    );
  }
}