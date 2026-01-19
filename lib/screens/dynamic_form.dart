import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DynamicFormScreen extends StatefulWidget {
  @override
  _DynamicFormScreenState createState() => _DynamicFormScreenState();
}

class FormFieldItem {
  String label;
  int value;
  FormFieldItem({required this.label, this.value = 0});
  Map<String, dynamic> toJson() => {'label': label, 'value': value};
  factory FormFieldItem.fromJson(Map<String, dynamic> json) =>
      FormFieldItem(label: json['label'], value: json['value']);
}

class FormCategory {
  String name;
  List<FormFieldItem> fields;
  FormCategory({required this.name, required this.fields});
  Map<String, dynamic> toJson() => {
    'name': name,
    'fields': fields.map((f) => f.toJson()).toList(),
  };
  factory FormCategory.fromJson(Map<String, dynamic> json) => FormCategory(
    name: json['name'],
    fields: (json['fields'] as List)
        .map((f) => FormFieldItem.fromJson(f))
        .toList(),
  );
}

List<FormCategory> sampleForm = [
  FormCategory(
    name: "Male",
    fields: [
      FormFieldItem(label: "Number of Newborns still alive"),
      FormFieldItem(label: "Breastfed babies just after birth"),
      FormFieldItem(label: "Non-breastfed babies just after birth"),
      FormFieldItem(label: "Babies drinking only mother's milk for 6 months"),
      FormFieldItem(
        label: "Babies drinking mother's milk along with complementary foods",
      ),
      FormFieldItem(
        label: "Babies drinking mother's milk for two or less than 2 months",
      ),
    ],
  ),
  FormCategory(
    name: "Female",
    fields: [
      FormFieldItem(label: "Number of Newborns still alive"),
      FormFieldItem(label: "Breastfed babies just after birth"),
      FormFieldItem(label: "Non-breastfed babies just after birth"),
      FormFieldItem(label: "Babies drinking only mother's milk for 6 months"),
      FormFieldItem(
        label: "Babies drinking mother's milk along with complementary foods",
      ),
      FormFieldItem(
        label: "Babies drinking mother's milk for two or less than 2 months",
      ),
    ],
  ),
  FormCategory(
    name: "Others",
    fields: [
      FormFieldItem(label: "Number of Newborns still alive"),
      FormFieldItem(label: "Breastfed babies just after birth"),
      FormFieldItem(label: "Non-breastfed babies just after birth"),
      FormFieldItem(label: "Babies drinking only mother's milk for 6 months"),
      FormFieldItem(
        label: "Babies drinking mother's milk along with complementary foods",
      ),
      FormFieldItem(
        label: "Babies drinking mother's milk for two or less than 2 months",
      ),
    ],
  ),
];

class _DynamicFormScreenState extends State<DynamicFormScreen> {
  String? selectedCategoryName;
  FormCategory? selectedCategory;
  final Map<String, FormCategory> categoryState = {};

  Future<void> saveFormData() async {
    final prefs = await SharedPreferences.getInstance();
    final finalData = sampleForm
        .map((c) => categoryState[c.name] ?? c)
        .toList();
    await prefs.setString(
      'saved_form',
      jsonEncode(finalData.map((c) => c.toJson()).toList()),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Form saved!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Child Survey")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              hint: const Text("Select Category"),
              value: selectedCategoryName,
              items: sampleForm
                  .map(
                    (c) => DropdownMenuItem(value: c.name, child: Text(c.name)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategoryName = value;
                  categoryState[value!] ??= sampleForm.firstWhere(
                    (c) => c.name == value,
                  );
                  selectedCategory = categoryState[value];
                });
              },
            ),
            const SizedBox(height: 10),
            Expanded(
              child: selectedCategory == null
                  ? const Center(child: Text("Please select a category"))
                  : ListView(
                      children: selectedCategory!.fields
                          .map(
                            (f) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: TextFormField(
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
            ElevatedButton(
              onPressed: saveFormData,

              child: const Text("Save Form"),
            ),
          ],
        ),
      ),
    );
  }
}
