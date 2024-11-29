import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String? email;

  getthesharedpreference() async {
    email = await SharedPrefService.getUserEmail();
    setState(() {});
  }

  Stream? OrderStream;

  getontheload() async {
    await getthesharedpreference();
    OrderStream = await DatabaseService().getOrders(email!);
    setState(() {});
  }

  @override
  void initState() {
    getontheload();
    super.initState();
  }

  Widget allOrders() {
    return StreamBuilder(
        stream: OrderStream,
        builder: (context, AsyncSnapshot snapshot) {
          return snapshot.hasData
              ? ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: snapshot.data.docs.length,
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = snapshot.data.docs[index];

                    return Container(
                      margin: const EdgeInsets.only(top: 20),
                      child: Material(
                        elevation: 3.0,
                        child: Container(
                          padding: const EdgeInsets.only(
                              left: 10, top: 5, bottom: 5),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              Image.network(ds["ProductImage"],
                                  width: 120.0,
                                  height: 120.0,
                                  fit: BoxFit.cover),
                              const SizedBox(width: 15),
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ds["Product"],
                                      style: SupportWidget
                                          .categoryTextFieldStyle(),
                                    ),
                                    Text(
                                      '\$' + ds["Price"],
                                      style: const TextStyle(
                                          color: Color(0xfffd6f3e),
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      'Status :' + ds["Status"],
                                      style: const TextStyle(
                                          color: Color(0xfffd6f3e),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  })
              : Container();
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFfef5f1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFfef5f1),
        title: Center(
            child: Text('Current Orders',
                style: SupportWidget.boldTextFieldStyle())),
      ),
      body: Container(
        margin: const EdgeInsets.only(left: 10, top: 10, right: 10),
        child: Column(
          children: [
            Expanded(child: allOrders()),
          ],
        ),
      ),
    );
  }
}
