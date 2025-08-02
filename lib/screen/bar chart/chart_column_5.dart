import 'package:flutter/material.dart';
import 'package:flutter_full_charts/data/chart_column_data_5.dart';
import 'package:flutter_full_charts/widgets/label_name_widget.dart';
import 'package:flutter_svg/svg.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartColumn5 extends StatefulWidget {
  const ChartColumn5({super.key});

  @override
  State<ChartColumn5> createState() => _ChartColumn5State();
}

class _ChartColumn5State extends State<ChartColumn5> {
  String selectedChips = "Dec";
  List<String> chips = ["Nov", "Dec", "Jan", "Feb", "Mar", "Apr"];
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return Card(
      color: Color(0xffF5F5F5),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: screenSize.width * 0.05,
              vertical: screenSize.height * 0.02,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        children: [
                          Text(
                            "Stacked column chart",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: screenSize.width * 0.05),
                    Expanded(
                      flex: 2,
                      child: Image.asset(
                        fit: BoxFit.contain,
                        "assets/images/chart.png",
                        height: screenSize.height * 0.1,
                        width: screenSize.width * 0.1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenSize.height * 0.02),
                FittedBox(
                  child: Wrap(
                    spacing: 10,
                    children: chips.map((e) {
                      return ChoiceChip(
                        labelStyle: TextStyle(
                          fontSize: selectedChips.contains(e) ? 14 : 12,
                          fontWeight: FontWeight.w400,
                          color: selectedChips.contains(e)
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                        selectedColor: Colors.green.shade900,
                        label: Text(e),
                        selected: selectedChips.contains(e),
                        side: BorderSide(
                          color: selectedChips.contains(e)
                              ? Colors.black
                              : Colors.grey.shade200,
                          width: 1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onSelected: (isSelected) {
                          setState(() {
                            selectedChips = isSelected ? e : "";
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                SfCartesianChart(
                  borderWidth: 0,
                  plotAreaBorderWidth: 0,
                  primaryYAxis: NumericAxis(
                    isVisible: false,
                    minimum: 0,
                    maximum: 5,
                    interval: 0.5,
                  ),
                  primaryXAxis: CategoryAxis(isVisible: false),
                  series: [
                    ColumnSeries<ChartColumnData5, String>(
                      color: Colors.red.shade900,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      width: 0.5,
                      dataSource: chartColumnData5,
                      xValueMapper: (ChartColumnData5 data, _) => data.x,
                      yValueMapper: (ChartColumnData5 data, _) => data.y,
                    ),
                    ColumnSeries<ChartColumnData5, String>(
                      color: Colors.green.shade900,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      width: 0.5,
                      dataSource: chartColumnData5,
                      xValueMapper: (ChartColumnData5 data, _) => data.x,
                      yValueMapper: (ChartColumnData5 data, _) => data.y1,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    LableNameWidget(
                      screenSize: screenSize,
                      lableName: "Apple",
                      color: Colors.green.shade900,
                    ),
                    LableNameWidget(
                      screenSize: screenSize,
                      lableName: "Mac",
                      color: Colors.red.shade900,
                    ),
                  ],
                ),
                SizedBox(height: screenSize.height * 0.02),
                Text(
                  "Minim dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: screenSize.height * 0.02),
                Container(
                  padding: EdgeInsets.all(screenSize.width * 0.05),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(screenSize.width * 0.05),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 3,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            "assets/images/man.png",
                            fit: BoxFit.contain,
                            scale: 3,
                            height: screenSize.height * 0.1,
                            width: screenSize.width * 0.1,
                          ),
                        ),
                      ),
                      SizedBox(width: screenSize.width * 0.05),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Jerome Bell",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "Marketing Coordinator",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: screenSize.width * 0.05),
                      SvgPicture.asset(
                        "assets/icons/message.svg",
                        height: screenSize.height * 0.03,
                        width: screenSize.width * 0.03,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
