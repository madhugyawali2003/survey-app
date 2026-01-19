import 'dart:convert';

import 'package:flutter/material.dart';

class Form5 extends StatefulWidget {
  final Map<int, Map<String, dynamic>> answers;
  const Form5({super.key, required this.answers});

  @override
  State<Form5> createState() => _Form5State();
}

const Map<String, String> ageGroupKeyMap = {
  "१ - २ वर्षसम्म": "age_1_2",
  "३ - ४ वर्षसम्म": "age_3_4",
  "५ - ६ वर्षसम्म": "age_5_6",
  "७ - ८ वर्षसम्म": "age_7_8",
  "९ - १० वर्षसम्म": "age_9_10",
  "११ - १२ वर्षसम्म": "age_11_12",
  "१३ - १४ वर्षसम्म": "age_13_14",
  "१५ - १६ वर्षसम्म": "age_15_16",
  "१७ - १८ वर्षसम्म": "age_17_18",
  "१९ - २४ वर्षसम्म": "age_19_24",
  "२५ - ४५ वर्षसम्म": "age_25_45",
  "४६ - ६० वर्षसम्म": "age_46_60",
  "६१ - ७५ वर्षसम्म": "age_61_75",
  "७५ वर्ष भन्दा माथि": "age_75_plus",
};

class ChildFormData {
  Map<String, GenderCount> familyData = {
    for (var label in ageGroupKeyMap.keys) label: GenderCount(),
  };

  Map<String, dynamic> toJson() {
    return {
      "count_data": familyData.map(
        (uiLabel, value) => MapEntry(ageGroupKeyMap[uiLabel]!, value.toJson()),
      ),
    };
  }
}

class GenderCount {
  int male;
  int female;
  int others;

  GenderCount({this.male = 0, this.female = 0, this.others = 0});

  Map<String, dynamic> toJson() => {
    "male": male,
    "female": female,
    "others": others,
  };
}

class _Form5State extends State<Form5> {
  List<ChildFormData> forms = [ChildFormData()];
  void addNewForm() {
    setState(() {
      forms.add(ChildFormData());
    });
  }

  void removeForm(int index) {
    setState(() {
      forms.removeAt(index);
    });
  }

  void saveFormAsJson() {
    final jsonString = jsonEncode({
      "form_name": "परिवारका सदस्यहरुको पेशामा संलग्न संख्या",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString, wrapWidth: 1028);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "परिवारका सदस्यहरुको पेशामा संलग्न फाराम",
          style: TextStyle(fontSize: 20),
        ),
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: forms.length,
                itemBuilder: (context, index) {
                  return ChildFormCard(
                    data: forms[index],
                    index: index,
                    onRemove: forms.length > 1 ? () => removeForm(index) : null,
                  );
                },
              ),
              SizedBox(height: 50),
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
              saveFormAsJson();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  duration: Duration(milliseconds: 550),
                  content: Text("परिवारका सदस्यको विवरण सेभ भएको छ!"),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("परिवारका सदस्यको विवरण सेभ गर्नुहोस्"),
          ),
        ),
      ),
    );
  }
}

class ChildFormCard extends StatelessWidget {
  final ChildFormData data;
  final int index;
  final VoidCallback? onRemove;

  const ChildFormCard({
    super.key,
    required this.data,
    required this.index,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Text(
              "परिवारका सदस्यको विवरण भर्नुहोस्",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),

            const SizedBox(height: 20),

            ...data.familyData.keys.map(
              (level) =>
                  FamilyRow(level: level, genderCount: data.familyData[level]!),
            ),
          ],
        ),
      ),
    );
  }
}

class FamilyRow extends StatelessWidget {
  final String level;
  final GenderCount genderCount;

  const FamilyRow({required this.level, required this.genderCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(level, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "पुरुष"),
                onChanged: (v) => genderCount.male = int.tryParse(v) ?? 0,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "महिला"),
                onChanged: (v) => genderCount.female = int.tryParse(v) ?? 0,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "तेस्रो लिंगी"),
                onChanged: (v) => genderCount.female = int.tryParse(v) ?? 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
