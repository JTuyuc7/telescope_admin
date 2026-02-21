
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ReportPage extends StatefulWidget {
  static const String routeName = 'report';

  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {

  List<PieChartSectionData> generateSections() {
    // Implement logic to generate sections based on your data
    return List.generate(4, (index) => PieChartSectionData(
      value: (index + 1) * 20.0,
      title: '${(index + 1) * 20}%',
      showTitle: true,
      radius: 70,
      titleStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
      color: Colors.primaries[index % Colors.primaries.length],
    ));
  }

  LineChart buildLineChart() {
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: 10,
        minY: 0,
        maxY: 6,
        lineBarsData: [
          LineChartBarData(
            color: Colors.blue,
            spots: [
              FlSpot(0, 1),
              FlSpot(1, 3),
              FlSpot(2, 2),
              FlSpot(3, 5),
              FlSpot(4, 6),
            ],
            isCurved: true,
            // colors: [Colors.blue],
            barWidth: 3,
            dotData: FlDotData(show: false),
          ),
        ],
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
        ),
        gridData: FlGridData(show: true),
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report')),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: generateSections()
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 250,
              child: buildLineChart()
            )
          ],
        ),
      ),
    );
  }
}
