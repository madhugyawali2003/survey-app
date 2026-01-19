import 'package:flutter/material.dart';

class Form6 extends StatefulWidget {
  const Form6({super.key});

  @override
  State<Form6> createState() => _Form6State();
}

class _Form6State extends State<Form6> {
  final List<String> rows = ["बालक", "बालिका", "तेस्रो लिङ्ग", "अन्य", "जम्मा"];
  final int rowCount = 5;

  late List<List<TextEditingController>> controllers;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(
      rowCount,
      (_) => List.generate(2, (_) => TextEditingController()),
    );
  }

  void calculateTotal() {
    int total = 0;

    for (int i = 0; i < rowCount - 1; i++) {
      total += int.tryParse(controllers[i][0].text) ?? 0;
    }
    controllers[rowCount - 1][0].text = total.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Death Survey"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.horizontal,
        child: Table(
          border: TableBorder.all(),
          defaultColumnWidth: const FixedColumnWidth(180),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                "लिङ्ग",
                "मृत्यु भएको जम्मा संख्या",
                "मृत्यु हुनुको कारण",
              ].map((h) => _tableCell(h, isHeader: true)).toList(),
            ),
            for (int i = 0; i < rowCount; i++)
              TableRow(
                children: [
                  _tableCell(rows[i]),
                  _tableInputCell(
                    controllers[i][0],
                    readOnly: i == rowCount - 1,
                    onChanged: calculateTotal,
                  ),
                  _tableInputCell(
                    controllers[i][1],
                    readOnly: i == rowCount - 1,
                    isNumber: false,
                  ),
                ],
              ),
          ],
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
                const SnackBar(content: Text("Child Death data saved!")),
              );
            },
            child: const Text("Save child Death Data"),
          ),
        ),
      ),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _tableInputCell(
    TextEditingController controller, {
    bool readOnly = false,
    bool isNumber = true,
    Function()? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        onChanged: (_) {
          if (onChanged != null) onChanged();
        },
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
          contentPadding: EdgeInsets.all(10),
        ),
      ),
    );
  }
}
