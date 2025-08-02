import 'package:flutter/material.dart'; // Flutter material design bileşenlerini içe aktarır
import 'package:flutter_full_charts/screen/bar%20chart/chart_column.dart'; // Birinci chart column widget'ını içe aktarır
import 'package:flutter_full_charts/screen/bar%20chart/chart_column_2.dart'; // İkinci chart column widget'ını içe aktarır
import 'package:flutter_full_charts/screen/bar%20chart/chart_column_3.dart';
import 'package:flutter_full_charts/screen/bar%20chart/chart_column_4.dart';
import 'package:flutter_full_charts/screen/bar%20chart/chart_column_5.dart'; // Üçüncü chart column widget'ını içe aktarır

class BarCharts extends StatefulWidget { // Durumlu widget - BarCharts sınıfını tanımlar
  const BarCharts({super.key}); // Constructor - üst sınıftan key parametresini alır

  @override // Üst sınıfın createState metodunu geçersiz kılar
  State<BarCharts> createState() => _BarChartsState(); // BarCharts'ın state'ini oluşturur
}

class _BarChartsState extends State<BarCharts> { // BarCharts'ın state sınıfı
  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    var screenSize = MediaQuery.of(context).size; // Ekran boyutunu alır
    return Scaffold( // Temel sayfa yapısını sağlayan widget
      appBar: AppBar( // Üst çubuk (app bar) oluşturur
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // App bar'ın arka plan rengini ayarlar
        title: const Text('Bar Charts'), // App bar'ın başlığını "Bar Charts" olarak ayarlar
      ),
      body: SingleChildScrollView( // Kaydırılabilir içerik alanı oluşturur
        child: Padding( // İçeriğin etrafına boşluk ekler
          padding: EdgeInsets.all(screenSize.width * 0.05), // Ekran genişliğinin %5'i kadar padding ekler
          child: Column( // Dikey sütun layout'u oluşturur
            mainAxisAlignment: MainAxisAlignment.end, // Elemanları sütunun altına hizalar
            children: [ // Column'un alt widget'larını içerir
             
              ChartColumn(),             // Birinci chart widget'ını ekler
              ChartColumn2(), // İkinci chart widget'ını ekler
              ChartColumn3(), // Üçüncü chart widget'ını ekler
              SizedBox(height: screenSize.height * 0.02),
              ChartColumn4(),
              SizedBox(height: screenSize.height * 0.02),
              ChartColumn5(),


            ],
          ),
        ),
      ),
    );
  }
}
