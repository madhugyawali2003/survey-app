import 'package:flutter/material.dart';

class Form9 extends StatefulWidget {
  const Form9({super.key});

  @override
  State<Form9> createState() => _Form9State();
}

class _Form9State extends State<Form9> {
  static const int rowCount = 6;
  static const int colCount = 5;

  late List<List<TextEditingController>> controllers;
  late TextEditingController malnourishedTotalController;
  late TextEditingController nourishedTotalController;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(
      rowCount - 1,
      (_) => List.generate(colCount - 1, (_) => TextEditingController()),
    );

    malnourishedTotalController = TextEditingController();
    nourishedTotalController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Child Nutrition Table"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.horizontal,
        child: Table(
          border: TableBorder.all(),
          defaultColumnWidth: const FixedColumnWidth(140),
          children: [
            _tableHeader(),
            for (int i = 0; i < rowCount - 1; i++) _tableRow(i),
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
                const SnackBar(content: Text("weight data saved!")),
              );
            },
            child: const Text("Save Weight Data"),
          ),
        ),
      ),
    );
  }

  TableRow _tableHeader() {
    final headers = [
      "क्र.सं.",
      "उमेर (महिना)",
      "तौल (वजन)",
      "कुपोषण (कम तौल) छ",
      "पोषणयुक्त (ठिक तौल) छ",
    ];
    return TableRow(
      children: headers
          .map(
            (h) => Padding(
              padding: const EdgeInsets.all(6.0),
              child: Text(
                h,

                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          )
          .toList(),
    );
  }

  TableRow _tableRow(int rowIndex) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: Text(
            (rowIndex + 1).toString(),
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        ...List.generate(4, (colIndex) {
          return Padding(
            padding: const EdgeInsets.all(6.0),
            child: TextField(
              controller: controllers[rowIndex][colIndex],
              keyboardType: colIndex < 2
                  ? TextInputType.number
                  : TextInputType.text,

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.all(10),
              ),
            ),
          );
        }),
      ],
    );
  }
}
