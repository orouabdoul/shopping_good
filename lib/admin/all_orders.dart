import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class AllOrders extends StatefulWidget {
  const AllOrders({super.key});

  @override
  State<AllOrders> createState() => _AllOrdersState();
}

class _AllOrdersState extends State<AllOrders> {
  Stream? OrderStream;

  getontheload() async {
    OrderStream = await DatabaseService().allOrders();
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
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.network(ds["Image"],
                                  width: 120.0,
                                  height: 120.0,
                                  fit: BoxFit.cover),
                              const SizedBox(width: 30),
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Name:" + ds["Name"],
                                      style: SupportWidget
                                          .categoryTextFieldStyle(),
                                    ),
                                    SizedBox(height: 3.0),
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width / 2,
                                      child: Text(
                                        "Email:" + ds["Email"],
                                        style:
                                            SupportWidget.lightTextFieldStyle(),
                                      ),
                                    ),
                                    SizedBox(height: 3.0),
                                    Text(
                                      "Product:" + ds["Product"],
                                      style: SupportWidget
                                          .categoryTextFieldStyle(),
                                    ),
                                    Text(
                                      // ignore: prefer_interpolation_to_compose_strings
                                      '\$' + ds["Price"],
                                      style: const TextStyle(
                                          color: Color(0xfffd6f3e),
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 10.0),
                                    GestureDetector(
                                      onTap: () async {
                                        DatabaseService().updateStatus(ds.id);
                                        setState(() {});
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        width: 150,
                                        decoration: BoxDecoration(
                                            color: Color(0xfffd6f3e),
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: Center(
                                          child: Text("Done",
                                              style: SupportWidget
                                                  .categoryTextFieldStyle()),
                                        ),
                                      ),
                                    )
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
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              Center(
                  child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text('All Orders',
                    style: SupportWidget.boldTextFieldStyle()),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
