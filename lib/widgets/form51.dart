import 'dart:convert';

import 'package:flutter/material.dart';

class Form51 extends StatefulWidget {
  const Form51({super.key});

  @override
  State<Form51> createState() => _Form51State();
}

class ChildFormData {
  Map<String, GenderCount> healthData = {
    "शारीरिक अपाङ्गता": GenderCount(),
    "दृष्टिविहिन र न्यून दृष्टिविहिन": GenderCount(),
    "स्वर बोलाईसम्बन्धी अपांगता": GenderCount(),
    "सुस्त श्रवण तथा बहिरा": GenderCount(),
    "मानसिक/बौद्धिकअपाङ्गता": GenderCount(),
    "श्रवण र दृष्टिविहिन (दुवै)": GenderCount(),
    "बहु अपांगता": GenderCount(),
  };
  Map<String, dynamic> toJson() {
    return {
      "health_data": healthData.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
    };
  }
}

class GenderCount {
  int male;
  int female;

  GenderCount({this.male = 0, this.female = 0});

  Map<String, dynamic> toJson() => {"बालक": male, "बालिका": female};
}

class _Form51State extends State<Form51> {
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
      "form_name": "शारीरिक तथा मानसिक हिसाबले अपांगता भएका सदस्यहरुको संख्या",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "शारीरिक तथा मानसिक अपांगता फाराम",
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
              ElevatedButton.icon(
                onPressed: addNewForm,
                icon: Icon(Icons.add),
                label: Text("थप विवरण थप्नुहोस्"),
              ),
              SizedBox(height: 120),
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
                  content: Text("शारीरिक तथा मानसिक अपांगता फाराम सेभ भएको छ!"),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("शारीरिक तथा मानसिक अपांगता फाराम सेभ गर्नुहोस्"),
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

            ...data.healthData.keys.map(
              (l) => _HealthRow(level: l, genderCount: data.healthData[l]!),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthRow extends StatelessWidget {
  final String level;
  final GenderCount genderCount;

  const _HealthRow({required this.level, required this.genderCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(level, style: const TextStyle(fontWeight: FontWeight.bold)),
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
      ],
    );
  }
}
