import 'dart:convert';

import 'package:flutter/material.dart';

class Form33 extends StatefulWidget {
  const Form33({super.key});

  @override
  State<Form33> createState() => _Form33State();
}

class ChildFormData {
  Map<String, GenderCount> educationData = {"संख्या ": GenderCount()};
  String reason = "";

  Map<String, dynamic> toJson() {
    return {
      "Gender": educationData.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
      "विद्यालय जान छोड्नुको कारण": reason,
    };
  }
}

class GenderCount {
  int male;
  int female;

  GenderCount({this.male = 0, this.female = 0});

  Map<String, dynamic> toJson() => {"बालक": male, "बालिका": female};
}

class _Form33State extends State<Form33> {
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
      "form_name": "विद्यालय भर्ना नभएका बालबालिकाको संख्या",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "विद्यालय जान छोडेका बालबालिकाको फाराम",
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
              SizedBox(height: 10),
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
                  content: Text(
                    "विद्यालय जान छोडेका बालबालिकाको फाराम सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("विद्यालय जान छोडेका बालबालिकाको फाराम सेभ गर्नुहोस्"),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "विवरण",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (onRemove != null)
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: onRemove,
                  ),
              ],
            ),
            SizedBox(height: 20),

            ...data.educationData.keys.map(
              (level) => _EducationRow(data: data),
            ),
          ],
        ),
      ),
    );
  }
}

class _EducationRow extends StatelessWidget {
  final ChildFormData data;

  const _EducationRow({required this.data});

  @override
  Widget build(BuildContext context) {
    final genderCount = data.educationData.values.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "बालक"),
                onChanged: (v) => genderCount.male = int.tryParse(v) ?? 0,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "बालिका"),
                onChanged: (v) => genderCount.female = int.tryParse(v) ?? 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        TextField(
          decoration: InputDecoration(
            border: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: EdgeInsets.all(15),
            labelText: "विद्यालय जान छोड्नुको कारण",
          ),
          onChanged: (v) => data.reason = v,
        ),
      ],
    );
  }
}
