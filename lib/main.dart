import 'package:flutter/material.dart';
import 'package:mind_bloom/core/utility/approuter.dart';
import 'package:mind_bloom/feature/affirmations/presentation/affirmation_provider.dart';
import 'package:mind_bloom/feature/themes/presentation/themeprovider.dart';
import 'package:mind_bloom/feature/affirmations/presentation/homesscreen.dart';
import 'package:provider/provider.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
       ChangeNotifierProvider(create: (context) => AffirmationProvider()),
       ChangeNotifierProvider(create: (context) => Themeprovider()),
       ],
      child:MyApp()
      )
    );
  }

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final Approuter approuter = Approuter();
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mind Bloom',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Homesscreen(),
      onGenerateRoute: approuter.getRoute,
      navigatorObservers: [
        approuter.routeObserver
      ],
    );
  }
}