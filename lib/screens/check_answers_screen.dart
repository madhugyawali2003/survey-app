import 'package:flutter/material.dart';

class CheckAnswersScreen extends StatelessWidget {
  final Map<int, dynamic> answers;

  const CheckAnswersScreen({super.key, required this.answers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("फारामका उत्तरहरू"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: answers.entries.map((entry) {
            final questionNumber = entry.key;
            final answer = entry.value;

            Widget display;

            if (answer is List) {
              display = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: answer.asMap().entries.map((e) {
                  final index = e.key;
                  final data = e.value;

                  String text = "";
                  if (data is Map<String, dynamic>) {
                    if (data.containsKey("विदेश गएकोको संख्या")) {
                      final count = data["विदेश गएकोको संख्या"];
                      final male = count?["पुरुष"] ?? 0;
                      final female = count?["महिला"] ?? 0;
                      text +=
                          "विदेश गएको संख्या: पुरुष: $male, महिला: $female\n";
                    }
                    if (data.containsKey("मुलुक")) {
                      final countries = (data["मुलुक"] as List).join(", ");
                      text += "मुलुक: $countries\n";
                    }
                    if (data.containsKey("अवधि")) {
                      text += "अवधि: ${data["अवधि"]}\n";
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(
                      "विवरण ${index + 1}:\n$text",
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }).toList(),
              );
            } else {
              display = Text(
                answer.toString(),
                style: const TextStyle(fontSize: 18),
              );
            }

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "प्रश्न $questionNumber:",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 5),
                  display,
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
