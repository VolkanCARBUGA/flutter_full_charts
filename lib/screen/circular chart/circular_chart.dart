import 'package:flutter/material.dart';
import 'package:flutter_full_charts/screen/circular%20chart/radial_bar_chart.dart';
import 'package:flutter_full_charts/screen/circular%20chart/radial_bar_chart_2.dart';
import 'package:flutter_full_charts/screen/circular%20chart/radial_bar_chart_3.dart';

class CircularChart extends StatefulWidget {
  const CircularChart({super.key});

  @override
  State<CircularChart> createState() => _CircularChartState();
}

class _CircularChartState extends State<CircularChart> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Circular Chart"),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          children: [
            RadialBarChart(),
            SizedBox(height: screenSize.height * 0.02),
            RadialBarChart2(),
            SizedBox(height: screenSize.height * 0.02),
            RadialBarChart3()
           
          ],
        ),)
      ),
    );
  }
}