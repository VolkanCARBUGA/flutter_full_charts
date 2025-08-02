import 'package:flutter/material.dart'; // Flutter material design bileşenlerini içe aktarır
import 'package:flutter_full_charts/data/chart_column_data_3.dart'; // İkinci chart veri modelini içe aktarır
import 'package:flutter_svg/svg.dart'; // SVG dosyalarını görüntülemek için flutter_svg paketini içe aktarır
import 'package:syncfusion_flutter_charts/charts.dart'; // Syncfusion chart kütüphanesini içe aktarır

class ChartColumn3 extends StatefulWidget { // Durumlu widget - ChartColumn3 sınıfını tanımlar
  const ChartColumn3({super.key}); // Constructor - üst sınıftan key parametresini alır

  @override // Üst sınıfın createState metodunu geçersiz kılar
  State<ChartColumn3> createState() => _ChartColumn3State(); // ChartColumn3'ün state'ini oluşturur
}

class _ChartColumn3State extends State<ChartColumn3> { // ChartColumn3'ün state sınıfı
  // Seri renkleri - tek bir yerde tanımlanıp tekrar kullanılabilir
  final List<Color> seriesColors = [ // Chart serilerinde kullanılacak renk listesi
    Color(0xfff72585), // Pembe // İlk serinin rengi - pembe
    Color(0xff7209b7), // Mor // İkinci serinin rengi - mor
    Color(0xff0a9396), // Deniz yeşili // Üçüncü serinin rengi - deniz yeşili
    Color(0xffee9b00), // Turuncu // Dördüncü serinin rengi - turuncu
  ];

  // RangeColumnSeries oluşturan helper method - tekrar kullanılabilir
  // trackColor, trackBorderWidth ve trackBorderColor parametreleri opsiyonel yapıldı
  // Bazı serilerde bu parametreleri kullanmak istemediğinizde null geçebilirsiniz
  RangeColumnSeries<ChartColumnData3, String> _buildRangeColumnSeries( // Range column serisi oluşturan helper metod
    int seriesIndex, // Seri indeksi - hangi serinin oluşturulacağını belirler
    Color seriesColor, // Seri rengi - serinin ana rengi
    bool? isTrackVisible, // Track görünürlüğü - opsiyonel parametre
    double? trackBorderWidth, // Opsiyonel - null geçilebilir // Track kenarlık kalınlığı - opsiyonel
    Color? trackColor,        // Opsiyonel - null geçilebilir // Track rengi - opsiyonel
  ) {
    return RangeColumnSeries<ChartColumnData3, String>( // RangeColumnSeries nesnesini döndürür
      dataSource: chartColumnData3, // Veri kaynağı olarak chartColumnData3'ü kullanır
      xValueMapper: (ChartColumnData3 data, _) => data.x, // X değeri için data.x'i kullanır
      lowValueMapper: (ChartColumnData3 data, _) { // Alt değer mapper fonksiyonu
        // Seri indeksine göre doğru low değerini döndür
        switch (seriesIndex) { // Seri indeksine göre switch case
          case 0: return data.low1; // İlk seri için low1 değerini döndür
          case 1: return data.low2; // İkinci seri için low2 değerini döndür
          case 2: return data.low3; // Üçüncü seri için low3 değerini döndür
          case 3: return data.low4; // Dördüncü seri için low4 değerini döndür
          default: return data.low1; // Varsayılan olarak low1 değerini döndür
        }
      },
      highValueMapper: (ChartColumnData3 data, _) { // Üst değer mapper fonksiyonu
        // Seri indeksine göre doğru high değerini döndür
        switch (seriesIndex) { // Seri indeksine göre switch case
          case 0: return data.high1; // İlk seri için high1 değerini döndür
          case 1: return data.high2; // İkinci seri için high2 değerini döndür
          case 2: return data.high3; // Üçüncü seri için high3 değerini döndür
          case 3: return data.high4; // Dördüncü seri için high4 değerini döndür
          default: return data.high1; // Varsayılan olarak high1 değerini döndür
        }
      },
      width: 0.5, // Kolon genişliğini 0.5 yapar
      color: seriesColor, // Serinin rengini ayarlar
      // trackColor null ise transparent kullanılır
      trackColor: trackColor ?? Colors.transparent, // Track rengini ayarlar, null ise transparan
      // trackBorderWidth null ise 0 değeri kullanılır (kenarlık yok)
      trackBorderWidth: trackBorderWidth ?? 0, // Track kenarlık kalınlığını ayarlar, null ise 0
      // trackBorderColor sabit transparent olarak ayarlandı
      trackBorderColor: Colors.transparent, // Track kenarlık rengini transparan yapar
      isTrackVisible: isTrackVisible ?? false, // Track görünürlüğünü ayarlar, null ise false
      borderRadius: BorderRadius.circular(10), // Köşeleri 10 piksel yuvarlar
    );
  }

  @override // Üst sınıfın build metodunu geçersiz kılar
  Widget build(BuildContext context) { // Widget'ın nasıl görüneceğini belirleyen metod
    var screenSize = MediaQuery.of(context).size; // Ekran boyutunu alır
    return Card( // Kart widget'ı döndürür
      color: Color.fromARGB(255, 255, 255, 255), // Kartın arka plan rengini beyaz yapar
      surfaceTintColor: Color.fromARGB(255, 255, 255, 255), // Kartın yüzey rengi tonunu beyaz yapar
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), // Kartın köşelerini 10 piksel yuvarlar
      child: Padding( // Kartın içeriğine padding ekler
        padding: EdgeInsets.all(10), // Her yöne 10 piksel padding ekler
        child: Column( // Dikey sütun layout'u oluşturur
          crossAxisAlignment: CrossAxisAlignment.center, // Elemanları sola hizalar
          children: [ // Column'un alt widget'larını içerir
            Row( // Yatay sıra layout'u oluşturur
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Elemanları iki uca dağıtır
              children: [ // Row'un alt widget'larını içerir
                Text( // Metin widget'ı
                  "Population", // Görüntülenecek başlık metni
                  style: TextStyle( // Metin stilini ayarlar
                    color: Colors.black54, // Metin rengini koyu gri yapar
                    fontSize: 28, // Font boyutunu 28 piksel yapar
                    fontWeight: FontWeight.bold, // Font kalınlığını bold yapar
                  ),
                ),
                SvgPicture.asset( // SVG resim widget'ı
                  'assets/icons/menu.svg', // SVG dosyasının yolu
                  width: screenSize.width * 0.08, // Genişliği ekran genişliğinin %8'i
                  height: screenSize.width * 0.08, // Yüksekliği ekran genişliğinin %8'i
                ),
              ],
            ),
            SizedBox(height: screenSize.height * 0.02), // Ekran yüksekliğinin %2'si kadar boşluk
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
              // Dinamik seri oluşturma - temiz ve tekrar kullanılabilir kod
              // Bazı serilerde track parametrelerini kullanmak istemiyorsanız null geçebilirsiniz
              series: [ // Chart serilerini içeren liste
                // Track visible olan seri - kenarlık genişliği ve rengi belirlendi
                _buildRangeColumnSeries(0, seriesColors[0], true, 1.5, Color(0xfff72585).withOpacity(0.2)), // İlk seri - pembe, track görünür
                // Track visible olmayan seri - trackBorderWidth null geçildi (0 olacak)
                _buildRangeColumnSeries(1, seriesColors[1], false, null, Color(0xff7209b7).withOpacity(0.2)), // İkinci seri - mor, track gizli
                // Track visible olan seri - kenarlık genişliği ve rengi belirlendi
                _buildRangeColumnSeries(2, seriesColors[2], true, 1.5, Color(0xff0a9396).withOpacity(0.2)), // Üçüncü seri - deniz yeşili, track görünür
                // Track visible olmayan seri - kenarlık yok, transparent renk
                _buildRangeColumnSeries(3, seriesColors[3], false, 0, Color(0xffee9b00).withOpacity(0.2)), // Dördüncü seri - turuncu, track gizli
              ]
            ),
            SizedBox(height: screenSize.height * 0.02),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // Elemanları iki uca dağıtır
                children: [
                   PopulationContainer(screenSize: screenSize, color: seriesColors[0], title: "2010"), // Çin nüfus verisi
              PopulationContainer(screenSize: screenSize, color: seriesColors[1], title: "2011"), // Hindistan nüfus verisi
              PopulationContainer(screenSize: screenSize, color: seriesColors[2], title: "2012"), // ABD nüfus verisi
              PopulationContainer(screenSize: screenSize, color: seriesColors[3], title: "2013"), // Brazilya nüfus verisi
                ],
              ),
            ),
           
          ],
        ),
      ),
    );
  }
}

class PopulationContainer extends StatelessWidget {
  const PopulationContainer({
    super.key,
    required this.screenSize,
    required this.color,
    required this.title,
  });

  final Size screenSize;
  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      
      children: [
        Container(
          width: screenSize.width * 0.05,
          height: screenSize.height * 0.02,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        SizedBox(width: screenSize.width * 0.02),
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: screenSize.width * 0.02),
      ],
    );
  }
}
