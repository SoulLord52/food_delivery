import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/services/ApiService.dart';
import 'package:untitled10/utils/PrintColor.dart';
import 'package:untitled10/widgets/MexicanFoodProducts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> categories = [
    'Burgers',
    'Grocery',
    'Salads',
    'Sweets',
    'Utensils',
  ];

  String fixImageUrl(String url) {
    return url.replaceFirst('https://', 'http://');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              height: 35,
              width: 150,
              child: Center(
                child: Text(
                  "32, Kingston Ln.",
                  style: GoogleFonts.workSans(
                    color: Color(0XFFEA985B),
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              height: 35,
              width: 150,
              child: Center(
                child: Text(
                  "◷ Order Now",
                  style: GoogleFonts.workSans(
                    color: Color(0XFFEA985B),
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Evening Luisa",
              style: GoogleFonts.workSans(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: "Search Food, Restaurants etc.",
                labelStyle: GoogleFonts.workSans(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.grey,
                ),
                prefixIcon: Icon(
                  CupertinoIcons.search,
                  color: Colors.blueAccent,
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Categories",
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "See all",
                    style: GoogleFonts.workSans(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey, width: 1),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        categories[index],
                        style: GoogleFonts.workSans(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 15),
            Text(
              "New & Trending",
              style: GoogleFonts.workSans(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 15),
            FutureBuilder<List<MexicanFood>>(
              future: ApiService.getMexicanFood(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: Colors.black),
                  );
                } else if (snap.hasData) {
                  final foods = snap.data!;
                  return SizedBox(
                    height: 300,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: foods.length,
                      itemBuilder: (context, index) {
                        final food = foods[index];
                        return Container(
                          width: 400,
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 7,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.network(
                                    food.image,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      printError('Image error: $error');
                                      return Container(
                                        width: double.infinity,
                                        color: Colors.grey,
                                        child: Icon(Icons.error),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(8),
                                  child: Row(
                                    children: [
                                      CircleAvatar(backgroundImage: NetworkImage("data:image/jpeg;base64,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",),
                                        radius: 25,
                                      ),
                                      SizedBox(width: 10,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 5,),
                                            Text(
                                              food.title,
                                              style: GoogleFonts.workSans(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                                fontSize: 16,
                                              ),
                                              softWrap: true,
                                              maxLines: null,
                                              overflow: TextOverflow.visible,
                                            ),
                                            Text(
                                              food.difficulty,
                                              style: GoogleFonts.acme(
                                                fontSize: 16,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                } else if (snap.hasError) {
                  return Center(child: Text(snap.error.toString()));
                } else {
                  return SizedBox();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
