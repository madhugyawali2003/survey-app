import 'package:flutter/material.dart';

class GenderForm extends StatelessWidget {
  final String title;
  final String countLabel;

  const GenderForm({super.key, required this.title, required this.countLabel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          TextFormField(
            decoration: InputDecoration(
              labelText: countLabel,
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),

          const SizedBox(height: 20),

          const Text(
            "विवाह गर्दा उमेर कति थियो ?",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ...List.generate(5, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  border: const UnderlineInputBorder(),
                  prefixText: "${index + 1}.  ",
                ),
                keyboardType: TextInputType.number,
              ),
            );
          }),
        ],
      ),
    );
  }
}
