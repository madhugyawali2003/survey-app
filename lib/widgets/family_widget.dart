import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FamilyWidget extends StatefulWidget {
  const FamilyWidget({super.key});

  @override
  State<FamilyWidget> createState() => _FamilyWidgetState();
}

class FamilyRowData {
  List<int> male;
  List<int> female;
  List<int> other;
  List<int> total;

  FamilyRowData({
    required this.male,
    required this.female,
    required this.other,
    required this.total,
  });

  Map<String, dynamic> toJson() => {
    'male': male,
    'female': female,
    'other': other,
    'total': total,
  };

  factory FamilyRowData.fromJson(Map<String, dynamic> json) => FamilyRowData(
    male: List<int>.from(json['male']),
    female: List<int>.from(json['female']),
    other: List<int>.from(json['other']),
    total: List<int>.from(json['total']),
  );
}

class _FamilyWidgetState extends State<FamilyWidget> {
  final maleControllers = List.generate(7, (_) => TextEditingController());
  final femaleControllers = List.generate(7, (_) => TextEditingController());
  final otherControllers = List.generate(7, (_) => TextEditingController());
  final totalControllers = List.generate(7, (_) => TextEditingController());

  void calculateTotals() {
    for (int col = 0; col < 7; col++) {
      int sum = 0;
      sum += int.tryParse(maleControllers[col].text) ?? 0;
      sum += int.tryParse(femaleControllers[col].text) ?? 0;
      sum += int.tryParse(otherControllers[col].text) ?? 0;
      totalControllers[col].text = sum.toString();
    }
  }

  Future<void> saveFamilyData() async {
    final prefs = await SharedPreferences.getInstance();

    FamilyRowData data = FamilyRowData(
      male: maleControllers.map((c) => int.tryParse(c.text) ?? 0).toList(),
      female: femaleControllers.map((c) => int.tryParse(c.text) ?? 0).toList(),
      other: otherControllers.map((c) => int.tryParse(c.text) ?? 0).toList(),
      total: totalControllers.map((c) => int.tryParse(c.text) ?? 0).toList(),
    );

    await prefs.setString('family_form', jsonEncode(data.toJson()));

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Family data saved!")));
  }

  Future<void> loadFamilyData() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('family_form');
    if (jsonString != null) {
      FamilyRowData data = FamilyRowData.fromJson(jsonDecode(jsonString));
      for (int i = 0; i < 7; i++) {
        maleControllers[i].text = data.male[i].toString();
        femaleControllers[i].text = data.female[i].toString();
        otherControllers[i].text = data.other[i].toString();
        totalControllers[i].text = data.total[i].toString();
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Family Survey"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            SingleChildScrollView(
              child: Table(
                border: TableBorder.all(),
                defaultColumnWidth: const FixedColumnWidth(120),
                children: [
                  _tableHeader(),
                  _tableRow("बालक", maleControllers),
                  _tableRow("बालिका", femaleControllers),
                  _tableRow("तेस्रो लिङ्ग", otherControllers),
                  _tableRow("Total", totalControllers, readOnly: true),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: EdgeInsets.only(bottom: 5, left: 20, right: 20),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              textStyle: const TextStyle(fontSize: 18),
            ),
            onPressed: saveFamilyData,
            child: const Text("Save Family Data"),
          ),
        ),
      ),
    );
  }

  TableRow _tableHeader() {
    final headers = [
      "लिङ्ग",
      "जन्म संख्या",
      "BCG",
      "DPT 1",
      "DPT 2",
      "DPT 3",
      "दादुरा",
      "हेपाटाइटिस B",
    ];
    return TableRow(
      children: headers.map((h) => _tableCell(h, isHeader: true)).toList(),
    );
  }

  TableRow _tableRow(
    String title,
    List<TextEditingController> controllers, {
    bool readOnly = false,
  }) {
    return TableRow(
      children: [
        _tableCell(title),
        ...controllers
            .map((c) => _tableInputCell(c, readOnly: readOnly))
            .toList(),
      ],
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
