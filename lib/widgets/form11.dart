import 'package:flutter/material.dart';
import 'package:survey_test/widgets/gender_form.dart';

class Form11 extends StatefulWidget {
  const Form11({super.key});

  @override
  State<Form11> createState() => _Form11State();
}

class _Form11State extends State<Form11> {
  String? selectedGender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "विवाह फाराम",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("विवाह भएको", style: TextStyle(fontSize: 18)),
                  SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedGender,
                      hint: Text("लिङ्ग छान्नुहोस्"),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        DropdownMenuItem(value: "Male", child: Text("पुरुष")),
                        DropdownMenuItem(value: "Female", child: Text("महिला")),
                        DropdownMenuItem(value: "Others", child: Text("अन्य")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              if (selectedGender == "Male")
                GenderForm(
                  title: "पुरुष सम्बन्धी विवरण",
                  countLabel: "विवाह भएको पुरुषको संख्या",
                ),

              if (selectedGender == "Female")
                GenderForm(
                  title: "महिला सम्बन्धी विवरण",
                  countLabel: "विवाह भएको महिला संख्या",
                ),

              if (selectedGender == "Others")
                GenderForm(
                  title: "अन्य सम्बन्धी विवरण",
                  countLabel: "विवाह भएको अन्य संख्या",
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
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("विवाह सम्बन्धी विवरण सेभ गरिएको छ!!"),
                ),
              );
            },
            child: const Text("सेभ गर्नुहोस्"),
          ),
        ),
      ),
    );
  }
}
