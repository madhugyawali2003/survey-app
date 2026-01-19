import 'package:flutter/material.dart';

class Form10 extends StatefulWidget {
  const Form10({super.key});

  @override
  State<Form10> createState() => _Form10State();
}

class _Form10State extends State<Form10> {
  final int columns = 7;
  final List<List<TextEditingController>> controllers = [];
  final List<TextEditingController> totalControllers = [];
  @override
  void initState() {
    super.initState();

    for (int i = 0; i < 3; i++) {
      controllers.add(
        List.generate(columns - 1, (_) => TextEditingController())
          ..forEach((c) => c.addListener(_calculateTotals)),
      );
    }

    totalControllers.addAll(
      List.generate(columns - 1, (_) => TextEditingController()),
    );
  }

  void _calculateTotals() {
    for (int col = 0; col < columns - 1; col++) {
      int sum = 0;
      for (int row = 0; row < 3; row++) {
        sum += int.tryParse(controllers[row][col].text) ?? 0;
      }
      totalControllers[col].text = sum.toString();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "पाँच वर्ष मुनिका र ६ वर्ष देखि १८ वर्ष सम्मका बालबालिका को जन्म दर्ता गराइएको विवरण",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            border: TableBorder.all(),
            defaultColumnWidth: FixedColumnWidth(120),
            children: [
              TableRow(
                children: [
                  _tableCell("", isHeader: true),
                  _tableCell("५ वर्षमुनिका बालबालिका", isHeader: true),
                  _tableCell("", isHeader: true),
                  _tableCell("", isHeader: true),
                  _tableCell("६ देखि १८ वर्षसम्मका बालबालिका", isHeader: true),
                  _tableCell("", isHeader: true),
                  _tableCell("", isHeader: true),
                ],
              ),

              TableRow(
                children: [
                  _tableCell("लिङ्ग", isHeader: true),
                  _tableCell("जम्मा संख्या", isHeader: true),
                  _tableCell("जन्म दर्ता गराएको संख्या", isHeader: true),
                  _tableCell("जन्म दर्ता नगराएको संख्या", isHeader: true),
                  _tableCell("जम्मा संख्या", isHeader: true),
                  _tableCell("जन्म दर्ता गराएको संख्या", isHeader: true),
                  _tableCell("जन्म दर्ता नगराएको संख्या", isHeader: true),
                ],
              ),

              _dataRow("बालक"),
              _dataRow("बालिका"),
              _dataRow("तेस्रो लिङ्ग"),
              _dataRow("जम्मा", isTotalRow: true),
            ],
          ),
        ),
      ),
      bottomSheet: Padding(
        padding: EdgeInsets.only(bottom: 10, left: 20, right: 20),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 60),
              textStyle: const TextStyle(fontSize: 18),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Birth Certificate Data Saved!")),
              );
            },
            child: const Text("Save Birth Certificate Data"),
          ),
        ),
      ),
    );
  }

  TableRow _dataRow(String gender, {bool isTotalRow = false}) {
    if (isTotalRow) {
      return TableRow(
        children: [
          _tableCell(gender),
          ...totalControllers.map(
            (c) => Padding(
              padding: const EdgeInsets.all(6.0),
              child: TextField(
                controller: c,
                readOnly: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.all(8),
                ),
              ),
            ),
          ),
        ],
      );
    }

    int rowIndex = ["बालक", "बालिका", "तेस्रो लिङ्ग"].indexOf(gender);
    return TableRow(
      children: List.generate(columns, (index) {
        if (index == 0) return _tableCell(gender);
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: TextField(
            controller: controllers[rowIndex][index - 1],
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
              contentPadding: EdgeInsets.all(8),
            ),
          ),
        );
      }),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
