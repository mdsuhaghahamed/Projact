import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:second_projact/utils/Appicons/App_icons.dart';

import '../ThirdScreen/ThirdScreen.dart' show ThirdScreen;

class CreateAccountScreen extends StatefulWidget {
  @override
  _CreateAccountScreenState createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  bool passwordVisible = false;
  bool confirmPasswordVisible = false;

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

            // ================= TOP BLUE HEADER =================
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 60, bottom: 40),
              decoration: BoxDecoration(
                color: Color(0xFF0A57FF),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Appicon.fasticon ,
                    height: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Learnova",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Create Account",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(height: 15),

            // ================= TAB BAR =================
            Container(
              width: 250,
              child: TabBar(
                controller: _tabController,
                labelColor: Color(0xFF0A57FF),
                unselectedLabelColor: Colors.grey,
                indicatorColor: Color(0xFF0A57FF),
                tabs: [
                  Tab(text: "Student"),
                  Tab(text: "Teacher"),
                ],
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ===== Name =====
                  _label("Name"),
                  _textFormField(hint: "John Doe"),

                  SizedBox(height: 15),

                  // ===== Email =====
                  _label("Email"),
                  _textFormField(hint: "johndoe@gmail.com"),

                  SizedBox(height: 15),

                  // ===== Password =====
                  _label("Password"),
                  _passwordFormField(
                    visible: passwordVisible,
                    onToggle: () {
                      setState(() => passwordVisible = !passwordVisible);
                    },
                  ),

                  SizedBox(height: 15),

                  // ===== Confirm Password =====
                  _label("Confirm Password"),
                  _passwordFormField(
                    visible: confirmPasswordVisible,
                    onToggle: () {
                      setState(
                              () => confirmPasswordVisible = !confirmPasswordVisible);
                    },
                  ),

                  SizedBox(height: 30),

                  // ===== Button =====
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ThirdScreen () ,
                        ));
                      },
                      child: Text(
                        "Create Account",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(color: Colors.black87),
                        children: [
                          TextSpan(
                            text: "Log In",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    );
  }

  // ========== NORMAL INPUT FIELD ==========
  Widget _textFormField({required String hint}) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ========== PASSWORD INPUT FIELD ==========
  Widget _passwordFormField({
    required bool visible,
    required VoidCallback onToggle,
  }) {
    return TextFormField(
      obscureText: !visible,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade100,
        hintText: "●●●●●●●",
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            visible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}
