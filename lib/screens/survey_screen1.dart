import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:survey_test/screens/home_screen.dart';
import 'package:survey_test/widgets/family_widget.dart';
import 'package:survey_test/widgets/form10.dart';
import 'package:survey_test/widgets/form11.dart';
import 'package:survey_test/widgets/form19.dart';
import 'package:survey_test/widgets/form20.dart';
import 'package:survey_test/widgets/form22.dart';
import 'package:survey_test/widgets/form26.dart';
import 'package:survey_test/widgets/form27.dart';
import 'package:survey_test/widgets/form28.dart';
import 'package:survey_test/widgets/form29.dart';
import 'package:survey_test/widgets/form3.dart';
import 'package:survey_test/widgets/form32.dart';
import 'package:survey_test/widgets/form33.dart';
import 'package:survey_test/widgets/form34.dart';
import 'package:survey_test/widgets/form36.dart';
import 'package:survey_test/widgets/form37.dart';
import 'package:survey_test/widgets/form4.dart';
import 'package:survey_test/widgets/form40.dart';
import 'package:survey_test/widgets/form41.dart';
import 'package:survey_test/widgets/form48.dart';
import 'package:survey_test/widgets/form49.dart';
import 'package:survey_test/widgets/form50.dart';
import 'package:survey_test/widgets/form51.dart';
import 'package:survey_test/widgets/form52.dart';
import 'package:survey_test/widgets/form56.dart';
import 'package:survey_test/widgets/form57.dart';
import 'package:survey_test/widgets/form58.dart';
import 'package:survey_test/widgets/form59.dart';
import 'package:survey_test/widgets/form6.dart';
import 'package:survey_test/widgets/form60.dart';
import 'package:survey_test/widgets/form62.dart';
import 'package:survey_test/widgets/form9.dart';
import 'dynamic_form.dart';

class SurveyScreen1 extends StatefulWidget {
  const SurveyScreen1({super.key});

  @override
  State<SurveyScreen1> createState() => _SurveyScreen1State();
}

class _SurveyScreen1State extends State<SurveyScreen1> {
  final CommunicationData communicationData = CommunicationData();

  Map<int, String?> answers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("सर्वेक्षण फाराम"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "1. बितेको २ वर्षभित्र जन्मेका बालबालिकाको विवरण",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DynamicFormScreen()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("जन्म फाराम", style: TextStyle(fontSize: 20)),

                    SizedBox(width: 20),
                    Icon(Icons.arrow_forward_ios_outlined, size: 25),
                  ],
                ),
              ),
              SizedBox(height: 25),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "2. तपाईंलाई बालरोग र खोपहरूको बारेमा जानकारी छ?",
                    style: TextStyle(fontSize: 20, color: Colors.black),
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
                              value: "Yes",
                              groupValue: answers[2],
                              onChanged: (value) {
                                setState(() {
                                  answers[2] = value;
                                });
                              },
                            ),
                          ),
                          Text("छ", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      SizedBox(width: 20),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "No",
                              groupValue: answers[2],
                              onChanged: (value) {
                                setState(() {
                                  answers[2] = value;
                                });
                              },
                            ),
                          ),
                          Text("छैन", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "3. १ वर्ष मुनिका बालबालिकालाई खोप लगाइएको विवरण",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FamilyWidget()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("खोप फाराम", style: TextStyle(fontSize: 20)),

                    SizedBox(width: 20),
                    Icon(Icons.arrow_forward_ios_outlined, size: 25),
                  ],
                ),
              ),
              SizedBox(height: 25),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "4. तपाईंको परिवारमा १८ वर्षभन्दा कम उमेरको सदस्यलाई लामो समयदेखि कुनै रोग छ?",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "Yes",
                              groupValue: answers[4],
                              onChanged: (value) {
                                setState(() {
                                  answers[4] = value;
                                });
                              },
                            ),
                          ),
                          const Text("छ", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "No",
                              groupValue: answers[4],
                              onChanged: (value) {
                                setState(() {
                                  answers[4] = value;
                                });
                              },
                            ),
                          ),
                          const Text("छैन", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                  if (answers[4] == "Yes")
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 40,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Form3()),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "छ भने फाराम भर्नुहोस्",
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 20),
                            Icon(Icons.arrow_forward_ios_outlined, size: 25),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "5. तपाईंको परिवारमा दीर्घ रोगको कारण विगत १० वर्षमा १८ वर्षभन्दा मुनिका कुनै सदस्यको मृत्यु भएको छ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[5],
                          onChanged: (value) {
                            setState(() {
                              answers[5] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[5],
                          onChanged: (value) {
                            setState(() {
                              answers[5] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              if (answers[5] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form4()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),

              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "6. बितेको १ वर्षभित्र तपाईँको परिवारमा ५ वर्ष मुनिका बालबालिकाको मृत्यु भएको छ ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[6],
                          onChanged: (value) {
                            setState(() {
                              answers[6] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[6],
                          onChanged: (value) {
                            setState(() {
                              answers[6] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              if (answers[6] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form6()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: 25),

              Column(
                children: [
                  Text(
                    "7. दुई बालबालिका चिन्ह लगाइएका आयोडिनयुक्त नुन प्रयोग गर्नुभएको छ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[7],
                          onChanged: (value) {
                            setState(() {
                              answers[7] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[7],
                          onChanged: (value) {
                            setState(() {
                              answers[7] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              SizedBox(height: 20),

              Column(
                children: [
                  Text(
                    "8. ५ बर्ष मुनिका बालबालिकाले पोषिलो खाना (दिनको कम्तिमा ३ पटक दुघ, लिटो, भात, फलफुल र सागसव्जी) खान पाउँछन् ? ",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[8],
                          onChanged: (value) {
                            setState(() {
                              answers[8] = value;
                            });
                          },
                        ),
                      ),
                      const Text("पाउँछन्", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[8],
                          onChanged: (value) {
                            setState(() {
                              answers[8] = value;
                            });
                          },
                        ),
                      ),
                      const Text("पाउँदैनन्", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "9. तपाईंको परिवारका १ वर्ष मुनिका र १ वर्ष भन्दा माथि ५ वर्षसम्मका बालबालिकाको त्रैमासिक रूपमा तौल रेखा बनाइएको छ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[9],
                          onChanged: (value) {
                            setState(() {
                              answers[9] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[9],
                          onChanged: (value) {
                            setState(() {
                              answers[9] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              if (answers[9] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form9()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "छ भने ५ वर्ष मुनिका बालबालिकाको तौल (वजन) भर्नुहोस्",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "10. पाँच वर्ष मुनिका र ६ वर्ष देखि १८ वर्ष सम्मका बालबालिका को जन्म दर्ता गराइएको विवरण",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Form10()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("दर्ता फाराम", style: TextStyle(fontSize: 20)),

                    SizedBox(width: 20),
                    Icon(Icons.arrow_forward_ios_outlined, size: 25),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "11. गएको ३ वर्षभित्र तपाईंको परिवारमा कसैको विवाह भएको छ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[10],
                          onChanged: (value) {
                            setState(() {
                              answers[10] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[10],
                          onChanged: (value) {
                            setState(() {
                              answers[10] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              if (answers[10] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form11()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),

              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "12. तपाईंको परिवारका बालबालिकाहरूले कस्तो प्रकारको बालश्रम गरिरहेकाछन्?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "A",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      const Text("बालभरीया", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "B",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: const Text(
                          "घरेलु बालश्रम (अरूको घरमा काम गर्ने)",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "C",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "होटल/पसलमा काम गर्ने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "D",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      const Text("यातायात", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "E",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "कारखाना/उद्योग",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 70),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "F",
                          groupValue: answers[11],
                          onChanged: (value) {
                            setState(() {
                              answers[11] = value;
                            });
                          },
                        ),
                      ),
                      const Text("अन्य...", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "13. बालबालिकाहरू घरबाहिर काम गरेको भए गरेको स्थानमा के कस्तो समस्या भोग्ने गरेका छन्?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "A",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text("गाली/गलौच", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "B",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: const Text(
                          "कुटपिट",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "C",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "खानामा भेदभाव",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "D",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "यौवन स्वास्थ्य समस्या",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "E",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "मानसिक/साइकोलोजिकल तनाव",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "F",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "खेलमा भेदभाव वा खेल्न नदिने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "G",
                          groupValue: answers[12],
                          onChanged: (value) {
                            setState(() {
                              answers[12] = value;
                            });
                          },
                        ),
                      ),
                      const Text("अन्य...", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "14. तपाईंको परिवारमा बालबालिकाले कमजोरी गरेमा के गर्नुहुन्छ?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "A",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      const Text("गाली/गलौच", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "B",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: const Text(
                          "कुटपिट",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "C",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "खानामा बन्देज",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "D",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "कोठामा थुन्ने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "E",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      const Text("सम्झाउने", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "F",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "हेप्ने, निन्दा गर्ने वा मानसिक/साइकोलोजिकल तनाव दिने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "G",
                          groupValue: answers[13],
                          onChanged: (value) {
                            setState(() {
                              answers[13] = value;
                            });
                          },
                        ),
                      ),
                      const Text("अन्य...", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "15. तपाईंको घरमा छोरा र छोरीमा कुनै फरक व्यवहार गर्ने भएको छ ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[14],
                          onChanged: (value) {
                            setState(() {
                              answers[14] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[14],
                          onChanged: (value) {
                            setState(() {
                              answers[14] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              if (answers[14] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,

                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 10),
                          Text(
                            "छ भने,",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "A",
                              groupValue: answers[15],
                              onChanged: (value) {
                                setState(() {
                                  answers[15] = value;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "शिक्षामा",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "B",
                              groupValue: answers[15],
                              onChanged: (value) {
                                setState(() {
                                  answers[15] = value;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "खानपिनमा",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "C",
                              groupValue: answers[15],
                              onChanged: (value) {
                                setState(() {
                                  answers[15] = value;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "घरायसी काममा",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "D",
                              groupValue: answers[15],
                              onChanged: (value) {
                                setState(() {
                                  answers[15] = value;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "पोशाकमा",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "E",
                              groupValue: answers[15],
                              onChanged: (value) {
                                setState(() {
                                  answers[15] = value;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "अन्य…",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "16. तपाईंको परिवारका बालबालिकाले विद्यालयमा गल्ती गरेमा विद्यालयमा कस्तो दण्ड पाउँछन्?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "A",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "हात उठाएर उभ्याउने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "B",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: const Text(
                          "कुटपिट",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "C",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "क्लासबाट निस्कासन",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "D",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "बेन्चमा उभ्याउने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "E",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "शौचालयमा थुन्ने",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "F",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गाली गर्ने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "G",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "हेप्ने, निन्दा गर्ने वा मानसिक/साइकोलोजिकल तनाव दिने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "H",
                          groupValue: answers[16],
                          onChanged: (value) {
                            setState(() {
                              answers[16] = value;
                            });
                          },
                        ),
                      ),
                      const Text("अन्य...", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "17. तपाईंको परिवारका बालबालिकामा यौन शोषणको कुनै घटना भएको छ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[17],
                          onChanged: (value) {
                            setState(() {
                              answers[17] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[17],
                          onChanged: (value) {
                            setState(() {
                              answers[17] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "18. एक वर्षभित्र तपाईंको परिवारमा महिला तथा बालबालिका माथि हिंसा तथा सामाजिक कुरीतिसँग सम्बन्धित निम्नमध्ये कुनै घटना घटेका छन् वा छैनन्?",
                    textAlign: TextAlign.justify,

                    style: TextStyle(
                      fontSize: 20,
                      height: 1.5,
                      letterSpacing: 0.6,
                      wordSpacing: 0.6,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "A",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "दाइजोसम्बन्धी हिंसा",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "B",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: const Text(
                          "बहुविवाह",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "C",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "घरायसी हिंसा",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "D",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      const Text("बालविवाह", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "E",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      const Text("बलात्कार", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "F",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "महिला/बालबालिका बेचबिखन",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "G",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "छाउपडी प्रथा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "H",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "बहुपति प्रथा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "I",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "देउकी प्रथा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "J",
                          groupValue: answers[18],
                          onChanged: (value) {
                            setState(() {
                              answers[18] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "माथिका कुनै पनि घटना नभएको",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),

              Column(
                children: [
                  Text(
                    "19. तपाईंको परिवारको कुनै बालबालिका बालगृह वा कुनै संस्थामा बसेका छन् ?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[19],
                          onChanged: (value) {
                            setState(() {
                              answers[19] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[19],
                          onChanged: (value) {
                            setState(() {
                              answers[19] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              if (answers[19] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form19()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "20. तपाईंको परिवारको कुनै बालबालिका सडक बालबालिकाको रूपमा रहेका छन्?",
                    style: TextStyle(fontSize: 20),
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
                          value: "Yes",
                          groupValue: answers[20],
                          onChanged: (value) {
                            setState(() {
                              answers[20] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[20],
                          onChanged: (value) {
                            setState(() {
                              answers[20] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),

              if (answers[20] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form20()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: 25),

              Row(
                children: [
                  Text(
                    "21. तपाईंलाई बाल अधिकारको बारेमा जानकारी छ?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[21],
                          onChanged: (value) {
                            setState(() {
                              answers[21] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[21],
                          onChanged: (value) {
                            setState(() {
                              answers[21] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Some",
                          groupValue: answers[21],
                          onChanged: (value) {
                            setState(() {
                              answers[21] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "केही कुरा सुनेको छु",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "22. तपाईंको परिवारका कुनै बालबालिकामा लागू पदार्थको दुर्व्यसन सम्बन्धी लत लागेको छ वा छैन?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[22],
                          onChanged: (value) {
                            setState(() {
                              answers[22] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[22],
                          onChanged: (value) {
                            setState(() {
                              answers[22] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              if (answers[22] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Form22()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "छ भने फाराम भर्नुहोस्",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios_outlined, size: 25),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: 25),
              Column(
                children: [
                  Text(
                    "23. तपाईंले बालबालिकालाई वर्षमा कति जोर लुगा दिनुहुन्छ? (सदर)",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[23],
                          onChanged: (value) {
                            setState(() {
                              answers[23] = value;
                            });
                          },
                        ),
                      ),
                      const Text("१ जोर", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[23],
                          onChanged: (value) {
                            setState(() {
                              answers[23] = value;
                            });
                          },
                        ),
                      ),
                      const Text("२ जोर", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[23],
                          onChanged: (value) {
                            setState(() {
                              answers[23] = value;
                            });
                          },
                        ),
                      ),
                      const Text("३ जोर", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[23],
                          onChanged: (value) {
                            setState(() {
                              answers[23] = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "४ जोर वा सोभन्दा बढी",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    "24. बालबालिका बस्ने र पढ्ने कोठा अलग्गै छ ?",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[24],
                          onChanged: (value) {
                            setState(() {
                              answers[24] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[24],
                          onChanged: (value) {
                            setState(() {
                              answers[24] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "25. मानिस बस्ने घर (मुख्य घर) र गाईबस्तुहरू बाँध्ने गोठ अलग्गै छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[25],
                          onChanged: (value) {
                            setState(() {
                              answers[25] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[25],
                          onChanged: (value) {
                            setState(() {
                              answers[25] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "some",
                          groupValue: answers[25],
                          onChanged: (value) {
                            setState(() {
                              answers[25] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गोठ अलग्गै भए पनि गोठमाथि पनि सुत्ने गरिएको छ",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "26. तपाईंको परिवारमा बाल विकास केन्द्र वा पूर्व-प्राथमिक विद्यालयमा जाने ३ देखि ४ वर्षसम्मका बालबालिकाको संख्या कति छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form26()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "27. पारिवारिक शैक्षिक स्थिति",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form27()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "28. विद्यालयमा अध्ययन गरिरहेका बालबालिकाको विवरण",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form28()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "29. घरबाट विद्यालय जान लाग्ने समय ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form29()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "30. तपाईको बालवालिका पढ्ने विद्यालयमा बालमैत्री शौचालय छ ? ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[30],
                          onChanged: (value) {
                            setState(() {
                              answers[30] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[30],
                          onChanged: (value) {
                            setState(() {
                              answers[30] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              if (answers[30] == "Yes")
                SizedBox(
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: TextField(
                    keyboardType: TextInputType.number,

                    decoration: const InputDecoration(
                      border: UnderlineInputBorder(),
                      hintText: "छ भने भएको सख्या",
                      isDense: true,
                      contentPadding: EdgeInsets.all(10),
                    ),
                  ),
                ),

              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "31. तपाईंको परिवारका बालबालिका पढ्ने विद्यालयमा अपाङ्गता भएका विद्यार्थीका लागि  विशेष शिक्षाको सुविधा छ ?  ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[31],
                          onChanged: (value) {
                            setState(() {
                              answers[31] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[31],
                          onChanged: (value) {
                            setState(() {
                              answers[31] = value;
                            });
                          },
                        ),
                      ),
                      const Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Dont Know",
                          groupValue: answers[31],
                          onChanged: (value) {
                            setState(() {
                              answers[31] = value;
                            });
                          },
                        ),
                      ),
                      const Text("थाहा छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "32. विद्यालय भर्ना नभएका बालबालिकाको संख्या",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form32()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "33. बीचैमा विद्यालय जान छोडेका ६ - १५ वर्ष उमेरसमूहका बालबालिकाहरुका संख्या र कारण  ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form33()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "34. अनौपचारिक शिक्षामा बाल (विद्यालय शिक्षाबाट वंचित (१० देखि १४ वर्ष सम्मका)) सहभागिता",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form34()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "35. परिवारमा बालबालिकासँग सम्बन्धित कुनै विषयमा निर्णय गर्दा उनीहरुलाई पनि सहभागी गराउने गर्नु भएको छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "yes",
                          groupValue: answers[35],
                          onChanged: (value) {
                            setState(() {
                              answers[35] = value;
                            });
                          },
                        ),
                      ),
                      Text("गराउने गरेको छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[35],
                          onChanged: (value) {
                            setState(() {
                              answers[35] = value;
                            });
                          },
                        ),
                      ),
                      Text(" गराउने गरेको छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "36. तपाईंको परिवारका बालबालिकाहरु बाल क्लव-संगठन आदिमा आबद्धता रहेका छन् ?  (सकेसम्म सम्बन्धित बालबालिकाहरुसँग पनि सोध्ने) ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form36()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "37. तपाईका घरका १८ वर्षभन्दा कम उमेरका कतिजना बालबालिका देहायको निकायमा प्रतिनिधि वा सदस्य रहेका छन् ? ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form37()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "38. तपाईको परिवारका कुनै सदस्य स्थानीय कुनै संघसंस्था वा समूहमा आवद्ध हुनुहुन्छ ? ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("सामुदायिक संस्था", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("कृषक समूह", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "सामुदायिक वन उपभोक्ता समूह",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("सहकारी संस्था", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "नागरिक सचेतना केन्द्र",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("परम्परागत समूह", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "7",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "अन्य (नागरिक मञ्च, विधबन्न समिति...)",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "8",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("प्यारालिगल कमिटि", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "9",
                          groupValue: answers[38],
                          onChanged: (value) {
                            setState(() {
                              answers[38] = value;
                            });
                          },
                        ),
                      ),
                      Text("कुनैमा पनि नरहेको", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "39. तपाई कहिल्यै प्यारालिगल कमिटिमा जानु भएको छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "yes",
                          groupValue: answers[39],
                          onChanged: (value) {
                            setState(() {
                              answers[39] = value;
                            });
                          },
                        ),
                      ),
                      Text("छु", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[39],
                          onChanged: (value) {
                            setState(() {
                              answers[39] = value;
                            });
                          },
                        ),
                      ),
                      Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              if (answers[39] == 'yes')
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("यदि छ भने किन?", style: TextStyle(fontSize: 20)),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "1",
                                groupValue: answers[40],
                                onChanged: (value) {
                                  setState(() {
                                    answers[40] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "कमिटिले संचालन  गर्ने जनचेतनामुलक कार्यक्रममा भाग लिन",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "2",
                                groupValue: answers[40],
                                onChanged: (value) {
                                  setState(() {
                                    answers[40] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "बाल विवाह, बालवालिकामाथि भएका दुव्र्यवहार, बाल हिंसा, बालश्रम जस्ता विषयमा उजुर गर्न",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "3",
                                groupValue: answers[40],
                                onChanged: (value) {
                                  setState(() {
                                    answers[40] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "महिलामाथि हुने हिंसा र दुव्र्यवहार सम्वन्धी विषयमा उजुर गर्न ",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "यदि तपाईले कुनै उजुर गर्नुभएको भए प्यारालिगल कमिटि को काम कारवाहि प्रति तपाई सन्तुष्ट हुनहुन्छ? ",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Row(
                              children: [
                                Transform.scale(
                                  scale: 1.25,
                                  child: Radio<String>(
                                    value: "Yes",
                                    groupValue: answers[41],
                                    onChanged: (value) {
                                      setState(() {
                                        answers[41] = value;
                                      });
                                    },
                                  ),
                                ),
                                const Text(
                                  "छु",
                                  style: TextStyle(fontSize: 20),
                                ),
                              ],
                            ),

                            Row(
                              children: [
                                Transform.scale(
                                  scale: 1.25,
                                  child: Radio<String>(
                                    value: "No",
                                    groupValue: answers[41],
                                    onChanged: (value) {
                                      setState(() {
                                        answers[41] = value;
                                      });
                                    },
                                  ),
                                ),
                                const Text(
                                  "छैन",
                                  style: TextStyle(fontSize: 20),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "40. परिवारका सदस्यहरुको जनचेतनामूलक तालीम (स्वास्थ्य, सुरक्षित मातृत्व, परिवार नियोजन, सशक्तीकरण, लैंगिक समविकास, बाल विकास, संस्थागत नेतृत्व, खानेपानी तथा सरसफाई, उपभोक्ता समिति, बाल अधिकार, बाल संरक्षण, आदि) प्राप्त गरेको विवरण",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form40()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "41. परिवारका सदस्यहरुको व्यवसायिक (जे.टि.ए. कृषि वा पशु, विद्युत जडान, कम्प्युटर, मेकानिक्स, सिलाई वुनाई,आदि)तालिम प्राप्त गरेको विवरण",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form41()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "42. परिवारको मुख्यपेशा",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "कृषि/पशुपालन/फलफुल खेती",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text("ज्याला/मजदुरी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text("व्यापार व्यवसाय", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text(
                        "विप्रेषण (विदेशबाट पठाएको रकम)",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text("सेवा/नोकरी", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[42],
                          onChanged: (value) {
                            setState(() {
                              answers[42] = value;
                            });
                          },
                        ),
                      ),
                      Text("अन्य ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "43. आजभन्दा  पाँच वर्ष पहिले तपाईंको परिवारको कहाँ बसोवास थियो ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[43],
                          onChanged: (value) {
                            setState(() {
                              answers[43] = value;
                            });
                          },
                        ),
                      ),
                      Text("अन्यत्र स्थानमा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[43],
                          onChanged: (value) {
                            setState(() {
                              answers[43] = value;
                            });
                          },
                        ),
                      ),
                      Text("यसै स्थानमा", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              if (answers[43] == "1")
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "अन्यत्र स्थानबाट आएको भए यहाँ किन आउनु भएको ?",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "1",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "सहरी सुविधाको लागि",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "2",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "द्वन्दका कारण",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "3",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "खेतीपाती गर्न",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "4",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "व्यापार व्यवसाय गर्न",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "5",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "बैवाहिक सम्बन्ध भएर",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "6",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "रोजगारीका लागि",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "7",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "प्राकृतिक विपत्तिबाट",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "8",
                                groupValue: answers[44],
                                onChanged: (value) {
                                  setState(() {
                                    answers[44] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "अन्य",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "44. घरको अवस्था: (एकभन्दा बढी घर भएमा मूल घरको विवरणका आधारमा चिन्ह लगाउने)",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[45],
                          onChanged: (value) {
                            setState(() {
                              answers[45] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "खर वा फुसको छानो भएको ",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[45],
                          onChanged: (value) {
                            setState(() {
                              answers[45] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "जस्ता पाताको छानो भएको",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[45],
                          onChanged: (value) {
                            setState(() {
                              answers[45] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "टायल, झिँगटी वा स्लेटको छानो भएको",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[45],
                          onChanged: (value) {
                            setState(() {
                              answers[45] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "घर ढलान भएको",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "45. तपाईको घरमा वत्तीको मुख्य स्रोत के हो ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "मट्टीतेल",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "जेनेरेटर",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गोवरग्याँस",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "सोलार",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "पानी घट्ट तथा लघु जलविद्युत",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "राष्ट्रिय प्रसारणको विजुली",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "7",
                          groupValue: answers[46],
                          onChanged: (value) {
                            setState(() {
                              answers[46] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "अन्य",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "46. तपाईंको घरमा खाना पकाउन प्रयोग हुने प्रमुख इन्धन कुन हो ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "दाउरा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गुइठा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गोवरग्याँस",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "मट्टीतेल",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "एल.पि.ग्याँस",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "विद्युत",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "7",
                          groupValue: answers[47],
                          onChanged: (value) {
                            setState(() {
                              answers[47] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "अन्य",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "47. तपाईंको घरमा कस्तो प्रकारको चुल्हो प्रयोग गर्नुहुन्छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "अँगेनो वा माटोको चुल्हो",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "धुँवारहित चुल्हो",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "भुसे चुल्हो",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "विद्युत चुल्हो (हिटर)",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "ग्याँस चुल्हो",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[48],
                          onChanged: (value) {
                            setState(() {
                              answers[48] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "अन्य",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              Form48(data: communicationData),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "49. तपाईंको परिवारका सदस्यहरु कुन कुन पेशा (रोजगारी) मा संलग्न हुनुहुन्छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form49()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "50. तपाईंको परिवारका कुनै सदस्य रोजगारीका लागि घरबाट विदेश गएका छन् भने तलको विवरण दिनुहोस",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form50()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("फाराम भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "51. तपाईको परिवारमा १८ वर्षभन्दा कम उमेरका शारीरिक तथा मानसिक हिसाबले अपांगता भएका सदस्यहरु भएमा तलको विवरण दिनुहोस् ।  ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form51()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "52. तपाईंको परिवारको वार्षिक आम्दानी र खर्चको विवरण दिनुहोस् ।  ",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form52()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.justify,
                      "53. तपाईंको परिवारलाई आफ्नो उत्पादन÷आम्दानीले वर्षमा कति महिना खान पुग्छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[53],
                          onChanged: (value) {
                            setState(() {
                              answers[53] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "३ महिनाभन्दा कम खान पुग्ने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[53],
                          onChanged: (value) {
                            setState(() {
                              answers[53] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "३ - ६ महिना खान पुग्ने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[53],
                          onChanged: (value) {
                            setState(() {
                              answers[53] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "६ - ९ महिना खान पुग्ने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[53],
                          onChanged: (value) {
                            setState(() {
                              answers[53] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "९ - १२ महिना खान पुग्ने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[53],
                          onChanged: (value) {
                            setState(() {
                              answers[53] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "वचत हुने",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "54. तपाईको परिवारमा कसैले ऋण लिएको छ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "yes",
                          groupValue: answers[54],
                          onChanged: (value) {
                            setState(() {
                              answers[54] = value;
                            });
                          },
                        ),
                      ),
                      Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[54],
                          onChanged: (value) {
                            setState(() {
                              answers[54] = value;
                            });
                          },
                        ),
                      ),
                      Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              if (answers[54] == 'yes')
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "यदि छ भने ऋण कहाँबाट लिनुभयो ?",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "1",
                                groupValue: answers[55],
                                onChanged: (value) {
                                  setState(() {
                                    answers[55] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "बैंक वा वित्तीय संस्था",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "2",
                                groupValue: answers[55],
                                onChanged: (value) {
                                  setState(() {
                                    answers[55] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "सहकारी संस्था",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "3",
                                groupValue: answers[55],
                                onChanged: (value) {
                                  setState(() {
                                    answers[55] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "समूह वा सामुदायिक संस्था",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "4",
                                groupValue: answers[55],
                                onChanged: (value) {
                                  setState(() {
                                    answers[55] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "साहु महाजन",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "5",
                                groupValue: answers[55],
                                onChanged: (value) {
                                  setState(() {
                                    answers[55] = value;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: const Text(
                                "अन्य",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "55. ऋण लिएको भए कुन उद्देश्यका लागि लिनु भएको हो ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "1",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "घरायसी कार्य वा घर खर्च",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "2",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "कृषि तथा पशुपालन व्यवसाय गर्न",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "3",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "उद्योग व्यापार",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "4",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "बैदेशिक रोजगारी",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "5",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "सामाजिक तथा धार्मिक कार्य गर्न  ",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "6",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "शिक्षा",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "7",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "औषधि उपचार",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "8",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "विवाह, व्रतवन्ध वा यस्तै व्यावहारिक खर्च",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "9",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "गोवर ग्याँस, सोलार, विजुली आदि राख्न",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "10",
                          groupValue: answers[56],
                          onChanged: (value) {
                            setState(() {
                              answers[56] = value;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: const Text(
                          "अन्य",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "56. तपाईंको परिवारमा निम्न कार्यहरु प्रायः कसले गर्दछ ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form56()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "57. तपाईको वार्षिक रुपमा अन्नवाली, तरकारी वाली, फलफूल आदि उत्पादनको अवस्था के कस्तो छ ?",
                      style: TextStyle(
                        fontSize: 20,
                        height: 1.5,
                        wordSpacing: 1.5,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form57()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "58. परिवारको पशु धन तथा सोबाट हुने उत्पादन",
                      style: TextStyle(
                        fontSize: 20,
                        height: 1.5,
                        wordSpacing: 1.5,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form58()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "59. पाँच वर्षमुनिका बालबालिकालाई वर्षको २ पटक भिटामिन ए, जुकाको औषधी र पोलियो थोपा खुवाएको विवरण",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form59()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "60. बितेको १ वर्षभित्रको तपाईको परिवारमा रहेका गर्भवती महिलाको स्वास्थ्य अवस्था बारे जानकारी :",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Form60()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("विवरण भर्नुहोस्", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_ios_outlined, size: 25),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "61. तपाईको परिवारमा एच्आईभी संक्रमित आमावाट जन्मेका बालवालिका छन्?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "yes",
                          groupValue: answers[60],
                          onChanged: (value) {
                            setState(() {
                              answers[60] = value;
                            });
                          },
                        ),
                      ),
                      Text("छन्", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[60],
                          onChanged: (value) {
                            setState(() {
                              answers[60] = value;
                            });
                          },
                        ),
                      ),
                      Text("छैनन्", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              if (answers[60] == 'yes')
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "उनीहरुले ARV Prophylaxis पाएका छन् ?",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "Yes",
                                groupValue: answers[61],
                                onChanged: (value) {
                                  setState(() {
                                    answers[61] = value;
                                  });
                                },
                              ),
                            ),

                            Text("छन्", style: TextStyle(fontSize: 20)),
                          ],
                        ),

                        Row(
                          children: [
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "2",
                                groupValue: answers[61],
                                onChanged: (value) {
                                  setState(() {
                                    answers[61] = value;
                                  });
                                },
                              ),
                            ),
                            Text("छैनन् ", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "62. तपाईको परिवारका १८ वर्षसम्मका बालबालिका अरुको घरमा काम गर्न बसेका छन् ?",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "yes",
                          groupValue: answers[62],
                          onChanged: (value) {
                            setState(() {
                              answers[62] = value;
                            });
                          },
                        ),
                      ),
                      Text("छ", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "No",
                          groupValue: answers[62],
                          onChanged: (value) {
                            setState(() {
                              answers[62] = value;
                            });
                          },
                        ),
                      ),
                      Text("छैन", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              if (answers[62] == 'yes')
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("यदि छन् भने", style: TextStyle(fontSize: 20)),

                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              labelText: 'बालक संख्या',
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              labelText: 'बालिका संख्या',
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              labelText: 'तेस्रो लिङ्गी संख्या',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    SizedBox(
                      width: MediaQuery.of(context).size.width - 40,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Form62()),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "विवरण भर्नुहोस्",
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 20),
                            Icon(Icons.arrow_forward_ios_outlined, size: 25),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: Text(
                        "पछाडि जानुहोस्",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  Flexible(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SurveyScreen1(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),

                      child: Text(
                        "फाराम पेश गर्नुहोस्",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
