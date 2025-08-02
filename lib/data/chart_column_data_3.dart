class ChartColumnData3 { // Çoklu veri aralığı için chart veri modeli
  ChartColumnData3( // Constructor - 9 parametre alır
      this.x, this.low1, this.high1, this.low2, this.high2, this.low3, this.high3, this.low4, this.high4);
  final double low1; // Birinci veri aralığının alt değeri
  final double high1; // Birinci veri aralığının üst değeri
  final double low2; // İkinci veri aralığının alt değeri
  final double high2; // İkinci veri aralığının üst değeri
  final double low3; // Üçüncü veri aralığının alt değeri
  final double high3; // Üçüncü veri aralığının üst değeri
  final double low4; // Dördüncü veri aralığının alt değeri
  final double high4; // Dördüncü veri aralığının üst değeri
  final String x; // X ekseni kategori değeri (ülke adı)

  
}
final List<ChartColumnData3> chartColumnData3 = [ // Ülke nüfus verileri listesi
  ChartColumnData3("China", 0,0.8,0.8,1.3,1.3,1.5,1.5,1.75), // Çin'in farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("India", 0,0.6,0.6,1.2,1.2,1.4,1.4,1.65), // Hindistan'ın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("USA", 0,0.5,0.5,1.1,1.1,1.3,1.3,1.55), // ABD'nin farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Indonesia", 0,0.4,0.4,1.0,1.0,1.2,1.2,1.45), // Endonezya'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Pakistan", 0,0.3,0.3,0.9,0.9,1.1,1.1,1.35), // Pakistan'ın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Brazil", 0,0.2,0.2,0.8,0.8,1.0,1.0,1.25), // Brezilya'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Nigeria", 0,0.2,0.4,0.7,0.8,0.9,1.1,1.5), // Nijerya'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Bangladesh", 0,0.3,0.5,0.6,0.7,0.8,0.9,1.0), // Bangladeş'in farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Russia", 0,0.3,0.4,0.55,0.65,0.75,0.85,1.0), // Rusya'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Mexico", 0,0.2,0.3,0.5,0.6,0.7,0.8,0.95), // Meksika'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Japan", 0,0.5,0.7,0.9,1.11,1.25,1.35,1.55), // Japonya'nın farklı dönemlerdeki nüfus aralıkları
  ChartColumnData3("Philippines", 0,0.5,0.7,0.9,1.2,1.6,1.8,1.9), // Filipinler'in farklı dönemlerdeki nüfus aralıkları
  
];