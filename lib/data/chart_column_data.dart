class ChartColumnData{ // Chart kolonları için veri modeli sınıfı
  String x; // X ekseni değeri (kategori/gün adı)
  double y; // Y ekseni değeri (negatif veri)
  double y1; // İkinci Y ekseni değeri (pozitif veri)
  ChartColumnData(this.x, this.y, this.y1); // Constructor - x, y, y1 parametrelerini alır
  
}
final List<ChartColumnData> chartColumnData = [ // İlk chart için veri listesi
  ChartColumnData("Mo", -0.3, 1.7), // Pazartesi verisi - negatif: -0.3, pozitif: 1.7
  ChartColumnData("Tu", -0.5, 0.6), // Salı verisi - negatif: -0.5, pozitif: 0.6
  ChartColumnData("Wed", -0.4, 0.7), // Çarşamba verisi - negatif: -0.4, pozitif: 0.7
  ChartColumnData("Th", -0.45, 0.8), // Perşembe verisi - negatif: -0.45, pozitif: 0.8
  ChartColumnData("Fr", -0.9, 0.9), // Cuma verisi - negatif: -0.9, pozitif: 0.9
  ChartColumnData("Sa", -0.6, 1.0), // Cumartesi verisi - negatif: -0.6, pozitif: 1.0
  ChartColumnData("Su", -0.4, 1.1), // Pazar verisi - negatif: -0.4, pozitif: 1.1
];
final List<ChartColumnData> chartColumnData2 = [ // İkinci chart için veri listesi
  ChartColumnData("Mo", 2, 1.5), // Pazartesi verisi - sabit değer: 2, değişken: 1.5
  ChartColumnData("Tu", 2, 1.2), // Salı verisi - sabit değer: 2, değişken: 1.2
  ChartColumnData("Wed", 2, 1.3), // Çarşamba verisi - sabit değer: 2, değişken: 1.3
  ChartColumnData("Th", 2, 1.4), // Perşembe verisi - sabit değer: 2, değişken: 1.4
  ChartColumnData("Fr", 2, 1.6), // Cuma verisi - sabit değer: 2, değişken: 1.6
  ChartColumnData("Sa", 2, 1.8), // Cumartesi verisi - sabit değer: 2, değişken: 1.8
  ChartColumnData("Su", 2, 0.9), // Pazar verisi - sabit değer: 2, değişken: 0.9
];
