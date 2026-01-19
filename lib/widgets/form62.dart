import 'dart:convert';
import 'package:flutter/material.dart';

class Form62 extends StatefulWidget {
  const Form62({super.key});

  @override
  State<Form62> createState() => _Form62State();
}

// Labels for dropdowns
const List<String> genders = ["बालक", "बालिका"];
const List<String> workPlaces = ["घर", "होटल", "पसल"];
const List<String> studyStatusOptions = ["जान्छ", "जान्दैन"];
const List<String> meetChildOptions = ["भेट्छ", "भेट्दैन"];
const List<String> hasConditionOptions = ["छ", "छैन"];

class ChildRow {
  TextEditingController age = TextEditingController();
  String gender = '';
  String workPlace = '';
  TextEditingController workHours = TextEditingController();
  TextEditingController workYears = TextEditingController();
  TextEditingController salary = TextEditingController();
  String studyStatus = '';
  String meetChild = '';
  String hasCondition = '';

  Map<String, dynamic> toJson() => {
    "age": age.text,
    "gender": gender,
    "work_place": workPlace,
    "work_hours": workHours.text,
    "work_years": workYears.text,
    "salary": salary.text,
    "study_status": studyStatus,
    "meet_child": meetChild,
    "has_condition": hasCondition,
  };
}

class _Form62State extends State<Form62> {
  List<ChildRow> rows = [ChildRow()];

  void addRow() => setState(() => rows.add(ChildRow()));
  void removeRow(int index) => setState(() => rows.removeAt(index));

  void submit() {
    final jsonData = rows.map((r) => r.toJson()).toList();
    debugPrint(jsonEncode(jsonData));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("बाल श्रम विवरण")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...rows.asMap().entries.map((entry) {
                int index = entry.key;
                ChildRow row = entry.value;
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 20),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "बच्चा ${index + 1}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (rows.length > 1)
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => removeRow(index),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Age
                        TextField(
                          controller: row.age,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "उमेर",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Gender
                        DropdownButtonFormField(
                          decoration: const InputDecoration(
                            labelText: "लिङ्ग",
                            border: UnderlineInputBorder(),
                          ),
                          items: genders
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (v) => row.gender = v!,
                        ),
                        const SizedBox(height: 12),

                        // Work place
                        DropdownButtonFormField(
                          decoration: const InputDecoration(
                            labelText: "कामको स्थान",
                            border: UnderlineInputBorder(),
                          ),
                          items: workPlaces
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (v) => row.workPlace = v!,
                        ),
                        const SizedBox(height: 12),

                        // Work hours
                        TextField(
                          controller: row.workHours,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "काम घण्टा",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Work years
                        TextField(
                          controller: row.workYears,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "काम वर्ष",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Salary
                        TextField(
                          controller: row.salary,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "तलब",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Study status
                        DropdownButtonFormField(
                          decoration: const InputDecoration(
                            labelText: "पढाई",
                            border: UnderlineInputBorder(),
                          ),
                          items: studyStatusOptions
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (v) => row.studyStatus = v!,
                        ),
                        const SizedBox(height: 12),

                        // Meet child
                        DropdownButtonFormField(
                          decoration: const InputDecoration(
                            labelText: "बच्चा भेट",
                            border: UnderlineInputBorder(),
                          ),
                          items: meetChildOptions
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (v) => row.meetChild = v!,
                        ),
                        const SizedBox(height: 12),

                        // Has condition
                        DropdownButtonFormField(
                          decoration: const InputDecoration(
                            labelText: "छ / छैन",
                            border: UnderlineInputBorder(),
                          ),
                          items: hasConditionOptions
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (v) => row.hasCondition = v!,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),

              // Buttons
              ElevatedButton.icon(
                onPressed: addRow,
                icon: const Icon(Icons.add),
                label: const Text("पंक्ति थप्नुहोस्"),
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: submit, child: const Text("Submit")),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
