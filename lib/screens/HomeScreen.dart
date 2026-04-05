import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/services/ApiService.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> categories = ['Burgers', 'Grocery', 'Salads', 'Sweets', 'Utensils'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8)
              ),
              height: 35,
              width: 150,
              child: Center(child: Text("32, Kingston Ln.", style: GoogleFonts.workSans(color: Color(0XFFEA985B), fontSize: 16),)),
            ),
            SizedBox(width: 10,),
            Container(
              decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8)
              ),
              height: 35,
              width: 150,
              child: Center(child: Text("◷ Order Now", style: GoogleFonts.workSans(color: Color(0XFFEA985B), fontSize: 16),)),
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Good Evening Luisa", style: GoogleFonts.workSans(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            TextField(
              decoration: InputDecoration(
                labelText: "Search Food, Restaurants etc.",
                labelStyle: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.grey),
                prefixIcon: Icon(CupertinoIcons.search, color: Colors.blueAccent),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
        SizedBox(height: 10,),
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
            SizedBox(height: 10,),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        categories[index],
                        style: GoogleFonts.workSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        SizedBox(height: 10,),
            Text(
              "New & Trending",
              style: GoogleFonts.workSans(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
        SizedBox(height: 10,),
        Expanded(
          child: FutureBuilder(future: ApiService.getUsers(), builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(color: Colors.black,),);
            }else if(snap.hasData){
              final users = snap.data;
              return ListView.builder(itemCount: users?.length ?? 0, itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    trailing: Text(users?[index]['address']['city'] ?? "No city", style: TextStyle(fontSize: 18, color: Colors.blueAccent),),
                    title: Text(users?[index]["name"] ?? "No name", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),),
                    subtitle: Text(users?[index]["company"]["name"] ?? "No city", style: TextStyle(fontSize: 16, color: Colors.grey),),
                  ),
                );
              }
              );
            }else if (snap.hasError) {
             return Center(
               child: Text(snap.error.toString()),
             );
            }else{
              return SizedBox();
            }
          }
          ),
        ),
            ],
            ),
      ),
    );
  }
}
