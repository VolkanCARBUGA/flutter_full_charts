import 'package:flutter/material.dart';
import 'package:flutter_full_charts/data/chart_column_data_4.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartColumn4 extends StatefulWidget {
  const ChartColumn4({super.key});

  @override
  State<ChartColumn4> createState() => _ChartColumn4State();
}

class _ChartColumn4State extends State<ChartColumn4> {
  String selectedChips="3 d";
  List<String> chips=["24h","1 d","3 d","1 w","3 w","1 m"];
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return Card(
      color: Color.fromARGB(255, 255, 255, 255),
      surfaceTintColor: Color.fromARGB(255, 255, 255, 255),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Statistic",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Minim dolor in voluptate velit esse cillum dolore eu fugiat nulla pariatur.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: screenSize.width * 0.05),
                Container(
                  padding: EdgeInsets.all(screenSize.width * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset("assets/icons/menu2.svg"),
                ),
              ],
            ),
            SizedBox(height: screenSize.height * 0.02),
            SfCartesianChart(
              margin: EdgeInsets.symmetric(
                vertical: screenSize.height * 0.05,
                horizontal: screenSize.width * 0.05,
              ),
              borderWidth: 0,
              plotAreaBorderWidth: 0,
              primaryXAxis: CategoryAxis(isVisible: false),
              primaryYAxis: NumericAxis(
                axisLine: AxisLine(width: 0),
                majorTickLines: MajorTickLines(width: 0),
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: Colors.black,
                  dashArray: <double>[5, 5],
                ),
                numberFormat: NumberFormat.compact(),
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
                minimum: 0,
                maximum: 8000,
                interval: 2000,
              ),
              series: [
                RangeColumnSeries<ChartColumnData4, String>(
                  dataSource: chartColumnData4,
                  borderRadius: BorderRadius.circular(10),
                  width: 0.5,
                  xValueMapper: (ChartColumnData4 data, _) => data.x,
                  lowValueMapper: (ChartColumnData4 data, _) => data.low,
                  highValueMapper: (ChartColumnData4 data, _) => data.high,
                  pointColorMapper: (ChartColumnData4 data, _) => data.color,
                ),
              ],
            ),
            SizedBox(height: screenSize.height * 0.02),
            Text(
              "Year 2025",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenSize.width * 0.05,
              ),
              child: FittedBox(
                child: Wrap(
                  spacing: 14,
                  children: chips.map((category) {
                    return ChoiceChip(
                      labelStyle: TextStyle(
                        color: selectedChips.contains(category)?Colors.white:Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      selectedColor: Color(0xffe210b4),
                      backgroundColor: Colors.grey.shade200,
                      showCheckmark: false,
                      label: Text(category), 
                      selected: selectedChips.contains(category),
                      side:BorderSide(
                        color: selectedChips.contains(category)?Color(0xffe210b4):Colors.grey.shade200,
                        width: 1,
                      ) ,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      onSelected: (isSelected) {
                        setState(() {
                          if(isSelected){
                            selectedChips = category;
                          }else{
                            selectedChips = selectedChips.replaceAll(category, "");
                          }
                        });
                      },);

                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
