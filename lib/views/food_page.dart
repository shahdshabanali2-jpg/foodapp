import 'package:flutter/material.dart';

void main() {
  runApp(const FoodPage());
}

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [

              // المحتوى القابل للسكرول
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      // البانر
                      Container(
                        width: double.infinity,
                        height: 220,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(42),
                            bottomRight: Radius.circular(42),
                          ),
                          image: DecorationImage(
                            image: AssetImage("images/banner.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // كارت المطعم
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color.fromARGB(255, 214, 213, 213),
                                ),
                              ),
                              child: Row(
                                children: [

                                  // صورة المطعم
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      "images/delicious.jpg",
                                      width: 90,
                                      height: 90,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  // النصوص
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [

                                        const Text(
                                          "اسم الطعم هنا",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Row(
                                          children: [
                                            Image.asset(
                                              "images/burgericon.png",
                                              width: 14,
                                            ),
                                            const SizedBox(width: 6),
                                            const Expanded(
                                              child: Text(
                                                "طعام بحري , مشويات , اكلات سريعة",
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 6),

                                        Row(
                                          children: [
                                            Image.asset("images/star.png", width: 14),
                                            const SizedBox(width: 6),
                                            const Text("(+100) 5.0"),
                                          ],
                                        ),

                                        const SizedBox(height: 6),

                                        Row(
                                          children: [
                                            Image.asset("images/car.png", width: 14),
                                            const SizedBox(width: 6),
                                            const Text(
                                              "متاح التوصيل",
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  // الايقونات
                                  Column(
                                    children: const [
                                      Icon(Icons.favorite_border),
                                      SizedBox(height: 10),
                                      Icon(Icons.share),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // عنوان الأفضل
                            Row(
                              children: const [
                                Text(
                                  "🔥",
                                  style: TextStyle(fontSize: 20),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "الأفضل",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 6),

                            // الجريد
                            GridView(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 0.80,
                              ),
                              children: const [

                                FoodCard(
                                  imagepath: "images/delicioudd.png",
                                  title: "مكرونة بالصلصة و قطع دجاج",
                                  price: "2.20 د.ك",
                                ),

                                FoodCard(
                                  imagepath: "images/pasta.png",
                                  title: "مكرونة بالصلصة و قطع دجاج",
                                  price: "2.20 د.ك",
                                ),

                                FoodCard(
                                  imagepath: "images/spagittii.png",
                                  title: "مكرونة بالصلصة و قطع دجاج",
                                  price: "2.20 د.ك",
                                ),

                                FoodCard(
                                  imagepath: "images/pizza.png",
                                  title: "مكرونة بالصلصة و قطع دجاج",
                                  price: "2.20 د.ك",
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // زر السلة
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: const BoxDecoration(
                  color: Color(0xfff3a29b),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [

                    Text(
                      "0.00 ج.م",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "الإطلاع على السلة",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.white,
                      child: Text(
                        "0",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String imagepath;
  final String title;
  final String price;

  const FoodCard({
    super.key,
    required this.imagepath,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            imagepath,
            height: 130,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13),
        ),

        const SizedBox(height: 4),

        Text(
          price,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}