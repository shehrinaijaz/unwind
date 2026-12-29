import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:unwind/features/session/presentation/views/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    debugPrint('Firebase setup baqi hai: $e');
  }
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const UnwindApp());
}

class UnwindApp extends StatelessWidget {
  const UnwindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNWIND',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: Colors.white),
      // Browser mein app phone jitni chaudi (max 430px) rahegi
      builder: (context, child)
      {
        final mq = MediaQuery.of(context);
        final w = mq.size.width > 430 ? 430.0 : mq.size.width;
        return Container(
          color: const Color(0xFFE8E4F3),
          alignment: Alignment.center,
          child: SizedBox(
            width: w,
            height: mq.size.height,
            child: MediaQuery(
              data: mq.copyWith(size: Size(w, mq.size.height)),
              child: child!,
            ),
          ),
        );
      },
      home: const SplashScreen(),
    );
  }
}
