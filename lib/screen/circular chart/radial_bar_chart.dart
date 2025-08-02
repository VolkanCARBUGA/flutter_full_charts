import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RadialBarChart extends StatelessWidget {
  const RadialBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return Card(
      color: Color(0xffF5F5F5),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: screenSize.width * 0.1,
                  height: screenSize.height * 0.1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset(
                      "assets/images/man.png",
                      fit: BoxFit.contain,
                      scale: 3,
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
                          fontWeight: FontWeight.w400,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Text(
                        "34.56",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                      ),

                      Image.asset(
                        "assets/images/chart.png",
                        height: screenSize.height * 0.1,
                        width: screenSize.width * 0.1,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Text(
              "January 2025",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                SvgPicture.asset("assets/icons/bar-round.svg"),

                Text(
                  "Browser market shares",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: screenSize.width * 0.05),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenSize.width * 0.05,
              ),
              child: SfRadialGauge(
                axes: [
                  RadialAxis(
                    radiusFactor: 0.5,
                    pointers: [
                      RangePointer(
                        value: 80,

                        cornerStyle: CornerStyle.bothCurve,
                        color: Colors.blue,
                      ),
                    ],
                    interval: 5,
                    startAngle: 5,
                    endAngle: 355,
                    showTicks: false,
                    showLabels: false,
                    annotations: [
                      GaugeAnnotation(
                        widget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "80%",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "Browser",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                        positionFactor: 0.1,
                        angle: 270,
                      ),
                    ],
                  ),
                  RadialAxis(
                    radiusFactor: 0.6,
                    pointers: [
                      RangePointer(
                        value: 80,
                        cornerStyle: CornerStyle.bothCurve,
                        color: Color(0xff17acb5),
                      ),
                    ],
                    interval: 5,
                    startAngle: 20,
                    endAngle: 20,
                    showTicks: false,
                    showLabels: false,
                  ),
                  RadialAxis(
                    radiusFactor: 0.7,
                    pointers: [
                      RangePointer(
                        value: 60,
                        cornerStyle: CornerStyle.bothCurve,
                        color: Color(0xff3f37c9),
                      ),
                    ],
                    interval: 5,
                    startAngle: 5,
                    endAngle: 5,
                    showTicks: false,
                    showLabels: false,
                  ),
                  RadialAxis(
                    radiusFactor: 0.8,
                    pointers: [
                      RangePointer(
                        value: 40,
                        cornerStyle: CornerStyle.bothCurve,
                        color: Color(0xff45f37c),
                      ),
                    ],
                    interval: 5,
                    startAngle: 5,
                    endAngle: 5,
                    showTicks: false,
                    showLabels: false,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  
                  backgroundColor: Color(0xff17acb5),
                  elevation: 0,
                  
                  padding: EdgeInsets.symmetric(
                    horizontal: screenSize.width * 0.05,
                    vertical: screenSize.height * 0.02,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Another action".toUpperCase(),
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
