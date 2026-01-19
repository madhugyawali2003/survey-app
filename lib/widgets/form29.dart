import 'dart:convert';

import 'package:flutter/material.dart';

class Form29 extends StatefulWidget {
  const Form29({super.key});

  @override
  State<Form29> createState() => _Form29State();
}

class _Form29State extends State<Form29> {
  Map<int, String?> answers = {};
  String getTimeLabel(String value) {
    switch (value) {
      case "1":
        return "१५ मिनेट भन्दा कम";
      case "2":
        return "१५–३० मिनेट";
      case "3":
        return "३० मिनेट–१ घण्टा";
      case "4":
        return "१ घण्टाभन्दा बढी";
      default:
        return "उत्तर दिइएको छैन";
    }
  }

  void saveFormAsJson() {
    final Map<String, dynamic> jsonData = {
      "form_name": "विद्यालय जान लाग्ने समय फाराम",
      "responses": {
        "कक्षा पाँचसम्म": answers[1] != null ? getTimeLabel(answers[1]!) : null,
        "आधारभुत तह (कक्षा ८) सम्म": answers[2] != null
            ? getTimeLabel(answers[2]!)
            : null,
        "कक्षा दशसम्म": answers[3] != null ? getTimeLabel(answers[3]!) : null,
        "माध्यमिक तह (कक्षा १२) सम्म": answers[4] != null
            ? getTimeLabel(answers[4]!)
            : null,
      },
    };

    final jsonString = jsonEncode(jsonData);
    debugPrint(jsonString, wrapWidth: 1024);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("विद्यालय जान लाग्ने समय फाराम"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "कक्षा पाँचसम्म :",
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[1],
                          onChanged: (value) {
                            setState(() {
                              answers[1] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५ मिनेट भन्दा कम", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[1],
                          onChanged: (value) {
                            setState(() {
                              answers[1] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५–३० मि.सम्म", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[1],
                          onChanged: (value) {
                            setState(() {
                              answers[1] = value;
                            });
                          },
                        ),
                      ),
                      Text("३० मि.- १ घण्टा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[1],
                          onChanged: (value) {
                            setState(() {
                              answers[1] = value;
                            });
                          },
                        ),
                      ),
                      Text("१ घण्टाभन्दा बढी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "आधारभुत तह (कक्षा ८) सम्म :",
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[2],
                          onChanged: (value) {
                            setState(() {
                              answers[2] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५ मिनेट भन्दा कम", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[2],
                          onChanged: (value) {
                            setState(() {
                              answers[2] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५–३० मि.सम्म", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[2],
                          onChanged: (value) {
                            setState(() {
                              answers[2] = value;
                            });
                          },
                        ),
                      ),
                      Text("३० मि.- १ घण्टा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[2],
                          onChanged: (value) {
                            setState(() {
                              answers[2] = value;
                            });
                          },
                        ),
                      ),
                      Text("१ घण्टाभन्दा बढी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "कक्षा दशसम्म :",
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[3],
                          onChanged: (value) {
                            setState(() {
                              answers[3] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५ मिनेट भन्दा कम", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[3],
                          onChanged: (value) {
                            setState(() {
                              answers[3] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५–३० मि.सम्म", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[3],
                          onChanged: (value) {
                            setState(() {
                              answers[3] = value;
                            });
                          },
                        ),
                      ),
                      Text("३० मि.- १ घण्टा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[3],
                          onChanged: (value) {
                            setState(() {
                              answers[3] = value;
                            });
                          },
                        ),
                      ),
                      Text("१ घण्टाभन्दा बढी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "माध्यामिक तह ( कक्षा १२) :",
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[4],
                          onChanged: (value) {
                            setState(() {
                              answers[4] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५ मिनेट भन्दा कम", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[4],
                          onChanged: (value) {
                            setState(() {
                              answers[4] = value;
                            });
                          },
                        ),
                      ),
                      Text("१५–३० मि.सम्म", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[4],
                          onChanged: (value) {
                            setState(() {
                              answers[4] = value;
                            });
                          },
                        ),
                      ),
                      Text("३० मि.- १ घण्टा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[4],
                          onChanged: (value) {
                            setState(() {
                              answers[4] = value;
                            });
                          },
                        ),
                      ),
                      Text("१ घण्टाभन्दा बढी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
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
              saveFormAsJson();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  duration: Duration(milliseconds: 550),
                  content: Text("विद्यालय जान लाग्ने समय फाराम सेभ भएको छ!"),
                ),
              );
              Future.delayed(Duration(seconds: 1), () {
                Navigator.pop(context);
              });
            },

            child: Text("विद्यालय जान लाग्ने समय फाराम सेभ गर्नुहोस्"),
          ),
        ),
      ),
    );
  }
}
