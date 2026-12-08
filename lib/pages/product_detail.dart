import 'dart:convert';

import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shoppingapp/services/constant.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductDetail extends StatefulWidget {
  final String? image, name, detail, price;
  const ProductDetail(
      {this.detail, this.image, this.name, this.price, Key? key})
      : super(key: key);

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  String? name, mail, image;

  getthesharedpreference() async {
    name = await SharedPrefService.getUserName();
    mail = await SharedPrefService.getUserEmail();
    image = await SharedPrefService.getUserImage();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpreference();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    ontheload();
  }

  Map<String, dynamic>? paymentIntent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFfef5f1),
      body: Container(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Stack(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 20),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(10), // Espacement interne
                      child: Icon(Icons.arrow_back_ios, color: Colors.black),
                    ),
                  ),
                ),
                Center(
                  child: Image.network(
                    widget.image ?? '',
                    height: 250,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image, size: 250);
                    },
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                  ),
                ),
                width: MediaQuery.of(context).size.width,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(widget.name ?? '',
                                style: SupportWidget.boldTextFieldStyle(),
                                overflow: TextOverflow.ellipsis),
                          ),
                          Text('\$' + (widget.price ?? ''),
                              style: const TextStyle(
                                  color: Color(0xfffd6f3e),
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Details',
                            style: SupportWidget.categoryTextFieldStyle()),
                      ),
                      Text(
                        widget.detail ?? '',
                        style: SupportWidget.lightTextFieldStyle(),
                      ),
                      const SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          makePayment(widget.price ?? '');
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xfffd6f3e),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            width: MediaQuery.of(context).size.width,
                            child: const Center(
                              child: Text(
                                'Buy now',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            )),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> makePayment(String amount) async {
    // Add your payment logic here
    try {
      // Create payment intent
      paymentIntent = await createPaymentIntent(amount, 'usd');
      await Stripe.instance
          .initPaymentSheet(
              paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntent?['client_secret'],
            style: ThemeMode.dark,
            merchantDisplayName: 'Shopping App',
          ))
          .then((value) {});

      // Display payment sheet
      displayPaymentSheet();
    } catch (e, s) {
      print('Exception: $e, s: $s');
    }
  }

  displayPaymentSheet() async {
    try {
      Map<String, dynamic> orderInfoMap = {
        "Product": widget.name,
        "Price": widget.price,
        "Name": name,
        "Email": mail,
        "Image": image,
         "ProductImage": widget.image,
         "Status": "on the way",
      };
      await DatabaseService().orderDetails(orderInfoMap);
      await Stripe.instance.presentPaymentSheet().then((value) {
        showDialog(
            context: context,
            builder: (_) => const AlertDialog(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          Text('Payment Successful'),
                        ],
                      ),
                    ],
                  ),
                ));
        paymentIntent = null;
      }).onError((error, stackTrace) {
        print('Error: is ---> , stackTrace: $stackTrace');
      });
    } on StripeException catch (e) {
      print('Error: is --->  $e');
      showDialog(
          context: context,
          builder: (_) => const AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.error, color: Colors.red),
                        Text('Cancelled'),
                      ],
                    ),
                  ],
                ),
              ));
    } catch (e, s) {
      print('$e');
    }
  }

  createPaymentIntent(String amount, String currency) async {
    try {
      // The secret key never ships with the app: our own server creates
      // the PaymentIntent and returns only its client_secret.
      // See server/README.md.
      var response = await http.post(
        Uri.parse('$paymentApiUrl/payment-intent'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'amount': calculateAmount(amount),
          'currency': currency,
        }),
      );
      return jsonDecode(response.body);
    } catch (err) {
      print('err charging user: ${err.toString()}');
    }
  }

  calculateAmount(String amount) {
    final calculatedAmount = (int.parse(amount) * 100).toInt();
    return calculatedAmount.toString();
  }
}
