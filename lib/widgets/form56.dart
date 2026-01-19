import 'dart:convert';

import 'package:flutter/material.dart';

class Form56 extends StatefulWidget {
  const Form56({super.key});

  @override
  State<Form56> createState() => _Form56State();
}

class ChildFormData {
  Map<String, GenderCount> workData = {
    "घर व्यवहारसम्बन्धी विषयमा निर्णय": GenderCount(),
    "घरायसी काममा संलग्न": GenderCount(),
    "बैंकमा खाता संचालन": GenderCount(),
    "उपभोक्ता समितिमा सहभागिता": GenderCount(),
    "विद्यालय व्यवस्थापन समितिको पदाधिकारीका रुपमा सहभागिता": GenderCount(),
    "उद्योग व्यापारमा सहभागिता": GenderCount(),
  };
  Map<String, dynamic> toJson() {
    return {
      "work_data": workData.map((key, value) => MapEntry(key, value.toJson())),
    };
  }
}

class GenderCount {
  String? selectedGender;

  GenderCount({this.selectedGender});

  Map<String, dynamic> toJson() => {"gender": selectedGender};
}

class _Form56State extends State<Form56> {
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
      "form_name": "परिवारका सदस्यले गर्ने कार्य विवरण",
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "परिवारका सदस्यले गर्ने कार्य विवरण फाराम",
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
                    "परिवारका सदस्यले गर्ने कार्य विवरण सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("परिवारका सदस्यले गर्ने कार्य विवरण सेभ गर्नुहोस्"),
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

            ...data.workData.keys.map(
              (l) => _WorkRow(level: l, genderCount: data.workData[l]!),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkRow extends StatefulWidget {
  final String level;
  final GenderCount genderCount;

  const _WorkRow({required this.level, required this.genderCount});

  @override
  State<_WorkRow> createState() => _WorkRowState();
}

class _WorkRowState extends State<_WorkRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.level,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: const Text("पुरुष"),
                value: "पुरुष",
                groupValue: widget.genderCount.selectedGender,
                onChanged: (value) {
                  setState(() {
                    widget.genderCount.selectedGender = value;
                  });
                },
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                title: const Text("महिला"),
                value: "महिला",
                groupValue: widget.genderCount.selectedGender,
                onChanged: (value) {
                  setState(() {
                    widget.genderCount.selectedGender = value;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
