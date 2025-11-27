import 'package:flutter/material.dart';

import '../WatchingReels_Screen/reelsScreen.dart';

class ThirdScreen extends StatefulWidget {
  @override
  _ThirdScreenState createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  String? currentSchool = "Diocesan Boys' School";
  String? electiveSubject = "Diocesan Boys' School";
  String? currentGrade = "Primary 5";
  String? hearAboutUs = "Friends";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Personalizing course\naccording to your profile",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 25),

                /// Current School
                _buildLabel("Current School"),
                _buildTextField(currentSchool!),

                SizedBox(height: 20),

                /// Elective Subject
                _buildLabel("Elective Subject"),
                _buildTextField(electiveSubject!),

                SizedBox(height: 20),

                /// Current Grade
                _buildLabel("Current Grade"),
                _buildDropdown(
                  value: currentGrade,
                  items: [
                    "Primary 1",
                    "Primary 2",
                    "Primary 3",
                    "Primary 4",
                    "Primary 5",
                    "Primary 6",
                  ],
                  onChanged: (v) => setState(() => currentGrade = v),
                ),

                SizedBox(height: 20),

                /// How Did You Hear?
                _buildLabel("How Did You Hear About Us ?"),
                _buildDropdown(
                  value: hearAboutUs,
                  items: ["Friends", "Instagram", "Medium", "School","Teacher","Other"],
                  onChanged: (v) => setState(() => hearAboutUs = v),
                ),

                SizedBox(height: 30),

                /// Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Color(0xff0a63ff),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (Context)=>ReelsScreen() ,));
                    },
                    child: Text(
                      "Get Started",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.grey.shade700,
      ),
    );
  }

  Widget _buildTextField(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(value),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          onChanged: onChanged,
          items: items.map((item) {
            return DropdownMenuItem(value: item, child: Text(item));
          }).toList(),
        ),
      ),
    );
  }
}
