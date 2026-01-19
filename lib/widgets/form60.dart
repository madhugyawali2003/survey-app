import 'dart:convert';

import 'package:flutter/material.dart';

class Form60 extends StatefulWidget {
  const Form60({super.key});

  @override
  State<Form60> createState() => _Form60State();
}

const Map<String, String> pregnancyLabels = {
  "anc_visits": "गर्भवती परीक्षण गरेको पटक (संख्या)",
  "iron_tablets": "आइरन चक्की को प्रयोग (चक्कि संख्या)",
  "tt_vaccine": "टि. टि. खोप लगाएको संख्या",
  "delivery_done": "प्रसूति भए नभएको",
  "delivery_place":
      "प्रसूति कहाँ भएको (१–स्वास्थ्य संस्था, २–घर स्वास्थ्यकर्मी, ३–घर बिना सहयोग, ४–अन्य)",
  "newborn_checkup": "नवजात शिशुको जाँच गराएको संख्या",
};

class ChildFormData {
  Map<String, TestCount> pregnancyData = {
    "anc_visits": TestCount(),
    "iron_tablets": TestCount(),
    "tt_vaccine": TestCount(),
    "delivery_done": TestCount(),
    "delivery_place": TestCount(),
    "newborn_checkup": TestCount(),
  };

  Map<String, dynamic> toJson() {
    return {
      "pregnancy_data": pregnancyData.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
    };
  }
}

class TestCount {
  int value;

  TestCount({this.value = 0});

  int toJson() => value;
}

class _Form60State extends State<Form60> {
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
      "form_name": "गर्भवती महिलाको स्वास्थ्य अवस्था",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "गर्भवती महिलाको स्वास्थ्य अवस्था फाराम",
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
                  content: Text(
                    "गर्भवती महिलाको स्वास्थ्य अवस्था फाराम सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("गर्भवती महिलाको स्वास्थ्य अवस्था फाराम सेभ गर्नुहोस्"),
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
                  "गर्भवती ${index + 1}",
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

            const SizedBox(height: 20),

            ...data.pregnancyData.keys.map(
              (key) => PregnancyRow(
                label: pregnancyLabels[key]!,
                testCount: data.pregnancyData[key]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PregnancyRow extends StatelessWidget {
  final String label;
  final TestCount testCount;

  const PregnancyRow({required this.label, required this.testCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          keyboardType: TextInputType.number,
          onChanged: (v) => testCount.value = int.tryParse(v) ?? 0,
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
