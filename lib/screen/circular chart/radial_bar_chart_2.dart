import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RadialBarChart2 extends StatelessWidget {
  const RadialBarChart2({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    final Map<String, Color> _labels = {
      "Documents": Color(0xff3a0ca3),
      "Videos": Color(0xffb5179e),
      "Photos": Color(0xff17acb5),
      "Music": Color(0xff45f37c),
    };
    return Card(
      color: Color.fromARGB(255, 255, 255, 255),
      surfaceTintColor: Color.fromARGB(255, 255, 255, 255),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: screenSize.height * 0.5,
                    child: SfRadialGauge(
                      axes: [
                        // En dış bar - %80 değeri ile
                        RadialAxis(
                          pointers: [
                            RangePointer(
                              value: 20,
                              cornerStyle: CornerStyle.bothCurve,
                              color: Color(0xffb5179e),
                              width: 30,
                            ),
                          ],
                          axisLineStyle: AxisLineStyle(thickness: 30),
                          startAngle: 130,
                          endAngle: 130,
                          showLabels: false,
                          showTicks: false,

                          annotations: [
                            GaugeAnnotation(
                              widget: Text(
                                "80%",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // İkinci bar - %65 değeri ile
                        RadialAxis(
                          pointers: [
                            RangePointer(
                              value: 20,
                              cornerStyle: CornerStyle.bothCurve,
                              color: Color(0xff17acb5),
                              width: 30,
                            ),
                          ],
                          axisLineStyle: AxisLineStyle(thickness: 20),
                          startAngle: 10,
                          endAngle: 10,
                          showLabels: false,
                          showTicks: false,
                          showAxisLine: false,
                        ),
                        // Üçüncü bar - %45 değeri ile
                        RadialAxis(
                          pointers: [
                            RangePointer(
                              value: 20,
                              cornerStyle: CornerStyle.bothCurve,
                              color: Color(0xff3f37c9),
                              width: 30,
                            ),
                          ],
                          axisLineStyle: AxisLineStyle(thickness: 20),
                          startAngle: 40,
                          endAngle: 40,
                          showLabels: false,
                          showTicks: false,
                          showAxisLine: false,
                        ),
                        // En iç bar - %30 değeri ile
                        RadialAxis(
                          pointers: [
                            RangePointer(
                              value: 20,
                              cornerStyle: CornerStyle.bothCurve,
                              color: Color(0xff45f37c),
                              width: 30,
                            ),
                          ],
                          axisLineStyle: AxisLineStyle(thickness: 20),
                          startAngle: 70,
                          endAngle: 70,
                          showLabels: false,
                          showTicks: false,
                          showAxisLine: false,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: screenSize.width * 0.05),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    4,
                    (index) => labelsChart(
                      _labels.keys.elementAt(index),
                      _labels.values.elementAt(index),
                      screenSize,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenSize.height * 0.02),
            Text(
              "Storage of your device",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
            ),
            SizedBox(height: screenSize.height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Used Storage",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: screenSize.height * 0.001),
                    Row(
                      children: [
                        ColorContainer(screenSize: screenSize),
                        Text(
                          " 2.5 GB",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Expanded(child: SizedBox()),
                Container(
                  padding: EdgeInsets.all(screenSize.width * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.settings,
                    color: Colors.black,
                    size: screenSize.width * 0.05,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget labelsChart(String label, Color color, Size size) {
    return Row(
      children: [
        Container(
          height: size.height * 0.02,
          width: size.width * 0.05,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(5),
            color: color,
          ),
        ),
        SizedBox(width: size.width * 0.02),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}

class ColorContainer extends StatelessWidget {
  const ColorContainer({super.key, required this.screenSize});

  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenSize.width * 0.1,
      child: Stack(
        children: [
          Container(
            height: screenSize.height * 0.05,
            width: screenSize.width * 0.05,
            decoration: BoxDecoration(
              color: Color(0xff3a0ca3),
              shape: BoxShape.circle,
            ),
          ),
          Positioned(
            left: screenSize.width * 0.015,
            child: Container(
              height: screenSize.height * 0.05,
              width: screenSize.width * 0.05,
              decoration: BoxDecoration(
                color: Color(0xffb5179e),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: screenSize.width * 0.03,
            child: Container(
              height: screenSize.height * 0.05,
              width: screenSize.width * 0.05,
              decoration: BoxDecoration(
                color: Color(0xff17acb5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: screenSize.width * 0.045,
            child: Container(
              height: screenSize.height * 0.05,
              width: screenSize.width * 0.05,
              decoration: BoxDecoration(
                color: Color(0xff45f37c),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
