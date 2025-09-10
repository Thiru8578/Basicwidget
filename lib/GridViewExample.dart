import 'package:flutter/material.dart';

class gridViewExample extends StatefulWidget {
  const gridViewExample({super.key});

  @override
  State<gridViewExample> createState() => _gridViewExampleState();
}

class _gridViewExampleState extends State<gridViewExample> {
  final List<String> items = List.generate(100, (index) => "Item $index");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Grid View Exampel"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      // body: GridView.count(
      //   crossAxisCount: 10,
      //   crossAxisSpacing: 10,
      //   mainAxisSpacing: 10,
      //   children: List.generate(items.length, (index) {
      //     return Container(
      //       child: Text(items[index]),
      //       decoration: BoxDecoration(color: Colors.red),
      //     );
      //   }),
      // ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 20,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: items.length,
        itemBuilder: (context, item) {
          return Container(color: Colors.orange, child: Text(items[item]));
        },
      ),
    );
  }
}
