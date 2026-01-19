import 'dart:convert';

import 'package:flutter/material.dart';

class Form57 extends StatefulWidget {
  const Form57({super.key});

  @override
  State<Form57> createState() => _Form57State();
}

class CropFormData {
  Map<String, List<CropEntry>> cropCategories = {
    "अन्न वाली (धान, गहुँ .....)": [CropEntry()],
    "दलहन वाली (मास, मसुरो ....)": [CropEntry()],
    "तेलहन वाली (तोरी, सूर्यमुखी ....)": [CropEntry()],
    "तरकारी (आलु, प्याज, काउली, ......)": [CropEntry()],
    "नगदे वाली (उखु, सूर्ती, जुट, अलैची, ...)": [CropEntry()],
    "फलफुल खेती (केरा,स्याउ,आँप,सुन्तला ...)": [CropEntry()],
    "घासे वाली": [CropEntry()],
    "डाले घाँस": [CropEntry()],
    "भुईँ घास": [CropEntry()],
    "रेशम खेती": [CropEntry()],
    "जडिवुटी खेती": [CropEntry()],
    "अन्य": [CropEntry()],
  };

  Map<String, dynamic> toJson() {
    return {
      "crop_data": cropCategories.map(
        (key, value) => MapEntry(key, value.map((e) => e.toJson()).toList()),
      ),
    };
  }
}

class CropEntry {
  String? year;
  String? chhetrafal;
  String? production;

  CropEntry({this.year, this.chhetrafal, this.production});

  Map<String, dynamic> toJson() => {
    "year": year ?? "",
    "chhetretrafal_hectar": chhetrafal ?? "",
    "production_unit_rupees": production ?? "",
  };
}

class _Form57State extends State<Form57> {
  List<CropFormData> forms = [CropFormData()];

  void addNewForm() {
    setState(() {
      forms.add(CropFormData());
    });
  }

  void removeForm(int index) {
    setState(() {
      forms.removeAt(index);
    });
  }

  void saveFormAsJson() {
    final jsonString = jsonEncode({
      "form_name": "बालीको आर्थिक वर्षसम्बन्धी विवरण",
      "timestamp": DateTime.now().toIso8601String(),
      "entries": forms.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "बालीको आर्थिक वर्षसम्बन्धी विवरण",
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
                physics: const NeverScrollableScrollPhysics(),
                itemCount: forms.length,
                itemBuilder: (context, index) {
                  return ChildFormCard(
                    data: forms[index],
                    index: index,
                    onRemove: forms.length > 1 ? () => removeForm(index) : null,
                  );
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: addNewForm,
                icon: const Icon(Icons.add),
                label: const Text("थप विवरण थप्नुहोस्"),
              ),
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.only(bottom: 10, left: 20, right: 20),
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
                content: Text("बालीको विवरण सेभ भएको छ!"),
              ),
            );
            Future.delayed(const Duration(seconds: 1), () {
              Navigator.pop(context);
            });
          },
          child: const Text("बालीको विवरण सेभ गर्नुहोस्"),
        ),
      ),
    );
  }
}

class ChildFormCard extends StatelessWidget {
  final CropFormData data;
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
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "वर्ष ${index + 1}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 15),
            ...data.cropCategories.keys.map(
              (category) => _CropCategoryRow(
                category: category,
                entries: data.cropCategories[category]!,
              ),
            ),
            if (onRemove != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete, color: Colors.white),
                    label: const Text(
                      "हटाउनुहोस्",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CropCategoryRow extends StatefulWidget {
  final String category;
  final List<CropEntry> entries;

  const _CropCategoryRow({required this.category, required this.entries});

  @override
  State<_CropCategoryRow> createState() => _CropCategoryRowState();
}

class _CropCategoryRowState extends State<_CropCategoryRow> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.category,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),
          ...List.generate(
            widget.entries.length,
            (rowIndex) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _CropEntryRow(
                    entry: widget.entries[rowIndex],
                    rowNumber: rowIndex + 1,
                  ),
                ),

                if (widget.entries.length > 1 && rowIndex > 0)
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        widget.entries.removeAt(rowIndex);
                      });
                    },
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        widget.entries.add(CropEntry());
                      });
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text("थप्नुहोस्"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CropEntryRow extends StatefulWidget {
  final CropEntry entry;
  final int rowNumber;

  const _CropEntryRow({required this.entry, required this.rowNumber});

  @override
  State<_CropEntryRow> createState() => _CropEntryRowState();
}

class _CropEntryRowState extends State<_CropEntryRow> {
  late TextEditingController yearController;
  late TextEditingController nettrafalController;
  late TextEditingController productionController;

  @override
  void initState() {
    super.initState();
    yearController = TextEditingController(text: widget.entry.year ?? "");
    nettrafalController = TextEditingController(
      text: widget.entry.chhetrafal ?? "",
    );
    productionController = TextEditingController(
      text: widget.entry.production ?? "",
    );
  }

  @override
  void dispose() {
    yearController.dispose();
    nettrafalController.dispose();
    productionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: TextField(
              controller: yearController,
              onChanged: (value) {
                widget.entry.year = value;
              },
              decoration: InputDecoration(
                labelText: "आर्थिक वर्ष (२०..)",
                hintText: "२०..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: TextField(
              controller: nettrafalController,
              onChanged: (value) {
                widget.entry.chhetrafal = value;
              },
              decoration: InputDecoration(
                labelText: "क्षेत्रफल (हेक्टर)",
                hintText: "0.00",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: TextField(
              controller: productionController,
              onChanged: (value) {
                widget.entry.production = value;
              },
              decoration: InputDecoration(
                labelText: "उत्पादन (क्विन्टल) वा रु.",
                hintText: "0.00",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
