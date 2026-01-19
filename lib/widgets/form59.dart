import 'dart:convert';

import 'package:flutter/material.dart';

class Form59 extends StatefulWidget {
  @override
  _Form59State createState() => _Form59State();
}

class FormFieldItem {
  final String label;
  final String keyName;
  int value;

  FormFieldItem({required this.label, required this.keyName, this.value = 0});

  Map<String, dynamic> toJson() => {keyName: value};

  FormFieldItem copy() {
    return FormFieldItem(label: label, keyName: keyName, value: value);
  }
}

class FormCategory {
  String name;
  List<FormFieldItem> fields;

  FormCategory({required this.name, required this.fields});

  Map<String, dynamic> toJson() {
    return {
      name: Map.fromEntries(fields.map((f) => MapEntry(f.keyName, f.value))),
    };
  }

  FormCategory copy() {
    return FormCategory(
      name: name,
      fields: fields.map((f) => f.copy()).toList(),
    );
  }
}

List<FormCategory> sampleForm = [
  FormCategory(
    name: "बालक",
    fields: [
      FormFieldItem(
        label: "भिटामिन ए खुवाएका बालबालिकाको संख्या",
        keyName: "भिटामिन ए",
      ),
      FormFieldItem(
        label: "जुकाको औषधी खुवाएका बालबालिकाको संख्या",
        keyName: "जुकाको औषधी",
      ),
      FormFieldItem(
        label: "पोलियो थोपा खुवाएका बालबालिकाको संख्या",
        keyName: "पोलियो थोपा",
      ),
    ],
  ),

  FormCategory(
    name: "बालिका",
    fields: [
      FormFieldItem(
        label: "भिटामिन ए खुवाएका बालबालिकाको संख्या",
        keyName: "भिटामिन ए",
      ),
      FormFieldItem(
        label: "जुकाको औषधी खुवाएका बालबालिकाको संख्या",
        keyName: "जुकाको औषधी",
      ),
      FormFieldItem(
        label: "पोलियो थोपा खुवाएका बालबालिकाको संख्या",
        keyName: "पोलियो थोपा",
      ),
    ],
  ),
  FormCategory(
    name: "तेस्रो लिङ्गी",
    fields: [
      FormFieldItem(
        label: "भिटामिन ए खुवाएका बालबालिकाको संख्या",
        keyName: "भिटामिन ए",
      ),
      FormFieldItem(
        label: "जुकाको औषधी खुवाएका बालबालिकाको संख्या",
        keyName: "जुकाको औषधी",
      ),
      FormFieldItem(
        label: "पोलियो थोपा खुवाएका बालबालिकाको संख्या",
        keyName: "पोलियो थोपा",
      ),
    ],
  ),
];

class _Form59State extends State<Form59> {
  String? selectedCategoryName;
  FormCategory? selectedCategory;
  final Map<String, FormCategory> categoryState = {};
  void saveDataAsJson() {
    final data = categoryState.map(
      (key, category) => MapEntry(
        key,
        Map.fromEntries(
          category.fields.map((f) => MapEntry(f.keyName, f.value)),
        ),
      ),
    );

    final jsonString = {
      "form_name": "पाँच वर्षमुनिका बालबालिकालाई औषधी खुवाएको विवरण",
      "timestamp": DateTime.now().toIso8601String(),
      "data": data,
    };

    debugPrint(jsonEncode(jsonString));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("पाँच वर्षमुनिका बालबालिकालाई औषधी खुवाएको विवरण"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                hint: const Text("लिङ्ग चयन गर्नुहोस्"),
                value: selectedCategoryName,
                items: sampleForm
                    .map(
                      (c) =>
                          DropdownMenuItem(value: c.name, child: Text(c.name)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategoryName = value;

                    if (!categoryState.containsKey(value)) {
                      final original = sampleForm.firstWhere(
                        (c) => c.name == value,
                      );
                      categoryState[value!] = original.copy();
                    }

                    selectedCategory = categoryState[value];
                  });
                },
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 400,
                child: selectedCategory == null
                    ? const Center(
                        child: Text("कृपया पहिला लिङ्ग चयन गर्नुहोस्"),
                      )
                    : ListView(
                        children: selectedCategory!.fields
                            .map(
                              (f) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                ),
                                child: TextFormField(
                                  key: ValueKey(
                                    '${selectedCategoryName}_${f.label}',
                                  ),
                                  initialValue: f.value == 0
                                      ? ''
                                      : f.value.toString(),
                                  decoration: InputDecoration(
                                    labelText: f.label,
                                    border: const OutlineInputBorder(),
                                  ),
                                  keyboardType: TextInputType.number,
                                  onChanged: (val) =>
                                      f.value = int.tryParse(val) ?? 0,
                                ),
                              ),
                            )
                            .toList(),
                      ),
              ),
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
              saveDataAsJson();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  duration: Duration(milliseconds: 550),
                  content: Text(
                    "पाँच वर्षमुनिका बालबालिकालाई औषधी खुवाएको विवरण सेभ भएको छ!",
                  ),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text(
              "पाँच वर्षमुनिका बालबालिकालाई औषधी खुवाएको विवरण सेभ गर्नुहोस्",
            ),
          ),
        ),
      ),
    );
  }
}
