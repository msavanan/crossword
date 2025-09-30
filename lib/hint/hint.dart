import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Hint extends StatelessWidget {
  const Hint({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.lime.shade200,
      width: MediaQuery.sizeOf(context).width * 0.3,
      height: MediaQuery.sizeOf(context).height * 0.8,
      padding: EdgeInsets.all(8),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HintBuilder(path: 'assets/down.json', title: "Down"),
                  HintBuilder(path: 'assets/across.json', title: "Across"),
                ]),
          ],
        ),
      ),
    );
  }
}

class HintBuilder extends StatelessWidget {
  const HintBuilder({super.key, required this.path, required this.title});
  final String path;
  final String title;

  Future<Map<String, dynamic>> loadJsonData() async {
    String jsonString = await rootBundle.loadString(path);
    Map<String, dynamic> jsonData = json.decode(jsonString);
    return jsonData;
  }

  Future _speak(String speak) async {
    FlutterTts flutterTts = FlutterTts();

    flutterTts.setLanguage("en-US");
    await flutterTts.speak(speak);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: loadJsonData(),
        builder: (BuildContext context,
            AsyncSnapshot<Map<String, dynamic>> snapshot) {
          if (snapshot.hasData) {
            return SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.15 - 32,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                    ...snapshot.data!.entries.map((entry) => GestureDetector(
                        onTap: () {
                          _speak(entry.value);
                        },
                        child: Text('${entry.key}) ${entry.value}') as Widget))
                  ]),
            );
          }
          return Container();
        });
  }
}
