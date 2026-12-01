
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'pages/obx_counter_page.dart';
import 'pages/getbuilder_counter_page.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter App GetX',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF304FFE),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F5FA),
      ),

      // Mendaftarkan controller agar bisa digunakan
      // oleh kedua halaman.
      initialBinding: BindingsBuilder(() {
        Get.put(CounterController());
      }),

      home: const CounterHomePage(),
    );
  }
}

class CounterHomePage extends StatelessWidget {
  const CounterHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Counter App - GetX',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,

          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.bolt),
                text: 'Obx',
              ),
              Tab(
                icon: Icon(Icons.refresh),
                text: 'GetBuilder',
              ),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            ObxCounterPage(),
            GetBuilderCounterPage(),
          ],
        ),
      ),
    );
  }
}