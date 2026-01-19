import 'dart:convert';

import 'package:flutter/material.dart';

class Form52 extends StatefulWidget {
  const Form52({super.key});

  @override
  State<Form52> createState() => _Form52State();
}

class _Form52State extends State<Form52> {
  final Map<String, int> incomeData = {};
  final Map<String, int> expenseData = {};
  final List<String> incomeSources = [
    "कृषि तथा पशुपालन",
    "व्यापार तथा उद्योग",
    "नोकरी तथा पेन्सन",
    "वैदेशिक रोजगार",
    "ज्याला मजदुरी",
    "घरभाडा",
    "अन्य",
  ];
  final List<String> expenseSources = [
    "खाना खर्च",
    "लत्ता कपडा",
    "शिक्षा",
    "स्वास्थ्य उपचार खर्च",
    "चाडपर्व, विवाह खर्च तथा मनोरञ्जन",
    "महसूल भुक्तानी खर्च विद्युत, सञ्चार, खानेपानी,आदि",
    "अन्य ",
  ];
  void saveFormAsJson() {
    final jsonString = jsonEncode({
      "form_name": "परिवारको वार्षिक आम्दानी र खर्चको विवरण",
      "entries": [
        {"आम्दानी विवरण": incomeData, "खर्च विवरण": expenseData},
      ],
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "परिवारको वार्षिक आम्दानी र खर्चको विवरण",
          style: TextStyle(fontSize: 20),
        ),
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "आम्दानी विवरण",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            ...incomeSources.map(
              (item) => buildAmountField(label: item, targetMap: incomeData),
            ),

            const Divider(thickness: 2),

            const Text(
              "खर्च विवरण",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            ...expenseSources.map(
              (item) => buildAmountField(label: item, targetMap: expenseData),
            ),
            SizedBox(height: 80),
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
              saveFormAsJson();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  duration: Duration(milliseconds: 550),
                  content: Text(
                    "परिवारको वार्षिक आम्दानी र खर्चको फाराम सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text(
              "परिवारको वार्षिक आम्दानी र खर्चको विवरण सेभ गर्नुहोस्",
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildAmountField({
  required String label,
  required Map<String, int> targetMap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 18)),
      const SizedBox(height: 5),
      TextField(
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          hintText: "रकम रु.",
          border: OutlineInputBorder(),
        ),
        onChanged: (v) {
          targetMap[label] = int.tryParse(v) ?? 0;
        },
      ),
      const SizedBox(height: 15),
    ],
  );
}
