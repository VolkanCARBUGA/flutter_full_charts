import 'package:flutter/material.dart'; // Flutter material design bileşenlerini içe aktarır
import 'package:flutter_full_charts/data/chart_column_data.dart'; // Chart veri modelini içe aktarır
import 'package:syncfusion_flutter_charts/charts.dart'; // Syncfusion chart kütüphanesini içe aktarır

class ChartColumn extends StatefulWidget { // Durumlu widget - ChartColumn sınıfını tanımlar
  const ChartColumn({super.key}); // Constructor - üst sınıftan key parametresini alır

  @override // Üst sınıfın createState metodunu geçersiz kılar
  State<ChartColumn> createState() => _ChartColumnState(); // ChartColumn'ın state'ini oluşturur
}

class _ChartColumnState extends State<ChartColumn> { // ChartColumn'ın state sınıfı
  ColumnSeries<dynamic, String> buildColumnSeries({ // Column serisi oluşturan helper metod
    required BorderRadius borderRadius, // Zorunlu parametre - köşe yuvarlama değeri
    required double width, // Zorunlu parametre - kolon genişliği
    required Color color, // Zorunlu parametre - kolon rengi
    required Color borderColor, // Zorunlu parametre - kolon kenarlık rengi
    required List<dynamic> dataSource, // Zorunlu parametre - veri kaynağı listesi
    required String Function(dynamic, int) xValueMapper, // Zorunlu parametre - X değeri mapper fonksiyonu
    required num Function(dynamic, int) yValueMapper, // Zorunlu parametre - Y değeri mapper fonksiyonu
  }) {
    return ColumnSeries<dynamic, String>( // ColumnSeries nesnesini döndürür
      borderRadius: borderRadius, // Köşe yuvarlama değerini ayarlar
      width: width, // Kolon genişliğini ayarlar
      color: color, // Kolon rengini ayarlar
      borderColor: borderColor, // Kolon kenarlık rengini ayarlar
      dataSource: dataSource, // Veri kaynağını ayarlar
      xValueMapper: xValueMapper, // X değeri mapper'ını ayarlar
      yValueMapper: yValueMapper, // Y değeri mapper'ını ayarlar
    );
  }

  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    var screenSize = MediaQuery.of(context).size; // Ekran boyutunu alır
    // Dinamik veri listesi
    final List<Map<String, dynamic>> barData = [ // Chart legend için dinamik veri listesi
      {"label": "Data one", "value": 0.7, "color": Color(0xFFF72585)}, // Birinci veri - pembe renk
      {"label": "Data two", "value": 0.5, "color": Color(0xFF7209B7)}, // İkinci veri - mor renk
    ];
    return Card( // Kart widget'ı döndürür
      color: Color.fromARGB(255, 255, 255, 255), // Kartın arka plan rengini beyaz yapar
      surfaceTintColor: Color.fromARGB(255, 255, 255, 255), // Kartın yüzey rengi tonunu beyaz yapar
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), // Kartın köşelerini 10 piksel yuvarlar
      child: Padding( // Kartın içeriğine padding ekler
        padding: EdgeInsets.all(screenSize.width * 0.05), // Ekran genişliğinin %5'i kadar padding
        child: Column( // Dikey sütun layout'u oluşturur
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Elemanları eşit aralıklarla yerleştirir
          children: [ // Column'un alt widget'larını içerir
            Row( // Yatay sıra layout'u oluşturur
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Elemanları eşit aralıklarla yerleştirir
              children: [ // Row'un alt widget'larını içerir
                Column( // Dikey sütun layout'u oluşturur
                  crossAxisAlignment: CrossAxisAlignment.start, // Elemanları sola hizalar
                  children: [ // Column'un alt widget'larını içerir
                    Text( // Metin widget'ı
                      "Vertical Bar Chart", // Görüntülenecek ana başlık metni
                      style: TextStyle( // Metin stilini ayarlar
                        color: Colors.black, // Metin rengini siyah yapar
                        fontSize: 28, // Font boyutunu 28 piksel yapar
                        fontWeight: FontWeight.w700, // Font kalınlığını bold yapar
                      ),
                    ),
                    Text( // Metin widget'ı
                      "Statistics of the month", // Görüntülenecek alt başlık metni
                      style: TextStyle( // Metin stilini ayarlar
                        color: Colors.grey, // Metin rengini gri yapar
                        fontSize: 16, // Font boyutunu 16 piksel yapar
                        fontWeight: FontWeight.w400, // Font kalınlığını normal yapar
                      ),
                    ),
                  ],
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)), // Dikey üç nokta ikonu ile buton
              ],
            ),
            SizedBox(height: screenSize.height * 0.04), // Ekran yüksekliğinin %4'ü kadar boşluk
            // Dinamik barlar
            Row( // Yatay sıra layout'u oluşturur
              children: barData.map((data) { // barData listesini widget'lara dönüştürür
                return Row( // Her veri için yatay sıra oluşturur
                  children: [ // Row'un alt widget'larını içerir
                    Container( // Renkli kutu container'ı
                      width: screenSize.width * 0.15, // Ekran genişliğinin %15'i kadar genişlik
                      height: screenSize.height * 0.025, // Ekran yüksekliğinin %2.5'i kadar yükseklik
                      decoration: BoxDecoration( // Container'ın dekorasyonunu ayarlar
                        color: data["color"], // Data'dan gelen rengi kullanır
                        borderRadius: BorderRadius.circular(5), // 5 piksel köşe yuvarlama
                      ),
                    ),
                    SizedBox(width: screenSize.width * 0.01), // Ekran genişliğinin %1'i kadar boşluk
                    Text( // Metin widget'ı
                      data["label"], // Data'dan gelen label'ı gösterir
                      style: TextStyle( // Metin stilini ayarlar
                        color: Colors.black, // Metin rengini siyah yapar
                        fontSize: 16, // Font boyutunu 16 piksel yapar
                        fontWeight: FontWeight.w500, // Font kalınlığını orta yapar
                      ),
                    ),
                    SizedBox(width: screenSize.width * 0.02), // Ekran genişliğinin %2'si kadar boşluk
                  ],
                );
              }).toList(), // Map sonucunu liste haline getirir
            ),
            SizedBox(height: screenSize.height * 0.02), // Ekran yüksekliğinin %2'si kadar boşluk
            // Bar grafiği
            SfCartesianChart( // Syncfusion Cartesian chart widget'ı
              plotAreaBackgroundColor: Colors.transparent, // Çizim alanının arka plan rengini transparan yapar
              margin: EdgeInsets.all(0), // Chart'ın dış boşluğunu sıfırlar
              borderWidth: 0, // Chart'ın kenarlık kalınlığını sıfırlar
              plotAreaBorderWidth: 0, // Çizim alanının kenarlık kalınlığını sıfırlar
              enableSideBySideSeriesPlacement: false, // Serilerin yan yana yerleşimini devre dışı bırakır
              primaryXAxis: CategoryAxis( // X eksenini kategori ekseni olarak ayarlar
                axisLine: AxisLine(width: 0.5), // Eksen çizgisinin kalınlığını 0.5 yapar
                majorGridLines: MajorGridLines(width: 0), // Ana grid çizgilerini gizler
                majorTickLines: MajorTickLines(width: 0), // Ana tick çizgilerini gizler
                crossesAt: 0, // Eksenin kesişim noktasını 0'da ayarlar
              ),
              primaryYAxis: NumericAxis( // Y eksenini sayısal eksen olarak ayarlar
                isVisible: false, // Y eksenini gizler
                axisLine: AxisLine(width: 0.5), // Eksen çizgisinin kalınlığını 0.5 yapar
                majorGridLines: MajorGridLines(width: 0), // Ana grid çizgilerini gizler
                majorTickLines: MajorTickLines(width: 0), // Ana tick çizgilerini gizler
                crossesAt: 0, // Eksenin kesişim noktasını 0'da ayarlar
                minimum: -1, // Y ekseninin minimum değerini -1 yapar
                maximum: 2, // Y ekseninin maksimum değerini 2 yapar
                interval: 0.5, // Y ekseninin aralığını 0.5 yapar
              ),
              series: <CartesianSeries>[ // Chart serilerini içeren liste
                buildColumnSeries( // İlk kolon serisini oluşturur
                  borderRadius: BorderRadius.only( // Sadece belirli köşeleri yuvarlar
                    bottomLeft: Radius.circular(50), // Sol alt köşeyi 50 piksel yuvarlar
                    bottomRight: Radius.circular(50), // Sağ alt köşeyi 50 piksel yuvarlar
                  ),
                  width: 0.5, // Kolon genişliğini 0.5 yapar
                  color: Color(0xFF7209B7), // Kolon rengini mor yapar
                  borderColor: Colors.transparent, // Kolon kenarlık rengini transparan yapar
                  dataSource: chartColumnData, // Veri kaynağı olarak chartColumnData'yı kullanır
                  xValueMapper: (data, index) => data.x, // X değeri için data.x'i kullanır
                  yValueMapper: (data, index) => data.y, // Y değeri için data.y'yi kullanır
                ),
                buildColumnSeries( // İkinci kolon serisini oluşturur
                  borderRadius: BorderRadius.only( // Sadece belirli köşeleri yuvarlar
                    topLeft: Radius.circular(50), // Sol üst köşeyi 50 piksel yuvarlar
                    topRight: Radius.circular(50), // Sağ üst köşeyi 50 piksel yuvarlar
                  ),
                  width: 0.5, // Kolon genişliğini 0.5 yapar
                  color: Color(0xFFF72585), // Kolon rengini pembe yapar
                  borderColor: Colors.transparent, // Kolon kenarlık rengini transparan yapar
                  dataSource: chartColumnData, // Veri kaynağı olarak chartColumnData'yı kullanır
                  xValueMapper: (data, index) => data.x, // X değeri için data.x'i kullanır
                  yValueMapper: (data, index) => data.y1, // Y değeri için data.y1'i kullanır
                ),
              ],

              borderColor: Colors.transparent, // Chart'ın kenarlık rengini transparan yapar
            ),
          ],
        ),
      ),
    );
  }
}
