import 'package:flutter/material.dart';
import 'package:cats_app/core/dependecy_injection.dart';
import 'package:cats_app/presentation/provider/cats_provider.dart';
import 'package:cats_app/presentation/screens/cats/cats_screen.dart';
import 'package:provider/provider.dart';

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CatsProvider(useCase: getIt())..loadCats())
      ],
      child: MaterialApp(
        theme: ThemeData(useMaterial3: true,),
        debugShowCheckedModeBanner: false,
        title: 'Material App',
        home: CatsScreen(),
        //routes: <String, WidgetBuilder>{
        //  '/catsDetail':(BuildContext context) => const CatDetail()
        //},
      ),
    );
  }
}