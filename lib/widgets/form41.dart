import 'dart:convert';

import 'package:flutter/material.dart';

class Form41 extends StatefulWidget {
  const Form41({super.key});

  @override
  State<Form41> createState() => _Form41State();
}

class ChildFormData {
  String? level;

  Map<String, GenderCount> educationData = {
    "१ महिनाभन्दा कम अवधिको तालिम प्राप्त वा प्रारम्भिक तहको प्राविधिक":
        GenderCount(),
    "१ देखि ६ महिनासम्म अवधिको तालिम प्राप्त वा पहिलो तहको प्राविधिक":
        GenderCount(),
    "६ देखि १२ महिनासम्मको तालिम प्राप्त वा दोस्रो तहको प्राविधिक":
        GenderCount(),
    "१२ महिनाभन्दा वढी अवधिको तालिम प्राप्त वा तेस्रो तह भन्दा माथिको प्राविधिक":
        GenderCount(),
  };

  Map<String, dynamic> toJson() {
    return {
      "विवरण": level,
      "तालिम_Data": educationData.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
    };
  }
}

class GenderCount {
  int male;
  int female;

  GenderCount({this.male = 0, this.female = 0});

  Map<String, dynamic> toJson() => {"पुरुष": male, "महिला": female};
}

class _Form41State extends State<Form41> {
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
      "form_name": "परिवारका सदस्यहरुको व्यवसायिक तालीम फाराम",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "परिवारका सदस्यको व्यवसायिक तालीम फाराम",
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
                    "परिवारका सदस्यको व्यवसायिक तालीम फाराम सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },
            child: Text("परिवारका सदस्यको व्यवसायिक तालीम फाराम सेभ गर्नुहोस्"),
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
                  "विवरण ${index + 1}",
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
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                border: UnderlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                label: Text("तालिमको नाम"),
                contentPadding: EdgeInsets.all(12),
              ),
              onChanged: (value) {
                data.level = value;
              },
            ),
            const SizedBox(height: 20),
            ...data.educationData.keys.map(
              (level) => _EducationRow(
                level: level,
                genderCount: data.educationData[level]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EducationRow extends StatelessWidget {
  final String level;
  final GenderCount genderCount;

  const _EducationRow({required this.level, required this.genderCount});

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
          ],
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
