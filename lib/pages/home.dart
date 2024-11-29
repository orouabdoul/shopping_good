import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shoppingapp/pages/category_products.dart';
import 'package:shoppingapp/pages/product_detail.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool search = false;
  List<String> categories = [
    "assets/images/headphone_icon.png",
    "assets/images/laptop.png",
    "assets/images/watch.png",
    "assets/images/TV.png",
  ];

  // ignore: non_constant_identifier_names
  List Categoryname = [
    "Headphones",
    "Laptop",
    "Watch",
    "TV",
  ];

  var queryResultSet = [];
  var tempSearchStore = [];
  TextEditingController searchController = new TextEditingController();

  initiateSearch(String value) {
    if (value.isEmpty) {
      setState(() {
        queryResultSet = [];
        tempSearchStore = [];
        search = false;
      });
      return;
    }

    String capitalizedValue = value[0].toUpperCase() + value.substring(1);

    if (queryResultSet.isEmpty && value.length == 1) {
      DatabaseService().search(value).then((QuerySnapshot docs) {
        setState(() {
          queryResultSet = docs.docs.map((doc) => doc.data()).toList();
          tempSearchStore = queryResultSet
              .where((element) =>
                  element['updatedName'].startsWith(capitalizedValue))
              .toList();
          search = true;
        });
      });
    } else {
      setState(() {
        tempSearchStore = queryResultSet
            .where((element) =>
                element['updatedName'].startsWith(capitalizedValue))
            .toList();
        search = true;
      });
    }
  }

  String? name, image;

  getthesharedpref() async {
    name = await SharedPrefService.getUserName();
    image = await SharedPrefService.getUserImage();
    setState(() {

    });
  }

  ontheload() async {
    await getthesharedpref();
    setState(() {});
  }

  @override
  void initState() {
    ontheload();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: name == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                margin:
                    const EdgeInsets.only(top: 40.0, left: 20.0, right: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hey, ${name!}",
                              style: SupportWidget.boldTextFieldStyle(),
                            ),
                            Text("Good Morning",
                                style: SupportWidget.lightTextFieldStyle()),
                          ],
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.network(image!,
                              width: 40.0, height: 40.0, fit: BoxFit.cover),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      width: MediaQuery.of(context).size.width,
                      child: TextField(
                        controller: searchController,
                        onChanged: (value) {
                          initiateSearch(value.toUpperCase());
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search products",
                          hintStyle: SupportWidget.lightTextFieldStyle(),
                          prefixIcon: search
                              ? GestureDetector(
                                  onTap: () {
                                    search = false;
                                    tempSearchStore = [];
                                    queryResultSet = [];
                                    searchController.text = "";
                                    setState(() {});
                                  },
                                  child: const Icon(Icons.close))
                              : const Icon(Icons.search, color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    search
                        ? ListView(
                            padding:
                                const EdgeInsets.only(left: 10.0, right: 10.0),
                            primary: false,
                            shrinkWrap: true,
                            children: tempSearchStore.map((element) {
                              return buildResultCard(context, element);
                            }).toList(),
                          )
                        : Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Categories",
                                        style: SupportWidget
                                            .categoryTextFieldStyle()),
                                    const Text("See all",
                                        style: TextStyle(
                                            color: Color(0xfffd6f3e),
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10.0,
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 100.0,
                                    padding: const EdgeInsets.all(15.0),
                                    margin: const EdgeInsets.only(right: 15.0),
                                    decoration: const BoxDecoration(
                                        color: Color(0xfffd6f3e),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.0))),
                                    child: const Center(
                                      child: Text("All",
                                          style: TextStyle(
                                              fontSize: 18.0,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white)),
                                    ),
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      height: 100.0,
                                      child: ListView.builder(
                                        padding: EdgeInsets.zero,
                                        itemCount: categories.length,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return CategotyTitle(
                                              image: categories[index],
                                              name: Categoryname[index]);
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10.0,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("All Products",
                                      style: SupportWidget
                                          .categoryTextFieldStyle()),
                                  const Text("See all",
                                      style: TextStyle(
                                          color: Color(0xfffd6f3e),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(
                                height: 10.0,
                              ),
                              SizedBox(
                                height: 200,
                                child: ListView(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    Container(
                                        margin:
                                            const EdgeInsets.only(right: 15.0),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                                'assets/images/headphone2.png',
                                                width: 120.0,
                                                height: 120.0,
                                                fit: BoxFit.cover),
                                            Text(
                                              "Headphone",
                                              style: SupportWidget
                                                  .boldTextFieldStyle(),
                                            ),
                                            const SizedBox(height: 8.0),
                                            Row(
                                              children: [
                                                const Text("\$100",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xfffd6f3e),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                const SizedBox(width: 60.0),
                                                Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            5.0),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xfffd6f3e),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: const Icon(
                                                      Icons.add,
                                                      color: Colors.white,
                                                      size: 20.0,
                                                    ))
                                              ],
                                            )
                                          ],
                                        )),
                                    // Second product
                                    Container(
                                        margin:
                                            const EdgeInsets.only(right: 15.0),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                                'assets/images/watch2.png',
                                                width: 120.0,
                                                height: 120.0,
                                                fit: BoxFit.cover),
                                            Text(
                                              "Apple Watch",
                                              style: SupportWidget
                                                  .boldTextFieldStyle(),
                                            ),
                                            const SizedBox(height: 8.0),
                                            Row(
                                              children: [
                                                const Text("\$300",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xfffd6f3e),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                const SizedBox(width: 60.0),
                                                Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            5.0),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xfffd6f3e),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: const Icon(
                                                      Icons.add,
                                                      color: Colors.white,
                                                      size: 20.0,
                                                    ))
                                              ],
                                            )
                                          ],
                                        )),

                                    /// Third product
                                    Container(
                                        margin:
                                            const EdgeInsets.only(right: 15.0),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                                'assets/images/laptop2.png',
                                                width: 120.0,
                                                height: 120.0,
                                                fit: BoxFit.cover),
                                            Text(
                                              "Laptop",
                                              style: SupportWidget
                                                  .boldTextFieldStyle(),
                                            ),
                                            const SizedBox(height: 8.0),
                                            Row(
                                              children: [
                                                const Text("\$1000",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xfffd6f3e),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                const SizedBox(width: 60.0),
                                                Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            5.0),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xfffd6f3e),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: const Icon(
                                                      Icons.add,
                                                      color: Colors.white,
                                                      size: 20.0,
                                                    )),
                                              ],
                                            )
                                          ],
                                        )),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 30),
                            ],
                          ),
                  ],
                ),
              ),
            ),
    );
  }
}

Widget buildResultCard(BuildContext context, element) {
  return Padding(
    padding: const EdgeInsets.only(left: 10.0),
    child: GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ProductDetail(
                      name: element["name"],
                      image: element["imgUrl"],
                      detail: element["detail"],
                      price: element["price"],
                    )));
      },
      child: Container(
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        width: MediaQuery.of(context).size.width,
        height: 80,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.network(element["imgUrl"],
                  width: 70.0, height: 70.0, fit: BoxFit.cover),
            ),
            const SizedBox(width: 10),
            Text(
              element["name"],
              style: SupportWidget.categoryTextFieldStyle(),
            ),
          ],
        ),
      ),
    ),
  );
}

class CategotyTitle extends StatelessWidget {
  final String image, name;
  const CategotyTitle({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CategoryProducts(category: name)));
      },
      child: Container(
        padding: const EdgeInsets.all(15.0), // Diminué de 20.0 à 15.0
        margin: const EdgeInsets.only(right: 15.0), // Diminué de 20.0 à 15.0
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        width: 70.0, // Diminué de 90.0 à 70.0
        height: 70.0, // Diminué de 90.0 à 70.0
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(image,
                width: 40.0,
                height: 40.0,
                fit: BoxFit.cover), // Diminué de 50.0 à 40.0
            const Icon(Icons.arrow_forward, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
