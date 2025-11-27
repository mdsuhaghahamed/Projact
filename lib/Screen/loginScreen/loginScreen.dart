import 'package:flutter/material.dart';

import 'package:second_projact/utils/Appicons/App_icons.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../CreatAccountScreen/CreatAccountScreen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // TOP BLUE HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: const BoxDecoration(
                color: Color(0xFF0B4F9C),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                  Appicon.fasticon ,
                    height: 50,
                  ),
                      //SizedBox(height: 100),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,


                      children: [
                   Text(
                    "Learnova",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),)
                ])
                ],
              ),
            ),

             SizedBox(height: 20),

             Text(
              "Log In",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            // TAB BAR
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              child: TabBar(
                controller: _tabController,
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.blue,
                tabs: const [
                  Tab(text: "Student"),
                  Tab(text: "Teacher"),
                ],
              ),
            ),

            // EMAIL FIELD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // PASSWORD FIELD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: TextField(


                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),

                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // FORGET PASSWORD
            Padding(
              padding: const EdgeInsets.only(right: 25),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Forget Password?",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // LOGIN BUTTON
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {

                  Navigator.push(context,
                      MaterialPageRoute(builder: (Context)=>CreateAccountScreen() ,));
                },
                child: const Text(
                  "Log In",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),

             SizedBox(height: 15),

            // GOOGLE LOGIN
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    signInWithGoogle();
                  },
                  child: Text("Login with Google"),
                )

                // Image.asset("assets/google.png", height: 22),
                //  SizedBox(width: 8),
                //  Text("Login with Google"),
              ],
            ),

             SizedBox(height: 20),

            // CREATE ACCOUNT
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:  [
                Text("New to Learnova?"),
                SizedBox(width: 5),
                Text(
                  "Create an Account",
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  void signInWithGoogle() {}
}