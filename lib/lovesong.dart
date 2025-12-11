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
      home: const LoveSong(title: 'MEDIA APPLICATION'),
    );
  }
}

//Class stateful เรียกใช้การท างานแบบโต้ตอบ (เรียกใช้ State)
class LoveSong extends StatefulWidget {
  const LoveSong({super.key, required this.title});
  final String title;
  @override
  State<LoveSong> createState() => _MyHomePageState();
}

//class state เขียน Code ภาษา dart เพอื่ รับค่าจากหน้าจอมาคา นวณและส่งคา่ กลับไปแสดงผล
class _MyHomePageState extends State<LoveSong> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String imagePath = '';
  final List<Map<String, String>> mediaList = [
    {
      'song': 'sound/whereisthelove.mp3',
      'image': 'pic/whereisthelove.jpg',
      'title': 'where is the love',
    },
    {
      'song': 'sound/dieforyou.mp3',
      'image': 'pic/dieforyou.jpg',
      'title': 'die for you',
    },
  ];
  // สร้างฟังก์ชันเพื่อเล่นเพลงหรือเสียงและแสดงภาพประกอบ
  _playSound(String song, String image) async {
    setState(() {
      imagePath = image; // เปลี่ยนภาพเมื่อกดปุ่ม
    });
    _audioPlayer.play(AssetSource(song));
  }

  // สร้างฟังก์ชันเพื่อหยุดเล่นชั่วคราว
  void _pauseSound() async {
    await _audioPlayer.pause();
  }

  // สร้างฟังก์ชันเพื่อจบเพลง
  void _stopSound() async {
    await _audioPlayer.stop();
  }

  void _intialstate() {
    setState(() {});
  }


  @override
  //ส่วนออกแบบหน้าจอ
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Color.fromARGB(255, 238, 183, 1),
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
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(70.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  // สร้างปุ่มตามจำนวนข้อมูลใน array
                  ...mediaList.map((media) {
                    return Card(
                      color: Colors.white.withOpacity(0.85),
                      elevation: 6,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                        child: Column(
                          children: [
                            Text(
                              media['title'] ?? '',
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 120,
                                  height: 44,
                                  child: ElevatedButton.icon(
                                    onPressed: () => _playSound(media['song']!, media['image']!),
                                    icon: const Icon(Icons.play_arrow, color: Colors.white),
                                    label: const Text('Play', style: TextStyle(fontSize: 16)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade400,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width: 120,
                                  height: 44,
                                  child: ElevatedButton.icon(
                                    onPressed: _pauseSound,
                                    icon: const Icon(Icons.pause, color: Colors.white),
                                    label: const Text('Pause', style: TextStyle(fontSize: 16)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange.shade400,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width: 120,
                                  height: 44,
                                  child: ElevatedButton.icon(
                                    onPressed: _stopSound,
                                    icon: const Icon(Icons.stop, color: Colors.white),
                                    label: const Text('Stop', style: TextStyle(fontSize: 16)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red.shade400,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                ),
                              ],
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
                        child: Image.asset(imagePath, width: 220, height: 220, fit: BoxFit.cover),
                      ),
                    ),
                  SizedBox(
                    width: 200,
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
                      label: const Text('กลับหน้าหลัก', style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown.shade300,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        textStyle: const TextStyle(fontWeight: FontWeight.bold),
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