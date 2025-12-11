import 'package:flutter/material.dart';
import 'webviewscreen.dart';

//Method หลักทีRun
void main() {
  runApp(const MyApp());
}

//Class state less สั่งแสดงผลหน้าจอ
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI APPLICATION',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(238, 2, 136, 245),
        ),
        useMaterial3: true,
      ),
      home: const showgrid(title: 'BMI APPLICATION'),
    );
  }
}

//Class stateful เรียกใช้การท างานแบบโต้ตอบ (เรียกใช้ State)
class showgrid extends StatefulWidget {
  const showgrid({super.key, required this.title});
  final String title;
  @override
  State<showgrid> createState() => _MyHomePageState();
}

//class state เขียน Code ภาษา dart เพอื่ รับค่าจากหน้าจอมาคา นวณและส่งคา่ กลับไปแสดงผล
class _MyHomePageState extends State<showgrid> {
  final List<Map<String, String>> items = [
    {
      'text': 'DOG',
      'image': 'assets/pic/dog.jpg', // ใชรูปภาพจาก assets
      'url':
          'https://www.petexpothailand.net/page-press-article02.php',
    },
    {
      'text': 'LION',
      'image': 'assets/pic/lion.jpg', // ใชรูปภาพจาก assets
      'url': 'https://th.wikipedia.org/wiki/สิงโต',
    },
    {
      'text': 'MUDENG',
      'image': 'assets/pic/mudeng.jpg', // ใชรูปภาพจาก assets
      'url': 'https://th.wikipedia.org/wiki/หมูเด้ง',
    },
    {
      'text': 'ZEBRA',
      'image': 'assets/pic/zebra.jpg', // ใชรูปภาพจาก assets
      'url': 'https://www.nongnoochpattaya.com/th/article/61',
    },
  ];

  void _intialstate() {
    setState(() {});
  }

  @override
  //ส่วนออกแบบหน้าจอ
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Color.fromARGB(239, 245, 188, 2),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/bg.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white.withOpacity(0.0), Colors.black.withOpacity(0.08)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  // หัวข้อและไอคอนด้านบน
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.grid_on, color: Color(0xFF222222), size: 42),
                      SizedBox(width: 14),
                      Text(
                        'ANIMAL GRID',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF222222),
                          letterSpacing: 1.7,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20.0,
                      mainAxisSpacing: 20.0,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => webviewscreen(url: item['url']!),
                            ),
                          );
                        },
                        child: Card(
                          elevation: 16,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32),
                          ),
                          color: Colors.white.withOpacity(0.95),
                          shadowColor: Colors.amber.withOpacity(0.18),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(60),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.amber.withOpacity(0.13),
                                        blurRadius: 16,
                                        offset: Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(60),
                                    child: Image.asset(
                                      item['image']!,
                                      height: 110,
                                      width: 110,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  item['text']!,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFe6b800),
                                    letterSpacing: 1.3,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black12,
                                        offset: Offset(1, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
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
          ),
        ],
      ),
    );
  }
}
