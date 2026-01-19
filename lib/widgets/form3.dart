import 'package:flutter/material.dart';

class Form3 extends StatefulWidget {
  const Form3({super.key});

  @override
  State<Form3> createState() => _Form3State();
}

const int diseaseCount = 7;
const int inputCols = 3;

class _Form3State extends State<Form3> {
  late List<List<TextEditingController>> controllers;
  late List<TextEditingController> totalControllers;
  DiseaseFormData collectFormData() {
    List<DiseaseRow> rows = [];

    for (int i = 0; i < diseaseCount; i++) {
      rows.add(
        DiseaseRow(
          disease: diseases[i],
          male: int.tryParse(controllers[i][0].text) ?? 0,
          female: int.tryParse(controllers[i][1].text) ?? 0,
          other: int.tryParse(controllers[i][2].text) ?? 0,
          total: int.tryParse(totalControllers[i].text) ?? 0,
        ),
      );
    }

    return DiseaseFormData(rows: rows);
  }

  @override
  void initState() {
    super.initState();

    controllers = List.generate(
      diseaseCount,
      (_) => List.generate(inputCols, (_) => TextEditingController()),
    );

    totalControllers = List.generate(
      diseaseCount,
      (_) => TextEditingController(),
    );
  }

  void calculateTotals() {
    for (int row = 0; row < diseaseCount; row++) {
      int sum = 0;

      for (int col = 0; col < inputCols; col++) {
        sum += int.tryParse(controllers[row][col].text) ?? 0;
      }

      totalControllers[row].text = sum.toString();
    }
  }

  final diseases = [
    "एचआईभी/एड्स",
    "छायारोग",
    "क्यान्सर",
    "मधुमेह",
    "मुटु रोग",
    "मृगौला रोग",
    "अन्य....",
  ];

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Disease Survey"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            SingleChildScrollView(
              child: Table(
                border: TableBorder.all(
                  borderRadius: BorderRadius.circular(10),
                ),
                defaultColumnWidth: const FixedColumnWidth(125),
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  _tableHeader(),

                  for (int i = 0; i < diseaseCount; i++)
                    TableRow(
                      children: [
                        _tableCell(diseases[i]),
                        ...List.generate(
                          inputCols,
                          (col) => _tableInputCell(controllers[i][col]),
                        ),
                        _tableInputCell(totalControllers[i], readOnly: true),
                      ],
                    ),
                ],
              ),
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
              final data = collectFormData();
              final json = data.toJson();

              print("===== FORM 3 JSON =====");
              print(json);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Disease Data Saved!")),
              );
            },

            child: const Text("Save Disease Data"),
          ),
        ),
      ),
    );
  }

  TableRow _tableHeader() {
    final headers = ["रोगको नाम", "बालक", "बालिका", "तेस्रो लिङ्ग", "जम्मा"];
    return TableRow(
      children: headers.map((h) => _tableCell(h, isHeader: true)).toList(),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _tableInputCell(
    TextEditingController controller, {
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: TextInputType.number,
        onChanged: (_) => calculateTotals(),
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
          contentPadding: EdgeInsets.all(10),
        ),
      ),
    );
  }
}

class DiseaseRow {
  final String disease;
  final int male;
  final int female;
  final int other;
  final int total;

  DiseaseRow({
    required this.disease,
    required this.male,
    required this.female,
    required this.other,
    required this.total,
  });

  Map<String, dynamic> toJson() {
    return {
      "disease": disease,
      "male": male,
      "female": female,
      "other": other,
      "total": total,
    };
  }
}

class DiseaseFormData {
  final List<DiseaseRow> rows;

  DiseaseFormData({required this.rows});

  Map<String, dynamic> toJson() {
    return {"disease_form": rows.map((e) => e.toJson()).toList()};
  }
}
