import 'package:arabic_font/arabic_font.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(sobha());
}

class sobha extends StatefulWidget {
  const sobha({super.key});

  @override
  State<sobha> createState() => _sobhaState();
}

class _sobhaState extends State<sobha> {
  int count1 = 0;
  int count2 = 0;
  int count3 = 0;
  String currentazkar = 'سبحان الله';
  String azkar1 = 'سبحان الله';

  String azkar2 = 'الحمدلله';
  String azkar3 = 'الله اكبر';
  double scale = 1;

  void incremant() {
    setState(() {
      if (currentazkar == azkar1) {
        count1++;
      } else if (currentazkar == azkar2) {
        count2++;
      } else if (currentazkar == azkar3) {
        count3++;
      }
    });
  }

  int currentcount() {
    if (currentazkar == azkar1) return count1;
    if (currentazkar == azkar2) return count2;
    if (currentazkar == azkar3) return count3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          backgroundColor: Colors.black26,
          title: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Text(
                'اذكار',
                textDirection: TextDirection.rtl,
                style: ArabicTextStyle(
                  arabicFont: ArabicFont.amiri,
                  color: Colors.white54,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          actions: [
            PopupMenuButton(
              icon: Icon(Icons.menu, size: 40, color: Colors.white38),
              itemBuilder: (context) => [
                PopupMenuItem(value: azkar2, child: Text('$azkar2')),
                PopupMenuItem(value: azkar3, child: Text('$azkar3')),
                PopupMenuItem(value: azkar1, child: Text('$azkar1')),
              ],
              onSelected: (value) {
                setState(() {
                  currentazkar = value;
                });
              },
            ),
          ],
        ),

        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: incremant,
          child: Column(
            children: [
              Container(height: 250),
              Center(
                child: Text(
                  currentazkar,
                  style: ArabicTextStyle(
                    arabicFont: ArabicFont.cairo,
                    color: const Color.fromARGB(229, 255, 255, 255),
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),
              ),
              Center(
                child: AnimatedScale(
                  scale: scale,
                  duration: Duration(microseconds: 20000),
                  curve: Curves.easeInOutSine,
                  child: Text(
                    '${currentcount()}',
                    style: ArabicTextStyle(
                      arabicFont: ArabicFont.cairo,
                      color: const Color.fromARGB(229, 255, 255, 255),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 150),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80),
                  child: FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (currentazkar == azkar1) {
                          count1 = 0;
                        } else if (currentazkar == azkar2) {
                          count2 = 0;
                        } else if (currentazkar == azkar3) {
                          count3 = 0;
                        }
                      });
                    },
                    child: Icon(Icons.refresh),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
