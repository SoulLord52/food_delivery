import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/screens/HomeScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome!",
              style: GoogleFonts.workSans(
                fontWeight: FontWeight.bold,
                fontSize: 26,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Sign up or Login to your Account",
              style: GoogleFonts.workSans(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.pink.shade100,
                borderRadius: BorderRadius.circular(26),
              ),
              child: TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: "Login"),
                  Tab(text: "Sign Up"),
                ],
                indicator: BoxDecoration(
                  color: Colors.pinkAccent,

                  borderRadius: BorderRadius.circular(16),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: GoogleFonts.workSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                labelColor: Colors.white,
                unselectedLabelStyle: GoogleFonts.workSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
                unselectedLabelColor: Colors.pinkAccent,
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Email Address",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  labelText: "Enter your Email",
                                  labelStyle: GoogleFonts.workSans(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 8,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Password",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  labelText: "Enter your Password",
                                  labelStyle: GoogleFonts.workSans(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 8,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5,),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "Forgot Password?",
                                    style: GoogleFonts.workSans(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      decorationColor: Colors.grey,
                                      decoration: TextDecoration.underline,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Container(
                                color: Colors.grey,
                                width: double.infinity,
                                height: 2,
                              ),
                              SizedBox(height: 10,),
                              Text(
                                "Or continue using: ",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 28
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Google.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 28,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Vector.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 28,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Layer_x0020_1.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomeScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0XFF45B8E9),
                                  padding: EdgeInsets.symmetric(horizontal: 185, vertical: 24),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  "Login →",
                                  style: GoogleFonts.workSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10,),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Full Name",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  labelText: "Enter your Name",
                                  labelStyle: GoogleFonts.workSans(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 8,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Phone Number",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  labelText: "Enter your Phone Number",
                                  labelStyle: GoogleFonts.workSans(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 8,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10,),
                              Text(
                                "Create Password",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  labelText: "Enter your Password",
                                  labelStyle: GoogleFonts.workSans(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 8,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              Container(
                                color: Colors.grey,
                                width: double.infinity,
                                height: 2,
                              ),
                              SizedBox(height: 10,),
                              Text(
                                "Or continue using: ",
                                style: GoogleFonts.workSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 26,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Google.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 26,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Vector.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //  MaterialPageRoute(builder: (context) => ()),
                                      // );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 26,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                        side: BorderSide(
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      child: Image.asset(
                                        'assets/images/Layer_x0020_1.png',
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomeScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0XFF45B8E9),
                                  padding: EdgeInsets.symmetric(horizontal: 185, vertical: 24),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  "Login →",
                                  style: GoogleFonts.workSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
