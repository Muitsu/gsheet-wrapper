import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:gsheet_wrapper/data/gsheet/gsheet_database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    try {
      final data = await GsheetDatabase.postings.findAll();
      dev.log("Success fetch data : ${data.length}");
    } catch (e) {
      dev.log("Error fetch data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Data"),
            TextFormField(decoration: InputDecoration(hintText: "")),
            TextFormField(decoration: InputDecoration(hintText: "")),
          ],
        ),
      ),
    );
  }
}
