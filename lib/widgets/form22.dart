import 'dart:convert';

import 'package:flutter/material.dart';

class Form22 extends StatefulWidget {
  const Form22({super.key});

  @override
  State<Form22> createState() => _Form22State();
}

class ChildFormData {
  String? gender;
  String? smokeType;

  String? drugsType;

  ChildFormData();

  Map<String, dynamic> toJson() {
    return {
      "gender": gender,
      "smoking_count": smokeType,
      "drug_use_count": drugsType,
    };
  }
}

class _Form22State extends State<Form22> {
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
    List<Map<String, dynamic>> jsonList = forms
        .map((form) => form.toJson())
        .toList();

    String jsonString = jsonEncode({
      "form_name": "Child Drug Abuse Survey",
      "entries": jsonList,
    });
    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "लागू पदार्थको दुर्व्यसन फाराम",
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
                  duration: Duration(milliseconds: 600),
                  content: Text("लागू पदार्थको दुर्व्यसन डाटा सेभ भएको छ!"),
                ),
              );
            },

            child: Text("लागू पदार्थको दुर्व्यसन डाटा सेभ गर्नुहोस्"),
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
      margin: EdgeInsets.only(bottom: 20),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "बालबालिका ${index + 1}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (onRemove != null)
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: onRemove,
                  ),
              ],
            ),
            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: "लिङ्ग"),
              items: [
                "बालक",
                "बालिका",
                "तेस्रो लिङ्ग",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => data.gender = v,
            ),

            TextField(
              decoration: InputDecoration(labelText: "धूम्रपान गर्ने संख्या"),
              onChanged: (v) => data.smokeType = v,
            ),

            TextField(
              decoration: InputDecoration(
                labelText: "नशालु पदार्थ सेवन गर्ने संख्या",
              ),
              onChanged: (v) => data.drugsType = v,
            ),
          ],
        ),
      ),
    );
  }
}
