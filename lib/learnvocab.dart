import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'main.dart';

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
      title: 'MEDIA APPLICATION',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(239, 245, 188, 2),
        ),
        useMaterial3: true,
      ),
      home: const learnvocab(title: 'MEDIA APPLICATION'),
    );
  }
}

//Class stateful เรียกใช้การท างานแบบโต้ตอบ (เรียกใช้ State)
class learnvocab extends StatefulWidget {
  const learnvocab({super.key, required this.title});
  final String title;
  @override
  State<learnvocab> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<learnvocab> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String imagePath = '';
  final List<Map<String, String>> mediaList = [
    {
      'song': 'sound/dog.mp3',
      'image': 'pic/dog.jpg',
      'title': 'dog',
    },
    {
      'song': 'sound/lion.mp3',
      'image': 'pic/lion.jpg',
      'title': 'lion',
    },
    {
      'song': 'sound/mudeng.mp3',
      'image': 'pic/mudeng.jpg',
      'title': 'mudeng',
    },
    {
      'song': 'sound/zebra.mp3',
      'image': 'pic/zebra.jpg',
      'title': 'zebra',
    },
    {
      'song': 'sound/cat.mp3',
      'image': 'pic/cat.jpg',
      'title': 'cat',
    },
  ];
  _playSound(String song, String image) async {
    setState(() {
      imagePath = image;
    });
    _audioPlayer.play(AssetSource(song));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  //ส่วนออกแบบหน้าจอ
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Color.fromARGB(255, 238, 183, 1),
        elevation: 4,
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  "assets/bg.jpg",
                ), // พาธของภาพที่อยู่ในโฟลเดอร์ assets
                fit: BoxFit.cover, // ปรับขนาดภาพให้เต็มพื้นที่
              ),
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 24.0, vertical: 32.0),
              //วาดหน้าจอตามต้องการ
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  // สร้างปุ่มตามจำนวนข้อมูลใน array
                  ...mediaList.map((media) {
                    return Card(
                      color: Colors.white.withOpacity(0.85),
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16.0, horizontal: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: AssetImage(media['image']!),
                                  radius: 32,
                                ),
                                const SizedBox(width: 16),
                                Text(
                                  media['title'] ?? '',
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 120,
                              height: 44,
                              child: ElevatedButton.icon(
                                onPressed: () =>
                                    _playSound(media['song']!, media['image']!),
                                icon: const Icon(Icons.volume_up, size: 24),
                                label: const Text('Play',
                                    style: TextStyle(fontSize: 18)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      Color.fromARGB(255, 238, 183, 1),
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                  elevation: 2,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 8),
                                  textStyle: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  if (imagePath.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(imagePath,
                            width: 220,
                            height: 220,
                            fit: BoxFit.cover),
                      ),
                    ),
                  SizedBox(
                    width: 180,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyHomePage(title: 'homemenu'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.home, size: 24),
                      label: const Text('กลับหน้าหลัก',
                          style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade300,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        textStyle: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                    ),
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