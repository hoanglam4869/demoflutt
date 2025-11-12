import 'package:flutter/material.dart';
import 'pages/hike_list_page.dart';
import 'pages/hike_add_page.dart';
import 'pages/hike_edit_page.dart';
import 'pages/hike_view_page.dart';
import 'models/hike.dart';

void main() {
  runApp(const DemoFluttApp());
}

class DemoFluttApp extends StatelessWidget {
  const DemoFluttApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'M-Hike Demo',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (_) => const HikeListPage(),
        '/add': (_) => const HikeAddPage(),
      },
    );
  }
}
