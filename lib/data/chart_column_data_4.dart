

import 'package:flutter/material.dart';

class ChartColumnData4 {
  final String x;
  final double low;
  final double high;
  final Color color;
  ChartColumnData4(this.x,this.low,this.high,this.color);
  
}
final List<ChartColumnData4> chartColumnData4 = [
  ChartColumnData4("Mo", 2600, 5000, Colors.red),
  ChartColumnData4("Tu", 1800, 3000, Colors.blue),
  ChartColumnData4("Wed", 1200, 2000, Colors.green),
  ChartColumnData4("Th", 1500, 2500, Colors.orange),
  ChartColumnData4("Fr", 1000, 1800, Colors.purple),
  ChartColumnData4("Sa", 2200, 3500, Colors.yellow),
  ChartColumnData4("Su", 1000, 1500, Colors.cyan),
  ChartColumnData4("Su2", 2000, 5800, Colors.red),
  ChartColumnData4("Su3", 3000, 4000, Colors.blue),
  
];
