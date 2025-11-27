import 'package:flutter/material.dart';
import '../SearchScreen/SearchSceen.dart';


class ReelsScreen extends StatefulWidget {
  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {

  final categories = ["All", "中文", "English", "Maths", "Chemistry"];

  final cardItems = [
    {"title": "Vocabulary 101", "teacher": "Jessica Roy", "image": "assets/image/image1.jpg"},
    {"title": "English Listening", "teacher": "Jessica Roy", "image": "assets/image/image2.jpg"},
    {"title": "Trigonometry Basic", "teacher": "Jessica Roy", "image": "assets/image/image3.jpg"},
    {"title": "Geometry Advance", "teacher": "Jessica Roy", "image": "assets/image/image4.jpg"},
  ];

  int _currentIndex = 0;

  final List<Widget> _pages = [
    Searchsceen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Learn Through Watching Reels",
            style: TextStyle(color: Colors.black, fontSize: 16)),
        actions: const [Icon(Icons.search, color: Colors.black), SizedBox(width: 15)],
      ),

      body: _buildBody(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => _pages[index]),
          );
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Trending", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text("New"),
                Text("Following"),
              ],
            ),
            SizedBox(height: 10),

            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: categories.map((cat) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      selected: cat == "All",
                      label: Text(cat),
                      selectedColor: Colors.blue,
                      labelStyle: TextStyle(
                        color: cat == "All" ? Colors.white : Colors.black,
                      ),
                      onSelected: (_) {},
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              itemCount: cardItems.length,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 240,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final item = cardItems[index];
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    image: DecorationImage(
                      image: AssetImage(item["image"]!),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"]!,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 10,
                                backgroundImage: AssetImage("assets/image/image1.jpg"),
                              ),
                              SizedBox(width: 5),
                              Text(item["teacher"]!,
                                  style: TextStyle(color: Colors.white, fontSize: 12)),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
