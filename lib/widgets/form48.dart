import 'package:flutter/material.dart';

class Form48 extends StatefulWidget {
  final CommunicationData data;

  const Form48({super.key, required this.data});

  @override
  State<Form48> createState() => _Form48State();
}

class _Form48State extends State<Form48> {
  final List<String> options = [
    "रेडियो",
    "टेलिफोन",
    "मोबाइल",
    "नियमित आउने पत्रपत्रिका",
    "इमेल / इन्टरनेट",
    "टि.भि.",
    "अन्य",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: const Text(
                "48. तपाईंको घरमा सञ्चारका साधनहरू के के रहेका छन् ? (वहु उत्तर)",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        ...options.map((item) {
          return CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(item),
            value: widget.data.selectedOptions.contains(item),
            onChanged: (bool? checked) {
              setState(() {
                if (checked == true) {
                  widget.data.selectedOptions.add(item);
                } else {
                  widget.data.selectedOptions.remove(item);
                }
              });
            },
          );
        }).toList(),
      ],
    );
  }
}

class CommunicationData {
  Set<String> selectedOptions = {};

  Map<String, dynamic> toJson() {
    return {"संचारका साधनहरु": selectedOptions.toList()};
  }
}
