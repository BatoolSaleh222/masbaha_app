import 'package:flutter/material.dart';

void main() {
  runApp(const MasbahaApp());
}

class MasbahaApp extends StatelessWidget {
  const MasbahaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المسبحة الإلكترونية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Arial',
      ),
      home: const MasbahaScreen(),
    );
  }
}

class MasbahaScreen extends StatefulWidget {
  const MasbahaScreen({super.key});

  @override
  State<MasbahaScreen> createState() => _MasbahaScreenState();
}

class _MasbahaScreenState extends State<MasbahaScreen> {
  // عدادات لكل ذكر
  int subhanallahCount = 0;
  int alhamdulillahCount = 0;
  int allahuAkbarCount = 0;

  // الذكر الحالي
  String currentDhikr = 'سبحان الله';

  // زيادة العدّاد حسب الزر
  void _increment(String dhikr) {
    setState(() {
      currentDhikr = dhikr;
      if (dhikr == 'سبحان الله') {
        subhanallahCount++;
      } else if (dhikr == 'الحمد لله') {
        alhamdulillahCount++;
      } else if (dhikr == 'الله أكبر') {
        allahuAkbarCount++;
      }
    });
  }

  // استرجاع العداد الحالي
  int _getCurrentCount() {
    if (currentDhikr == 'سبحان الله') return subhanallahCount;
    if (currentDhikr == 'الحمد لله') return alhamdulillahCount;
    return allahuAkbarCount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text(' المسبحة الإلكترونية'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // السطر الأول: الذكر الحالي
              Text(
                currentDhikr,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 30),

              // السطر الثاني: العداد
              Text(
                '${_getCurrentCount()}',
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 40),

              // السطر الثالث: الأزرار الثلاثة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => _increment('سبحان الله'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade400,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text(
                      'سبحان الله',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _increment('الحمد لله'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade600,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text(
                      'الحمد لله',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _increment('الله أكبر'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade800,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text(
                      'الله أكبر',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
