import 'package:flutter/material.dart';

class Form20 extends StatefulWidget {
  const Form20({super.key});

  @override
  State<Form20> createState() => _Form20State();
}

class ChildFormData {
  String? age;
  String? gender;
  String? residenceType;
  String? organizationName;
  String? yearsStayed;
  String? reason;
  String? visitFrequency;

  ChildFormData();
}

class _Form20State extends State<Form20> {
  List<ChildFormData> forms = [ChildFormData()];
  void addNewForm() {
    setState(() {
      forms.add(ChildFormData());
    });
  }

  void removeForm(int index) {
    setState(() {
      forms.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("सडक बालबालिका फाराम", style: TextStyle(fontSize: 20)),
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
                physics: NeverScrollableScrollPhysics(),
                itemCount: forms.length,
                itemBuilder: (context, index) {
                  return ChildFormCard(
                    data: forms[index],
                    index: index,
                    onRemove: forms.length > 1 ? () => removeForm(index) : null,
                  );
                },
              ),
              SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: addNewForm,
                icon: Icon(Icons.add),
                label: Text("थप विवरण थप्नुहोस्"),
              ),
              SizedBox(height: 120),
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
                  duration: Duration(milliseconds: 600),
                  content: Text("बालबालिकाको फारामको डाटा सेभ भएको छ!"),
                ),
              );
            },
            child: const Text("बालबालिकाको फाराम सेभ गर्नुहोस्"),
          ),
        ),
      ),
    );
  }
}

class ChildFormCard extends StatelessWidget {
  final ChildFormData data;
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
      margin: EdgeInsets.only(bottom: 20),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "बालबालिका ${index + 1}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (onRemove != null)
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: onRemove,
                  ),
              ],
            ),
            SizedBox(height: 10),

            TextField(
              decoration: InputDecoration(labelText: "उमेर"),
              onChanged: (v) => data.age = v,
            ),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: "लिङ्ग"),
              items: [
                "पुरुष",
                "महिला",
                "तेस्रो लिङ्ग",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => data.gender = v,
            ),

            TextField(
              decoration: InputDecoration(
                labelText: "बसोबास गरेको स्थानको नाम",
              ),
              onChanged: (v) => data.organizationName = v,
            ),

            TextField(
              decoration: InputDecoration(labelText: "घर छोडेको कति वर्ष भयो?"),
              onChanged: (v) => data.yearsStayed = v,
            ),

            TextField(
              decoration: InputDecoration(labelText: "घर छोड्नुको कारण के हो?"),
              onChanged: (v) => data.reason = v,
            ),

            TextField(
              decoration: InputDecoration(
                labelText:
                    "तपाईं आफ्नो बच्चालाई वर्षमा कति पटक भेट्न पाउनुहुन्छ?",
              ),
              onChanged: (v) => data.visitFrequency = v,
            ),
          ],
        ),
      ),
    );
  }
}
