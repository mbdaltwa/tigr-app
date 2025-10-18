import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // هذا الملف تم إنشاؤه بواسطة flutterfire configure
import 'login_screen.dart'; // سنقوم بإنشاء هذا الملف في الخطوة التالية

void main() async {
  // تأكد من أن كل شيء جاهز قبل تشغيل التطبيق
  WidgetsFlutterBinding.ensureInitialized();
  
  // قم بتهيئة الاتصال مع Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // قم بتشغيل التطبيق
  runApp(const TijaratiApp());
}

class TijaratiApp extends StatelessWidget {
  const TijaratiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تجارتي',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo', // (اختياري) يمكنك إضافة خط عربي جميل لاحقًا
      ),
      // الشاشة التي سيبدأ منها التطبيق
      home: const LoginScreen(),
    );
  }
}