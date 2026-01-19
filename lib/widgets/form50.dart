import 'dart:convert';

import 'package:flutter/material.dart';

class Form50 extends StatefulWidget {
  const Form50({super.key});

  @override
  State<Form50> createState() => _Form50State();
}

class _Form50State extends State<Form50> {
  List<ForeignEmploymentData> entries = [ForeignEmploymentData()];

  void addEntry() {
    setState(() => entries.add(ForeignEmploymentData()));
  }

  void removeEntry(int index) {
    setState(() => entries.removeAt(index));
  }

  void saveFormAsJson() {
    for (final entry in entries) {
      if (entry.duration == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("गएको अवधि (वर्षमा) छान्नुहोस्")),
        );
        return;
      }

      if (!entry.india &&
          (entry.otherCountry == null || entry.otherCountry!.trim().isEmpty)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("कम्तिमा एक मुलुक उल्लेख गर्नुहोस्")),
        );
        return;
      }
    }

    final jsonString = jsonEncode({
      "form_name": "विदेश गएकाको विवरण",
      "entries": entries.map((e) => e.toJson()).toList(),
    });

    debugPrint(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("विदेश गएकाको विवरण"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                return ForeignCard(
                  data: entries[index],
                  index: index,
                  onRemove: entries.length > 1
                      ? () => removeEntry(index)
                      : null,
                );
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: addEntry,
              icon: const Icon(Icons.add),
              label: const Text("थप विवरण थप्नुहोस्"),
            ),
            const SizedBox(height: 120),
          ],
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
                  content: Text("विदेश गएका सदस्यहरुको फाराम सेभ भएको छ!"),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("विदेश गएका सदस्यहरुको फाराम सेभ गर्नुहोस्"),
          ),
        ),
      ),
    );
  }
}

class ForeignEmploymentData {
  int male;
  int female;

  bool india;
  String? otherCountry;
  String? duration;

  ForeignEmploymentData({
    this.male = 0,
    this.female = 0,
    this.india = false,
    this.otherCountry,
    this.duration,
  });

  Map<String, dynamic> toJson() {
    final List<String> countries = [];

    if (india) {
      countries.add("भारत");
    }

    if (otherCountry != null && otherCountry!.trim().isNotEmpty) {
      countries.add(otherCountry!.trim());
    }

    return {
      "विदेश गएकोको संख्या": {"पुरुष": male, "महिला": female},
      "मुलुक": [
        if (india) "भारत",
        if (otherCountry != null && otherCountry!.trim().isNotEmpty)
          otherCountry!.trim(),
      ],
      "अवधि": duration,
    };
  }
}

class ForeignCard extends StatefulWidget {
  final ForeignEmploymentData data;
  final int index;
  final VoidCallback? onRemove;

  const ForeignCard({
    super.key,
    required this.data,
    required this.index,
    this.onRemove,
  });

  @override
  State<ForeignCard> createState() => _ForeignCardState();
}

class _ForeignCardState extends State<ForeignCard> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "विवरण ${widget.index + 1}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (widget.onRemove != null)
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: widget.onRemove,
                  ),
              ],
            ),
            SizedBox(height: 20),
            const Text(
              "विदेश गएकाको संख्या",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "पुरुष"),
                    onChanged: (v) => widget.data.male = int.tryParse(v) ?? 0,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "महिला"),
                    onChanged: (v) => widget.data.female = int.tryParse(v) ?? 0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            const Divider(),
            SizedBox(height: 15),
            const Text(
              "गएको मुलुकको नाम",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            CheckboxListTile(
              title: const Text("भारत"),
              value: data.india,
              onChanged: (v) {
                setState(() {
                  data.india = v ?? false;
                });
              },
            ),

            TextField(
              decoration: const InputDecoration(
                labelText: "अन्य मुलुक (भए उल्लेख गर्नुहोस्)",
              ),
              onChanged: (v) => data.otherCountry = v,
            ),
            SizedBox(height: 10),

            const Divider(),
            const SizedBox(height: 10),

            const Text(
              "गएको अवधि (वर्षमा)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              title: const Text("५ भन्दा कम"),
              value: "<5",
              groupValue: widget.data.duration,
              onChanged: (v) {
                setState(() {
                  data.duration = v!;
                });
              },
            ),
            RadioListTile(
              title: const Text("५ भन्दा बढी"),
              value: ">=5",
              groupValue: widget.data.duration,
              onChanged: (v) {
                setState(() {
                  data.duration = v!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
