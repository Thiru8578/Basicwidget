import 'package:flutter/material.dart';

class listViewExample extends StatefulWidget {
  const listViewExample({super.key});

  @override
  State<listViewExample> createState() => _listViewExampleState();
}

class _listViewExampleState extends State<listViewExample> {
  final List<String> items = List.generate(100, (index) => "Item $index");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView Example'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      // body: ListView(
      //   children: items.map((item) => ListTile(title: Text(item))).toList(),
      // ),
      // body: ListView(
      //   children: [
      //     ListTile(
      //       leading: Icon(Icons.person),
      //       title: Text("Person 1"),
      //       subtitle: Text("SubTitle Person1"),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person),
      //       title: Text("Person 1"),
      //       subtitle: Text("SubTitle Person1"),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person),
      //       title: Text("Person 1"),
      //       subtitle: Text("SubTitle Person1"),
      //     ),
      //   ],
      // ),
      body: ListView.builder(
        scrollDirection: Axis.vertical,
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text("Person $index"),
          );
        },
      ),
    );
  }
}
