import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/pages/product_detail.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/widget/support_widget.dart';

// ignore: must_be_immutable
class CategoryProducts extends StatefulWidget {
  String? category;
  CategoryProducts({super.key, required this.category});
  @override
  State<CategoryProducts> createState() => _CategoryProductsState();
}

class _CategoryProductsState extends State<CategoryProducts> {
  // ignore: non_constant_identifier_names
  Stream? CategoryStream;

  getontheload() async {
    CategoryStream = await DatabaseService().getProducts(widget.category!);
    setState(() {});
  }

  @override
  void initState() {
    getontheload();
    super.initState();
  }

  Widget allProducts() {
    return StreamBuilder(
        stream: CategoryStream,
        builder: (context, AsyncSnapshot snapshot) {
          return snapshot.hasData
              ? GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0),
                  itemCount: snapshot.data.docs.length,
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = snapshot.data.docs[index];

                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15.0, vertical: 5.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          Image.network(ds["imgUrl"],
                              width: 120.0, height: 120.0, fit: BoxFit.cover),
                          const SizedBox(height: 10),
                          Text(
                            ds["name"],
                            style: SupportWidget.boldTextFieldStyle(),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              // ignore: prefer_interpolation_to_compose_strings
                              Text("\$" + ds["price"],
                                  style: const TextStyle(
                                      color: Color(0xfffd6f3e),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(width: 35.0),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                    return ProductDetail(
                                      name: ds["name"],
                                      image: ds["imgUrl"],
                                      detail: ds["detail"],
                                      price: ds["price"],
                                    );
                                  }));
                                },
                                child: Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                      color: const Color(0xfffd6f3e),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 20.0,
                                    )),
                              )
                            ],
                          )
                        ],
                      ),
                    );
                  })
              : Container();
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      appBar: AppBar(
        backgroundColor: const Color(0xfff2f2f2),
      ),
      body: Container(
          margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            children: [
              Expanded(child: allProducts()),
            ],
          )),
    );
  }
}
