import 'dart:convert';
import 'package:flutter/material.dart';

class Form58 extends StatefulWidget {
  const Form58({super.key});

  @override
  State<Form58> createState() => _Form58State();
}

class AnimalFormData {
  Map<String, List<AnimalEntry>> categories = {
    "गाई": [AnimalEntry()],
    "भैंसी": [AnimalEntry()],
    "बाख्रा": [AnimalEntry()],
    "भेडा": [AnimalEntry()],
    "सुंगुर": [AnimalEntry()],
    "अन्य पशु": [AnimalEntry()],
  };

  Map<String, List<BirdEntry>> birdCategories = {
    "कुखुरा": [BirdEntry()],
    "हाँस": [BirdEntry()],
    "अन्य": [BirdEntry()],
  };
  Map<String, List<FishEntry>> fishCategories = {
    "माछा": [FishEntry()],
    "मौरी घार": [FishEntry()],
  };
  Map<String, List<OtherEntry>> otherCategories = {
    "अन्य": [OtherEntry()],
  };

  Map<String, dynamic> toJson() {
    return {
      "animal_bird_data": categories.map(
        (key, value) => MapEntry(key, value.map((e) => e.toJson()).toList()),
      ),
      "bird_data": birdCategories.map(
        (key, value) => MapEntry(key, value.map((e) => e.toJson()).toList()),
      ),
      "fish_data": fishCategories.map(
        (key, value) => MapEntry(key, value.map((e) => e.toJson()).toList()),
      ),
      "others_data": otherCategories.map(
        (key, value) => MapEntry(key, value.map((e) => e.toJson()).toList()),
      ),
    };
  }
}

class AnimalEntry {
  String? local;
  String? improved;
  String? milk;
  String? meat;
  String? wool;

  AnimalEntry({this.local, this.improved, this.milk, this.meat, this.wool});

  Map<String, dynamic> toJson() => {
    "local": local ?? "",
    "improved": improved ?? "",
    "milk": milk ?? "",
    "meat": meat ?? "",
    "wool": wool ?? "",
  };
}

class BirdEntry {
  String? local;
  String? improved;
  String? egg;
  String? meat;

  BirdEntry({this.local, this.improved, this.egg, this.meat});

  Map<String, dynamic> toJson() => {
    "local": local ?? "",
    "improved": improved ?? "",
    "egg_count": egg ?? "",
    "meat_kg": meat ?? "",
  };
}

class FishEntry {
  String? local;
  String? improved;
  String? egg;
  String? meat;

  FishEntry({this.local, this.improved, this.meat});

  Map<String, dynamic> toJson() => {
    "local": local ?? "",
    "improved": improved ?? "",
    "kg": meat ?? "",
  };
}

class OtherEntry {
  String? local;
  String? improved;
  String? egg;
  String? meat;

  OtherEntry({this.local, this.improved, this.meat});

  Map<String, dynamic> toJson() => {
    "local": local ?? "",
    "improved": improved ?? "",
    "kg": meat ?? "",
  };
}

class _Form58State extends State<Form58> {
  final List<AnimalFormData> forms = [AnimalFormData()];

  void addForm() {
    setState(() {
      forms.add(AnimalFormData());
    });
  }

  void removeForm(int index) {
    setState(() {
      forms.removeAt(index);
    });
  }

  void printJsonToConsole() {
    final jsonData = jsonEncode({
      "form_name": "पशु तथा पक्षी उत्पादन विवरण",
      "timestamp": DateTime.now().toIso8601String(),
      "data": forms.map((f) => f.toJson()).toList(),
    });

    debugPrint(jsonData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "पशु तथा पक्षी उत्पादन विवरण",
          style: TextStyle(fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: forms.length,
              itemBuilder: (context, index) {
                final form = forms[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 20),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "विवरण ${index + 1}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 15),

                        ...form.categories.keys.map(
                          (category) => AnimalCategoryRow(
                            category: category,
                            entries: form.categories[category]!,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...form.birdCategories.keys.map(
                          (category) => BirdCategoryRow(
                            category: category,
                            entries: form.birdCategories[category]!,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...form.fishCategories.keys.map(
                          (category) => FishCategoryRow(
                            category: category,
                            entries: form.fishCategories[category]!,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...form.otherCategories.keys.map(
                          (category) => OtherCategoryRow(
                            category: category,
                            entries: form.otherCategories[category]!,
                          ),
                        ),

                        if (forms.length > 1)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () => removeForm(index),
                                icon: const Icon(Icons.delete),
                                label: const Text("हटाउनुहोस्"),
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
              },
            ),

            ElevatedButton.icon(
              onPressed: addForm,
              icon: const Icon(Icons.add),
              label: const Text("नयाँ विवरण थप्नुहोस्"),
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.all(15),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 60),
            textStyle: const TextStyle(fontSize: 18),
          ),
          onPressed: () {
            printJsonToConsole();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("पशु तथा पक्षी विवरण सेभ भयो"),
                duration: Duration(milliseconds: 600),
              ),
            );
            Navigator.pop(context);
          },
          child: const Text("सेभ गर्नुहोस्"),
        ),
      ),
    );
  }
}

class AnimalCategoryRow extends StatefulWidget {
  final String category;
  final List<AnimalEntry> entries;

  const AnimalCategoryRow({required this.category, required this.entries});

  @override
  State<AnimalCategoryRow> createState() => _AnimalCategoryRowState();
}

class _AnimalCategoryRowState extends State<AnimalCategoryRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        ...List.generate(widget.entries.length, (i) {
          final e = widget.entries[i];
          return Row(
            children: [
              _field("स्थानीय", (v) => e.local = v),
              _field("उन्नत", (v) => e.improved = v),
              _field("दूध", (v) => e.milk = v),
              _field("मासु", (v) => e.meat = v),
              _field("ऊन", (v) => e.wool = v),
              if (i > 0)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      widget.entries.removeAt(i);
                    });
                  },
                ),
            ],
          );
        }),

        TextButton.icon(
          onPressed: () {
            setState(() {
              widget.entries.add(AnimalEntry());
            });
          },
          icon: const Icon(Icons.add),
          label: const Text("थप्नुहोस्"),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _field(String label, Function(String) onChanged) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
      ),
    );
  }
}

class BirdCategoryRow extends StatefulWidget {
  final String category;
  final List<BirdEntry> entries;

  const BirdCategoryRow({required this.category, required this.entries});

  @override
  State<BirdCategoryRow> createState() => _BirdCategoryRowState();
}

class _BirdCategoryRowState extends State<BirdCategoryRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        ...List.generate(widget.entries.length, (i) {
          final e = widget.entries[i];
          return Row(
            children: [
              _field("स्थानीय", (v) => e.local = v),
              _field("उन्नत", (v) => e.improved = v),
              _field("अण्डा", (v) => e.egg = v),
              _field("मासु (के.जी.)", (v) => e.meat = v),
              if (i > 0)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      widget.entries.removeAt(i);
                    });
                  },
                ),
            ],
          );
        }),

        TextButton.icon(
          onPressed: () {
            setState(() {
              widget.entries.add(BirdEntry());
            });
          },
          icon: const Icon(Icons.add),
          label: const Text("थप्नुहोस्"),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _field(String label, Function(String) onChanged) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
      ),
    );
  }
}

class FishCategoryRow extends StatefulWidget {
  final String category;
  final List<FishEntry> entries;

  const FishCategoryRow({required this.category, required this.entries});

  @override
  State<FishCategoryRow> createState() => _FishCategoryRowState();
}

class _FishCategoryRowState extends State<FishCategoryRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        ...List.generate(widget.entries.length, (i) {
          final e = widget.entries[i];
          return Row(
            children: [
              _field("स्थानीय", (v) => e.local = v),
              _field("उन्नत", (v) => e.improved = v),

              _field("के.जी.", (v) => e.meat = v),
              if (i > 0)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      widget.entries.removeAt(i);
                    });
                  },
                ),
            ],
          );
        }),

        TextButton.icon(
          onPressed: () {
            setState(() {
              widget.entries.add(FishEntry());
            });
          },
          icon: const Icon(Icons.add),
          label: const Text("थप्नुहोस्"),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _field(String label, Function(String) onChanged) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
      ),
    );
  }
}

class OtherCategoryRow extends StatefulWidget {
  final String category;
  final List<OtherEntry> entries;

  const OtherCategoryRow({required this.category, required this.entries});

  @override
  State<OtherCategoryRow> createState() => _OtherCategoryRowState();
}

class _OtherCategoryRowState extends State<OtherCategoryRow> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        ...List.generate(widget.entries.length, (i) {
          final e = widget.entries[i];
          return Row(
            children: [
              _field("स्थानीय", (v) => e.local = v),
              _field("उन्नत", (v) => e.improved = v),
              _field("के.जी.", (v) => e.meat = v),
              if (i > 0)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      widget.entries.removeAt(i);
                    });
                  },
                ),
            ],
          );
        }),

        TextButton.icon(
          onPressed: () {
            setState(() {
              widget.entries.add(OtherEntry());
            });
          },
          icon: const Icon(Icons.add),
          label: const Text("थप्नुहोस्"),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _field(String label, Function(String) onChanged) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
      ),
    );
  }
}
