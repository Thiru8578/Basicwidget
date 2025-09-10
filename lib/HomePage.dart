import 'package:basic/CustomerDetails.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width; // get screen width

    return Scaffold(
      backgroundColor: Colors.yellow, // 👈 background color for entire page
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false, // 👈 ensures NO back arrow
        title: Container(
          width: screenWidth, // full width
          color: Colors.blue, // 👈 title container color
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: const Text(
              "SBI Vehicle Insurance Application",
              style: TextStyle(
                fontFamily: 'Arial',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white, // white text for better contrast
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Please, Click here to start your insurance process",
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                // Navigate to CustomerDetails page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CustomerDetails(),
                  ),
                );
              },
              child: const Text("Start"),
            ),
          ],
        ),
      ),
    );
  }
}
