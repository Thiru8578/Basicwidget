import 'package:basic/VehicleDetalis.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'HomePage.dart';

class CustomerDetails extends StatefulWidget {
  const CustomerDetails({super.key});

  @override
  State<CustomerDetails> createState() => _CustomerDetailsState();
}

class _CustomerDetailsState extends State<CustomerDetails> {
  // Controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController aadharController = TextEditingController();
  final TextEditingController panController = TextEditingController();

  // Radio values
  String gender = "Male";
  String maritalStatus = "Single";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50, // page background
      appBar: AppBar(
        title: const Text("Customer Details"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 5,
                  spreadRadius: 2,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabeledField(
                  label: "First Name",
                  controller: firstNameController,
                  tooltip: "Enter your first name",
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                  ],
                ),
                _buildLabeledField(
                  label: "Last Name",
                  controller: lastNameController,
                  tooltip: "Enter your last name",
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                  ],
                ),
                _buildLabeledField(
                  label: "Full Name",
                  controller: fullNameController,
                  tooltip: "Enter your full name",
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                  ],
                ),
                _buildLabeledField(
                  label: "Age",
                  controller: ageController,
                  tooltip: "Enter your age",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3), // only 3 digits
                  ],
                ),
                _buildLabeledField(
                  label: "Mobile No",
                  controller: mobileController,
                  tooltip: "Enter 10-digit mobile number",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10), // only 10 digits
                  ],
                ),
                _buildAadharField(),
                _buildLabeledField(
                  label: "PAN Card No",
                  controller: panController,
                  tooltip: "Enter PAN (e.g. ABCDE1234F)",
                  keyboardType: TextInputType.text,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                    LengthLimitingTextInputFormatter(10), // only 10 chars
                  ],
                  toUpperCase: true,
                ),

                const SizedBox(height: 16),
                const Text(
                  "Gender",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: "Male",
                      groupValue: gender,
                      onChanged: (val) {
                        setState(() => gender = val!);
                      },
                    ),
                    const Text("Male"),
                    Radio<String>(
                      value: "Female",
                      groupValue: gender,
                      onChanged: (val) {
                        setState(() => gender = val!);
                      },
                    ),
                    const Text("Female"),
                  ],
                ),

                const SizedBox(height: 16),
                const Text(
                  "Marital Status",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: "Single",
                      groupValue: maritalStatus,
                      onChanged: (val) {
                        setState(() => maritalStatus = val!);
                      },
                    ),
                    const Text("Single"),
                    Radio<String>(
                      value: "Married",
                      groupValue: maritalStatus,
                      onChanged: (val) {
                        setState(() => maritalStatus = val!);
                      },
                    ),
                    const Text("Married"),
                  ],
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Homepage(),
                          ),
                        );
                      },
                      child: const Text("Back"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // 🚀 Skip validation during testing
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VehicleDetails(),
                          ),
                        );
                      },
                      child: const Text("Continue"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Aadhaar field (auto space after 4 digits)
  Widget _buildAadharField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            width: 140,
            child: Text(
              "Aadhar No",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          Expanded(
            child: Tooltip(
              message: "Enter 12-digit Aadhar number",
              child: TextField(
                controller: aadharController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(14), // 12 digits + 2 spaces
                ],
                onChanged: (value) {
                  value = value.replaceAll(" ", "");
                  if (value.length > 12) {
                    value = value.substring(0, 12);
                  }

                  String formatted = '';
                  for (int i = 0; i < value.length; i++) {
                    if (i > 0 && i % 4 == 0) formatted += ' ';
                    formatted += value[i];
                  }

                  aadharController.value = TextEditingValue(
                    text: formatted,
                    selection: TextSelection.collapsed(offset: formatted.length),
                  );
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Generic field builder
  Widget _buildLabeledField({
    required String label,
    required TextEditingController controller,
    required String tooltip,
    required TextInputType keyboardType,
    List<TextInputFormatter>? inputFormatters,
    bool toUpperCase = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          Expanded(
            child: Tooltip(
              message: tooltip,
              child: TextField(
                controller: controller,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                onChanged: (val) {
                  if (toUpperCase) {
                    controller.value = TextEditingValue(
                      text: val.toUpperCase(),
                      selection: TextSelection.collapsed(offset: val.length),
                    );
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
