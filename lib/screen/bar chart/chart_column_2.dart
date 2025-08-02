import 'package:flutter/material.dart'; // Flutter material design bileşenlerini içe aktarır
import 'package:flutter_full_charts/data/chart_column_data.dart'; // Chart veri modelini içe aktarır
import 'package:syncfusion_flutter_charts/charts.dart'; // Syncfusion chart kütüphanesini içe aktarır

class ChartColumn2 extends StatefulWidget { // Durumlu widget - ChartColumn2 sınıfını tanımlar
  const ChartColumn2({super.key}); // Constructor - üst sınıftan key parametresini alır

  @override // Üst sınıfın createState metodunu geçersiz kılar
  State<ChartColumn2> createState() => _ChartColumn2State(); // ChartColumn2'ın state'ini oluşturur
}

class _ChartColumn2State extends State<ChartColumn2> { // ChartColumn2'ın state sınıfı
  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    var screenSize = MediaQuery.of(context).size; // Ekran boyutunu alır
    return Card( // Kart widget'ı döndürür
      color: Color.fromARGB(255, 255, 255, 255), // Kartın arka plan rengini beyaz yapar
      surfaceTintColor: Color.fromARGB(255, 255, 255, 255), // Kartın yüzey rengi tonunu beyaz yapar
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), // Kartın köşelerini 10 piksel yuvarlar
      child: Padding( // Kartın içeriğine padding ekler
        padding: EdgeInsets.all(screenSize.width * 0.05), // Ekran genişliğinin %5'i kadar padding
        child: Column( // Dikey sütun layout'u oluşturur
          crossAxisAlignment: CrossAxisAlignment.start, // Elemanları sola hizalar
          children: [ // Column'un alt widget'larını içerir
            Row( // Yatay sıra layout'u oluşturur
              children: [ // Row'un alt widget'larını içerir
                Text( // Metin widget'ı
                  "854", // Görüntülenecek sayı metni
                  style: TextStyle( // Metin stilini ayarlar
                    color: Colors.black, // Metin rengini siyah yapar
                    fontSize: 28, // Font boyutunu 28 piksel yapar
                    fontWeight: FontWeight.w700, // Font kalınlığını bold yapar
                  ),
                ),
                SizedBox(width: screenSize.width * 0.02), // Ekran genişliğinin %2'si kadar boşluk
                Icon(Icons.arrow_upward, color: Color(0xff0a9396)), // Yukarı ok ikonu - deniz yeşili renk

                Text( // Metin widget'ı
                  "25 upwards", // Görüntülenecek artış metni
                  style: TextStyle( // Metin stilini ayarlar
                    color: Color(0xff0a9396), // Metin rengini deniz yeşili yapar
                    fontSize: 16, // Font boyutunu 16 piksel yapar
                    fontWeight: FontWeight.w400, // Font kalınlığını normal yapar
                  ),
                ),
                Expanded(child: SizedBox()), // Kalan alanı kaplamak için genişleyen boş alan
                IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)), // Dikey üç nokta ikonu ile buton
              ],
            ),
            SfCartesianChart( // Syncfusion Cartesian chart widget'ı
              plotAreaBackgroundColor: Colors.transparent, // Çizim alanının arka plan rengini transparan yapar
              margin: EdgeInsets.symmetric(vertical: screenSize.height * 0.02), // Dikey olarak ekran yüksekliğinin %2'si kadar margin
              borderColor: Colors.transparent, // Chart'ın kenarlık rengini transparan yapar
              borderWidth: 0, // Chart'ın kenarlık kalınlığını sıfırlar
              plotAreaBorderWidth: 0, // Çizim alanının kenarlık kalınlığını sıfırlar
              enableSideBySideSeriesPlacement: false, // Serilerin yan yana yerleşimini devre dışı bırakır
              primaryXAxis: CategoryAxis(isVisible: false), // X eksenini gizler (kategori ekseni)
              primaryYAxis: NumericAxis( // Y eksenini sayısal eksen olarak ayarlar
                isVisible: false, // Y eksenini gizler
                minimum: 0, // Y ekseninin minimum değerini 0 yapar
                maximum: 2, // Y ekseninin maksimum değerini 2 yapar
                interval: 0.5, // Y ekseninin aralığını 0.5 yapar
              ),
              series: <CartesianSeries>[ // Chart serilerini içeren liste
                ColumnSeries<ChartColumnData, String>( // İlk kolon serisi
                  borderRadius: BorderRadius.circular(20), // Köşeleri 20 piksel yuvarlar
                  width: 0.5, // Kolon genişliğini 0.5 yapar
                  color: Color(0xffe9edf7), // Kolon rengini açık mavi yapar
                  dataSource: chartColumnData2, // Veri kaynağı olarak chartColumnData2'yi kullanır
                  xValueMapper: (ChartColumnData data, _) => data.x, // X değeri için data.x'i kullanır
                  yValueMapper: (ChartColumnData data, _) => data.y, // Y değeri için data.y'yi kullanır
                  name: 'Data', // Serinin adını 'Data' olarak ayarlar
                  
                 
                ),
                ColumnSeries<ChartColumnData, String>( // İkinci kolon serisi
                  borderRadius: BorderRadius.circular(20), // Köşeleri 20 piksel yuvarlar
                 
                  dataSource: chartColumnData2, // Veri kaynağı olarak chartColumnData2'yi kullanır
                  xValueMapper: (ChartColumnData data, _) => data.x, // X değeri için data.x'i kullanır
                  yValueMapper: (ChartColumnData data, _) => data.y1, // Y değeri için data.y1'i kullanır
                  name: 'Data 2', // Serinin adını 'Data 2' olarak ayarlar
                  color: Color(0xff0a9396), // Kolon rengini deniz yeşili yapar
                  width: 0.5, // Kolon genişliğini 0.5 yapar
                ),
              ],
            ),
            SizedBox(height: screenSize.height * 0.02), // Ekran yüksekliğinin %2'si kadar boşluk
            // Ek bilgi metni
            Text( // Metin widget'ı
              "Vertical Bar", // Görüntülenecek başlık metni
              style: TextStyle( // Metin stilini ayarlar
                color: Colors.black54, // Metin rengini koyu gri yapar
                fontSize: 20, // Font boyutunu 20 piksel yapar
                fontWeight: FontWeight.w900, // Font kalınlığını çok bold yapar
              ),
              textAlign: TextAlign.justify, // Metni iki yana yaslar
            ),
          ],
        ),
      ),
    );
  }
}
