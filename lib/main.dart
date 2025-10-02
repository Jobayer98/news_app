import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:news_app/repositories/news_repository.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load the environment variables from the .env file
  await dotenv.load(fileName: '.env');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NewsViewModel(NewsRepository()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News App',
        home: Scaffold(body: HomeScreen()),
      ),
    );
  }
}
