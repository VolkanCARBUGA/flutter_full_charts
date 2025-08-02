import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RadialBarChart3 extends StatelessWidget {
  const RadialBarChart3({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return Card(
      color: Color(0xffffffff),
      surfaceTintColor: Color(0xffffffff),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  "assets/icons/bar-round.svg",
                  width: screenSize.width * 0.03,
                  height: screenSize.height * 0.03,
                ),
                SizedBox(width: screenSize.width * 0.02),
                Text(
                  "Doughnut",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            Text(
              "Browser market shares at a specific website,2016",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: screenSize.height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                RadialBarLableWisget(
                  screenSize: screenSize,
                  color: Color(0xff3a0ca3),
                  text: "css",
                ),

                RadialBarLableWisget(
                  screenSize: screenSize,
                  color: Color(0xffb5179e),
                  text: "html",
                ),

                RadialBarLableWisget(
                  screenSize: screenSize,
                  color: Color(0xfff50057),
                  text: "sass",
                ),
              ],
            ),
            SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  radiusFactor: 0.65,
                  showLabels: false,
                  showTicks: false,
                  axisLineStyle: AxisLineStyle(
                    thickness: 25,

                    color: Colors.grey[400],
                  ),
                  startAngle: 270,
                  endAngle: 270,
                  annotations: [
                    GaugeAnnotation(
                      widget: Text(
                        "80%",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      angle: 270,
                      positionFactor: 0.1,
                    ),
                  ],
                ),
                RadialAxis(
                  radiusFactor: 0.80,
                  showLabels: false,
                  showTicks: false,
                  showAxisLine: false,
                  startAngle: 270,
                  endAngle: 270,
                  pointers: [
                    RangePointer(
                      value: 50,
                      color: Color(0xfff50057),
                      width: 50,
                    ),
                  ],
                ),

                RadialAxis(
                  radiusFactor: 0.68,
                  showLabels: false,
                  showTicks: false,
                  showAxisLine: false,
                  startAngle: 120,
                  endAngle: 120,
                  pointers: [
                    RangePointer(
                      value: 15,
                      color: Color(0xff3a0ca3),
                      width: 50,
                    ),
                  ],
                ),
                RadialAxis(
                  radiusFactor: 0.74,
                  showLabels: false,
                  showTicks: false,
                  showAxisLine: false,
                  startAngle: 90,
                  endAngle: 90,
                  pointers: [
                    RangePointer(
                      value: 15,
                      color: Color(0xffb5179e),
                      width: 50,
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.asset(
                    "assets/images/man.png",
                    fit: BoxFit.contain,
                    width: screenSize.width * 0.1,
                    height: screenSize.height * 0.1,
                    scale: 3,
                  ),
                ),
                SizedBox(width: screenSize.width * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Robert Fox",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "UI Designer",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: screenSize.width * 0.03),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff17acb5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Follow",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RadialBarLableWisget extends StatelessWidget {
  const RadialBarLableWisget({
    super.key,
    required this.screenSize,
    required this.color,
    required this.text,
  });

  final Size screenSize;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: screenSize.width * 0.08,
          height: screenSize.height * 0.02,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(width: screenSize.width * 0.02),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(width: screenSize.width * 0.02),
      ],
    );
  }
}
