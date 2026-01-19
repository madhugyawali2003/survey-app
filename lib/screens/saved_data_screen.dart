import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:survey_test/widgets/family_widget.dart';
import 'dart:convert';
import 'dynamic_form.dart';

class SavedDataScreen extends StatefulWidget {
  const SavedDataScreen({super.key});

  @override
  _SavedDataScreenState createState() => _SavedDataScreenState();
}

class _SavedDataScreenState extends State<SavedDataScreen> {
  List<FormCategory> savedFormData = [];
  FamilyRowData? savedFamilyData;

  @override
  void initState() {
    super.initState();
    loadSavedData();
  }

  Future<void> loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();

    final formJsonString = prefs.getString('saved_form');
    if (formJsonString != null) {
      final List<dynamic> jsonList = jsonDecode(formJsonString);
      savedFormData = jsonList.map((c) => FormCategory.fromJson(c)).toList();
    }

    final familyJsonString = prefs.getString('family_form');
    if (familyJsonString != null) {
      savedFamilyData = FamilyRowData.fromJson(jsonDecode(familyJsonString));
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Collected Data")),
      body: savedFormData.isEmpty && savedFamilyData == null
          ? const Center(child: Text("No data found"))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                if (savedFormData.isNotEmpty)
                  ...savedFormData.map((category) {
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...category.fields.map(
                              (field) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text(field.label)),
                                    Text(field.value.toString()),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),

                if (savedFamilyData != null)
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Family Survey Data",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildFamilyRow("Male", savedFamilyData!.male),
                          _buildFamilyRow("Female", savedFamilyData!.female),
                          _buildFamilyRow("Others", savedFamilyData!.other),
                          _buildFamilyRow("Total", savedFamilyData!.total),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildFamilyRow(String label, List<int> values) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(label)),
          ...values
              .map(
                (v) => Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    alignment: Alignment.center,
                    child: Text(v.toString()),
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
