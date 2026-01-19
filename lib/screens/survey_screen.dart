import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:survey_test/screens/check_answers_screen.dart';
import 'package:survey_test/screens/survey_screen1.dart';

import 'package:survey_test/widgets/form5.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  Map<int, Map<String, dynamic>> answers = {};

  void saveDraft() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    Map<String, Map<String, String>> encodableAnswers = {};
    answers.forEach((key, value) {
      encodableAnswers[key.toString()] = value.map(
        (k, v) => MapEntry(k, v.toString()),
      );
    });

    prefs.setString('survey_draft', jsonEncode(encodableAnswers));
  }

  void loadDraft() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? draft = prefs.getString('survey_draft');
    if (draft != null) {
      Map<String, dynamic> decoded = jsonDecode(draft);
      setState(() {
        answers = decoded.map((key, value) {
          return MapEntry(int.parse(key), Map<String, dynamic>.from(value));
        });
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadDraft();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "सर्वेक्षण फाराम",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "अनुसूची १",
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "घरधुरी सर्वेक्षण फारम",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      wordSpacing: 2.5,
                      letterSpacing: 0.9,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    "(दफा १० (३) ख सँग सम्बन्धित)",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "परिवार र व्यक्तिको गणना गर्दा अक्सर बसोवास गरेको ठाँउबाट गर्नुपर्दछ । उत्तर लेख्दा चिन्ह लगाउने ठाउँमा उपयुक्त संकेतमा गोलो चिन्ह  लगाउनु पर्दछ। लेख्नु पर्ने भएमा स्पष्ट अक्षर वा अंकमा लेख्नु पर्दछ । कोडहरु लेख्नु पर्ने ठाउँमा स्पष्ट अंक वा अक्षरमा लेख्नुपर्दछ ।",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    children: [
                      Text("वडा नं.", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(5),
                          ),
                          onChanged: (value) {
                            answers[100] = {
                              "question": "वडा नं.",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                      SizedBox(width: 10),

                      Text("बस्ती कोड नं.", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(5),
                          ),
                          onChanged: (value) {
                            answers[101] = {
                              "question": "बस्ती कोड नं.",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text("बस्तीको नाम", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(5),
                          ),
                          onChanged: (value) {
                            answers[102] = {
                              "question": "बस्तीको नाम",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Text("घर क्र.सं.", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(5),
                          ),
                          onChanged: (value) {
                            answers[103] = {
                              "question": "घर क्र.सं.",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text("परिवार क्र.सं", style: TextStyle(fontSize: 20)),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.all(5),
                          ),
                          onChanged: (value) {
                            answers[104] = {
                              "question": "परिवार क्र.सं",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                ],
              ),
              SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "1. परिवार मूलीको नाम:",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(5),
                    ),
                    onChanged: (value) {
                      answers[105] = {
                        "question": "परिवार मूलीको नाम:",
                        "answer": value,
                      };
                    },
                  ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Text("लिङ्ग:", style: TextStyle(fontSize: 20)),

                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "Male",
                              groupValue: answers[1]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[1] = {
                                    "question": "लिङ्ग",
                                    "answer": value,
                                    "label": "पुरुष",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text("पुरुष", style: TextStyle(fontSize: 20)),
                        ],
                      ),

                      const SizedBox(width: 20),

                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "Female",
                              groupValue: answers[1]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[1] = {
                                    "question": "लिङ्ग",
                                    "answer": value,
                                    "label": "महिला",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text("महिला", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("2. जाति:", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(5),
                    ),
                    onChanged: (value) {
                      answers[106] = {"question": "जाति:", "answer": value};
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("3. धर्म:", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(5),
                    ),
                    onChanged: (value) {
                      answers[107] = {"question": "धर्म:", "answer": value};
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("4. मातृभाषा:", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(5),
                    ),
                    onChanged: (value) {
                      answers[108] = {"question": "मातृभाषा", "answer": value};
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("5. परिवार संख्या:", style: TextStyle(fontSize: 20)),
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
                          MaterialPageRoute(
                            builder: (_) => Form5(answers: answers),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "फाराम भर्नुहोस्",
                            style: TextStyle(fontSize: 20),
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
                          "6. तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                          style: TextStyle(fontSize: 20, color: Colors.black),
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
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label": "पाइपको धाराको पानी प्रयोग गर्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "पाइपको धाराको पानी प्रयोग गर्ने",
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
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label": "ट्यूबवेलको पानी प्रयोग गर्ने ",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "ट्यूबवेलको पानी प्रयोग गर्ने ",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label":
                                        "इनार, कुवा, जरुवाको पानी प्रयोग गर्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "इनार, कुवा, जरुवाको पानी प्रयोग गर्ने",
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
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label":
                                        "नदी, कुलो, नहर, पोखरीको पानी प्रयोग गर्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "नदी, कुलो, नहर, पोखरीको पानी प्रयोग गर्ने",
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
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label":
                                        "आकाशे पानी संकलन गरी प्रयोग गर्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "आकाशे पानी संकलन गरी प्रयोग गर्ने",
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
                              groupValue: answers[6]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[6] = {
                                    "question":
                                        "तपाईको परिवारको खानेपानीको मुख्य स्रोत कुन हो ?",
                                    "answer": value,
                                    "label": "अन्य...",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text("अन्य...", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ],
                  ),
                  if (answers[6] == "6")
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        contentPadding: EdgeInsets.all(15),
                        label: Text("अन्य भए उल्लेख गर्नुहोस्"),
                      ),
                      onChanged: (value) {
                        answers[109] = {
                          "question": "खानेपानीको अन्य मुख्य स्रोत",
                          "answer": value,
                        };
                      },
                    ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        "7. खानेपानी ल्याउन (जाँदा आउँदा) लाग्ने समय ?",
                        style: TextStyle(fontSize: 20, color: Colors.black),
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
                              groupValue: answers[7]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[7] = {
                                    "question":
                                        "खानेपानी ल्याउन (जाँदा आउँदा) लाग्ने समय ?",
                                    "answer": value,
                                    "label": "घरैमा भएको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "घरैमा भएको",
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
                              groupValue: answers[7]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[7] = {
                                    "question":
                                        "खानेपानी ल्याउन (जाँदा आउँदा) लाग्ने समय ?",
                                    "answer": value,
                                    "label": "१५  मिनेटसम्मको दुरीमा",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "१५  मिनेटसम्मको दुरीमा",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[7]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[7] = {
                                    "question":
                                        "खानेपानी ल्याउन (जाँदा आउँदा) लाग्ने समय ?",
                                    "answer": value,
                                    "label": "१५ - ३० मिनेटको दुरीमा",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "१५ - ३० मिनेटको दुरीमा",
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
                              groupValue: answers[7]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[7] = {
                                    "question":
                                        "खानेपानी ल्याउन (जाँदा आउँदा) लाग्ने समय ?",
                                    "answer": value,
                                    "label": "३० मिनेटभन्दा बढी समय लाग्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "३० मिनेटभन्दा बढी समय लाग्ने",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "8. खानेपानीको घरायसी रुपमा कसरी प्रशोधन गर्ने गरिएको छ ।",
                    style: TextStyle(fontSize: 20, color: Colors.black),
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
                              groupValue: answers[8]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[8] = {
                                    "question":
                                        "खानेपानीको घरायसी रुपमा कसरी प्रशोधन गर्ने गरिएको छ ।",
                                    "answer": value,
                                    "label":
                                        "प्रर्णाली बाट नै सुरक्षित खानेपानी आउने गरेको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "प्रर्णाली बाट नै सुरक्षित खानेपानी आउने गरेको",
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
                              groupValue: answers[8]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[8] = {
                                    "question":
                                        "खानेपानीको घरायसी रुपमा कसरी प्रशोधन गर्ने गरिएको छ ।",
                                    "answer": value,
                                    "label": "सधै उमालेर प्रयोग गर्ने गरेको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "सधै उमालेर प्रयोग गर्ने गरेको",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[8]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[8] = {
                                    "question":
                                        "खानेपानीको घरायसी रुपमा कसरी प्रशोधन गर्ने गरिएको छ ।",
                                    "answer": value,
                                    "label": "सुरक्षित फिल्टर जडान गरिएको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "सुरक्षित फिल्टर जडान गरिएको",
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
                              groupValue: answers[8]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[8] = {
                                    "question":
                                        "खानेपानीको घरायसी रुपमा कसरी प्रशोधन गर्ने गरिएको छ ।",
                                    "answer": value,
                                    "label": "केहि नरहेको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "केहि नरहेको",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "9. खानेपानीको गुणस्तर पानीजन्य रोगब्याधी बिगत १ बर्षमा",
                          style: TextStyle(fontSize: 20, color: Colors.black),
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
                              groupValue: answers[9]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[9] = {
                                    "question":
                                        "खानेपानीको गुणस्तर पानीजन्य रोगब्याधी बिगत १ बर्षमा",
                                    "answer": value,
                                    "label": "घरमा कसैलाई झाडापखाला नलागेको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "घरमा कसैलाई झाडापखाला नलागेको",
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
                              groupValue: answers[9]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[9] = {
                                    "question":
                                        "खानेपानीको गुणस्तर पानीजन्य रोगब्याधी बिगत १ बर्षमा",
                                    "answer": value,
                                    "label":
                                        "घरका सदस्यहरु बर्षमा कम्तीमा १ पटक झाडा पखाला बाट विरामी भएको",
                                  };
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "घरका सदस्यहरु बर्षमा कम्तीमा १ पटक झाडा पखाला बाट विरामी भएको",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[9]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[9] = {
                                    "question":
                                        "खानेपानीको गुणस्तर पानीजन्य रोगब्याधी बिगत १ बर्षमा",
                                    "answer": value,
                                    "label":
                                        "घरका सदस्यहरु बर्षमा कम्तीमा २ पटक झाडा पखाला बाट विरामी भएको",
                                  };
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "घरका सदस्यहरु बर्षमा कम्तीमा २ पटक झाडा पखाला बाट विरामी भएको",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "4",
                              groupValue: answers[9]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[9] = {
                                    "question":
                                        "खानेपानीको गुणस्तर पानीजन्य रोगब्याधी बिगत १ बर्षमा",
                                    "answer": value,
                                    "label":
                                        "घरका सदस्यहरु बर्षमा कम्तीमा ३ वा बढी पटक झाडा पखाला बाट विरामी भएको",
                                  };
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: const Text(
                              "घरका सदस्यहरु बर्षमा कम्तीमा ३ वा बढी पटक झाडा पखाला बाट विरामी भएको",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "10. शौचालयको अवस्था",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),

                  SizedBox(height: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "1",
                              groupValue: answers[10]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[10] = {
                                    "question": "शौचालयको अवस्था",
                                    "answer": value,
                                    "label": "कच्ची",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text("कच्ची", style: TextStyle(fontSize: 20)),
                        ],
                      ),

                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "2",
                              groupValue: answers[10]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[10] = {
                                    "question": "शौचालयको अवस्था",
                                    "answer": value,
                                    "label": "पक्की",
                                  };
                                });
                              },
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              "पक्की",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),

                      if (answers[10] == "2") ...[
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            SizedBox(width: 30),
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "1",
                                groupValue: answers[11]?['answer'],
                                onChanged: (value) {
                                  setState(() {
                                    answers[11] = {
                                      "question": "पक्की",
                                      "answer": value,
                                      "label": "वायोग्यासमा जडान भएको",
                                    };
                                  });
                                },
                              ),
                            ),
                            const Expanded(
                              child: Text(
                                "वायोग्यासमा जडान भएको",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            SizedBox(width: 30),
                            Transform.scale(
                              scale: 1.25,
                              child: Radio<String>(
                                value: "2",
                                groupValue: answers[11]?['answer'],
                                onChanged: (value) {
                                  setState(() {
                                    answers[11] = {
                                      "question": "पक्की",
                                      "answer": value,
                                      "label": "ढलमा शौचालय जडान भएको",
                                    };
                                  });
                                },
                              ),
                            ),
                            const Expanded(
                              child: Text(
                                "ढलमा शौचालय जडान भएको",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                      ],

                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[10]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[10] = {
                                    "question": "शौचालयको अवस्था",
                                    "answer": value,
                                    "label": "शौचालय नभएको",
                                  };
                                });
                              },
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              "शौचालय नभएको",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "11. तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "1",
                              groupValue: answers[12]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[12] = {
                                    "question":
                                        "तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                                    "answer": value,
                                    "label": "साबुनपानी",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "साबुनपानी",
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
                              groupValue: answers[12]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[12] = {
                                    "question":
                                        "तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                                    "answer": value,
                                    "label": "खरानी पानी",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "खरानी पानी",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[12]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[12] = {
                                    "question":
                                        "तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                                    "answer": value,
                                    "label": "पानी मात्र",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "पानी मात्र",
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
                              groupValue: answers[12]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[12] = {
                                    "question":
                                        "तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                                    "answer": value,
                                    "label": "ढुङगा माटो",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "ढुङगा माटो",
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
                              groupValue: answers[12]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[12] = {
                                    "question":
                                        "तपाईको घरमा खानखानु अगाडि, बच्चाको दिसा धोए पछि र शौचालय गएर आएपछि हात के ले धुनुहन्छ ?",
                                    "answer": value,
                                    "label": "केही पनि नगर्ने",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "केही पनि नगर्ने",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "12. परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "1",
                              groupValue: answers[13]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[13] = {
                                    "question":
                                        "परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                                    "answer": value,
                                    "label": "लामा, धामी, झाँक्री",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "लामा, धामी, झाँक्री",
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
                              groupValue: answers[13]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[13] = {
                                    "question":
                                        "परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                                    "answer": value,
                                    "label": "अस्पताल (निजी, सरकारी)",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "अस्पताल (निजी, सरकारी)",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.25,
                            child: Radio<String>(
                              value: "3",
                              groupValue: answers[13]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[13] = {
                                    "question":
                                        "परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                                    "answer": value,
                                    "label": "परंपरागत वैद्य",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "परंपरागत वैद्य",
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
                              groupValue: answers[13]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[13] = {
                                    "question":
                                        "परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                                    "answer": value,
                                    "label": "स्थानीय स्वास्थ्य संस्था / चौकी",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text(
                            "स्थानीय स्वास्थ्य संस्था / चौकी",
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
                              groupValue: answers[13]?['answer'],
                              onChanged: (value) {
                                setState(() {
                                  answers[13] = {
                                    "question":
                                        "परिवारको कुनै सदस्य विरामी भएमा उपचारका लागि सबैभन्दा पहिला कहाँ जानुहुन्छ ?",
                                    "answer": value,
                                    "label": "अन्य",
                                  };
                                });
                              },
                            ),
                          ),
                          const Text("अन्य", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ],
                  ),
                  if (answers[13] == "5")
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        contentPadding: EdgeInsets.all(15),
                        label: Text("अन्य भए उल्लेख गर्नुहोस्"),
                      ),
                      onChanged: (value) {
                        answers[110] = {
                          "question":
                              "सदस्य विरामी भएमा उपचारका लागि अन्य कहाँ जानुहुन्छ",
                          "answer": value,
                        };
                      },
                    ),
                  SizedBox(height: 20),

                  Text(
                    "13. नजिकको स्वास्थ्य संस्थामा पुग्न लाग्ने समय",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          "1. स्वास्थ्य चौकी, स्वास्थ्य चौकी, प्राथमिक स्वास्थ्य केन्द्र रहेको स्थान :",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: EdgeInsets.all(5),
                                label: Text("स्वास्थ्य केन्द्र रहेको स्थान"),
                              ),
                              onChanged: (value) {
                                answers[111] = {
                                  "question": "स्वास्थ्य केन्द्र रहेको स्थान",
                                  "answer": value,
                                };
                              },
                            ),
                          ),
                          SizedBox(width: 5),
                          Text("दूरी", style: TextStyle(fontSize: 20)),

                          SizedBox(width: 5),

                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: EdgeInsets.all(5),
                                label: Text("दूरी लेख्नुहोस्"),
                              ),
                              onChanged: (value) {
                                answers[112] = {
                                  "question": "स्वास्थ्य केन्द्रको दूरी",
                                  "answer": value,
                                };
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "र पुग्न लाग्ने समय",
                            style: TextStyle(fontSize: 20),
                          ),
                          SizedBox(width: 5),
                          Flexible(
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: EdgeInsets.all(5),
                                label: Text("समय लेख्नुहोस्"),
                              ),
                              onChanged: (value) {
                                answers[113] = {
                                  "question":
                                      "स्वास्थ्य केन्द्रको पुग्न लाग्ने समय",
                                  "answer": value,
                                };
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "2. अस्पताल रहेको स्थान",
                        style: TextStyle(fontSize: 20),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            contentPadding: EdgeInsets.all(5),
                            label: Text("अस्पताल रहेको स्थान"),
                          ),
                          onChanged: (value) {
                            answers[114] = {
                              "question": "अस्पताल रहेको स्थान",
                              "answer": value,
                            };
                          },
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text("दूरी", style: TextStyle(fontSize: 20)),

                          SizedBox(width: 5),

                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: EdgeInsets.all(5),
                                label: Text("दूरी लेख्नुहोस्"),
                              ),
                              onChanged: (value) {
                                answers[115] = {
                                  "question": "अस्पतालको दूरी",
                                  "answer": value,
                                };
                              },
                            ),
                          ),
                          Text(
                            "  र पुग्न लाग्ने समय",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Flexible(
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: EdgeInsets.all(5),
                                label: Text("समय लेख्नुहोस्"),
                              ),
                              onChanged: (value) {
                                answers[116] = {
                                  "question": "अस्पताल पुग्न लाग्ने समय",
                                  "answer": value,
                                };
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "14. बालबालिका बिरामी पर्दा तुरुन्त उपचार गर्ने आर्थिक क्षमता छ ?",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.25,
                        child: Radio<String>(
                          value: "Yes",
                          groupValue: answers[14]?['answer'],
                          onChanged: (value) {
                            setState(() {
                              answers[14] = {
                                "question":
                                    "बालबालिका बिरामी पर्दा तुरुन्त उपचार गर्ने आर्थिक क्षमता छ ?",
                                "answer": value,
                                "label": "छ",
                              };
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
                          groupValue: answers[14]?['answer'],
                          onChanged: (value) {
                            setState(() {
                              answers[14] = {
                                "question":
                                    "लबालिका बिरामी पर्दा तुरुन्त उपचार गर्ने आर्थिक क्षमता छ ?",
                                "answer": value,
                                "label": "छैन",
                              };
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      print(answers);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckAnswersScreen(answers: answers),
                        ),
                      );
                    },
                    child: Text("Check Answers"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      if ((answers[100]?['answer']?.isEmpty ?? true) ||
                          (answers[102]?['answer']?.isEmpty ?? true)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "कृपया सबै अनिवार्य फिल्ड भर्नुहोस्।",
                            ),
                          ),
                        );
                        return;
                      }

                      saveDraft();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SurveyScreen1()),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      "अगाडि बढ्नुहोस्",
                      style: TextStyle(fontSize: 20),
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
