import 'package:shoppingapp/pages/category_products.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> categories = [
    "assets/images/headphone_icon.png",
    "assets/images/laptop.png",
    "assets/images/watch.png",
    "assets/images/TV.png",
  ];

  List Categoryname = [
    "Headphones",
    "Laptop",
    "Watch",
    "TV",
  ];

  String? name, image;

  getthesharedpref() async {
    name = await SharedPrefService.getUserName();
    image = await SharedPrefService.getUserImage();
    setState(() {});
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
      backgroundColor: Color(0xfff2f2f2),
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
                              "Hey, " + name!,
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
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search products",
                          hintStyle: SupportWidget.lightTextFieldStyle(),
                          prefixIcon: Icon(Icons.search, color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Categories",
                            style: SupportWidget.categoryTextFieldStyle()),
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
                    Row(
                      children: [
                        Container(
                          height: 100.0,
                          padding: const EdgeInsets.all(15.0),
                          margin: const EdgeInsets.only(right: 15.0),
                          decoration: const BoxDecoration(
                              color: Color(0xfffd6f3e),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.0))),
                          child: Center(
                            child: Text("All",
                                style: TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 100.0,
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: categories.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (BuildContext context, int index) {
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("All Products",
                            style: SupportWidget.categoryTextFieldStyle()),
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
                    Container(
                      height: 200,
                      child: ListView(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        children: [
                          Container(
                              margin: const EdgeInsets.only(right: 15.0),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Image.asset('assets/images/headphone2.png',
                                      width: 120.0,
                                      height: 120.0,
                                      fit: BoxFit.cover),
                                  Text(
                                    "Headphone",
                                    style: SupportWidget.boldTextFieldStyle(),
                                  ),
                                  const SizedBox(height: 8.0),
                                  Row(
                                    children: [
                                      const Text("\$100",
                                          style: TextStyle(
                                              color: Color(0xfffd6f3e),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(width: 60.0),
                                      Container(
                                          padding: const EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xfffd6f3e),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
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
                              margin: const EdgeInsets.only(right: 15.0),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Image.asset('assets/images/watch2.png',
                                      width: 120.0,
                                      height: 120.0,
                                      fit: BoxFit.cover),
                                  Text(
                                    "Apple Watch",
                                    style: SupportWidget.boldTextFieldStyle(),
                                  ),
                                  const SizedBox(height: 8.0),
                                  Row(
                                    children: [
                                      const Text("\$300",
                                          style: TextStyle(
                                              color: Color(0xfffd6f3e),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(width: 60.0),
                                      Container(
                                          padding: const EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xfffd6f3e),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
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
                              margin: const EdgeInsets.only(right: 15.0),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Column(
                                children: [
                                  Image.asset('assets/images/laptop2.png',
                                      width: 120.0,
                                      height: 120.0,
                                      fit: BoxFit.cover),
                                  Text(
                                    "Laptop",
                                    style: SupportWidget.boldTextFieldStyle(),
                                  ),
                                  const SizedBox(height: 8.0),
                                  Row(
                                    children: [
                                      const Text("\$1000",
                                          style: TextStyle(
                                              color: Color(0xfffd6f3e),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(width: 60.0),
                                      Container(
                                          padding: const EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xfffd6f3e),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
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
              ),
            ),
    );
  }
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
