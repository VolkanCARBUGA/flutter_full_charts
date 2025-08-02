import 'package:flutter/material.dart'; // Flutter material design widget'larını projeye dahil eder
import 'package:flutter_full_charts/screen/circular%20chart/circular_chart.dart';

import 'screen/bar chart/bar_chart.dart'; // Bar chart ekranını projeye dahil eder

void main() { // Uygulamanın giriş noktası - program buradan başlar
  runApp(const MyApp()); // MyApp widget'ını çalıştırır ve uygulamayı başlatır
}

class MyApp extends StatelessWidget { // Durumsuz widget - MyApp sınıfını tanımlar
  const MyApp({super.key}); // Constructor - üst sınıftan key parametresini alır

  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    return MaterialApp( // Material design tabanlı uygulama widget'ı döndürür
      title: 'Flutter Demo', // Uygulamanın başlığını belirler
      debugShowCheckedModeBanner: false, // Debug banner'ını gizler
      theme: ThemeData( // Uygulamanın genel temasını belirler
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Mor renk temasını ayarlar
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'), // Ana sayfa olarak MyHomePage'i ayarlar
    );
  }
}

class MyHomePage extends StatefulWidget { // Durumlu widget - MyHomePage sınıfını tanımlar
  const MyHomePage({super.key, required this.title}); // Constructor - title parametresi zorunlu

  final String title; // Sayfa başlığını tutan değişken

  @override // Üst sınıfın createState metodunu geçersiz kılar
  State<MyHomePage> createState() => _MyHomePageState(); // Durumlu widget'ın state'ini oluşturur
}

class _MyHomePageState extends State<MyHomePage> { // MyHomePage'in state sınıfı
  

  void _gotoBarCharts() { // Bar chart sayfasına yönlendiren fonksiyon
    Navigator.push( // Yeni sayfaya geçiş yapar
      context, // Mevcut context'i kullanır
      MaterialPageRoute(builder: (context) => const BarCharts()), // BarCharts sayfasına giden route oluşturur
    );
  }
  void _gotoCircularChart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CircularChart()),
    );
  }

  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    return Scaffold( // Temel sayfa yapısını sağlayan widget
      appBar: AppBar( // Üst çubuk (app bar) oluşturur
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // App bar'ın arka plan rengini ayarlar

        title: Text(widget.title), // App bar'ın başlığını ayarlar
      ),
      body: Center( // Sayfa içeriğini ortalar
        child: Column( // Dikey sütun layout'u oluşturur
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Elemanları eşit aralıklarla yerleştirir

          children: [ // Column'un alt widget'larını içerir
            ElevatedButton( // Yükseltilmiş buton widget'ı
              onPressed: _gotoBarCharts, // Butona basıldığında çalışacak fonksiyon
              child: const Text('Go to Bar Charts'), // Buton üzerindeki yazı
            ),
            ElevatedButton(
              onPressed: _gotoCircularChart,
              child: const Text('Go to Circular Chart'),
            ),
          ],
        ),
      ),
      
    );
  }
}
