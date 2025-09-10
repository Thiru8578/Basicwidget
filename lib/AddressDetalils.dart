import 'package:basic/VehicleDetalis.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'CustomerDetails.dart';

class AddressDetails extends StatefulWidget {
  const AddressDetails({super.key});

  @override
  State<AddressDetails> createState() => _AddressDetailsState();
}

class _AddressDetailsState extends State<AddressDetails> {
  // Controllers
  final TextEditingController houseController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  // Dropdown values
  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  // Country List
  final List<String> countries = [
    "India",
    "United States",
    "United Kingdom",
    "Australia",
    "Canada",
    "Germany",
    "France",
    "Japan",
    "China",
    "Brazil",
    "Russia",
    "South Africa",
    "Italy",
    "Spain",
    "Mexico",
  ];

  // States & Cities Map
  final Map<String, List<String>> statesAndCities = {
    "Andhra Pradesh": ["Visakhapatnam", "Vijayawada", "Guntur", "Nellore"],
    "Bihar": ["Patna", "Gaya", "Bhagalpur", "Muzaffarpur"],
    "Delhi": ["New Delhi", "Dwarka", "Karol Bagh"],
    "Karnataka": ["Bengaluru", "Mysuru", "Mangalore", "Hubli"],
    "Maharashtra": ["Mumbai", "Pune", "Nagpur", "Nashik"],
    "Tamil Nadu": ["Chennai", "Coimbatore", "Madurai", "Salem"],
    "Telangana": ["Hyderabad", "Warangal", "Nizamabad"],
    "Uttar Pradesh": ["Lucknow", "Kanpur", "Varanasi", "Agra"],
    "West Bengal": ["Kolkata", "Howrah", "Durgapur", "Siliguri"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Address Details"),
        centerTitle: true,
        backgroundColor: Colors.green,
        automaticallyImplyLeading: false, // 👈 removed default back button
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
                  label: "House/Flat No",
                  controller: houseController,
                  tooltip: "Enter your house or flat number",
                  keyboardType: TextInputType.text,
                ),
                _buildLabeledField(
                  label: "Street/Locality",
                  controller: streetController,
                  tooltip: "Enter your street or locality",
                  keyboardType: TextInputType.text,
                ),

                // Country dropdown
                _buildDropdownField(
                  label: "Country",
                  value: selectedCountry,
                  items: countries,
                  onChanged: (val) {
                    setState(() {
                      selectedCountry = val;
                    });
                  },
                ),

                // State dropdown
                _buildDropdownField(
                  label: "State",
                  value: selectedState,
                  items: statesAndCities.keys.toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedState = val;
                      selectedCity = null;
                    });
                  },
                ),

                // City dropdown
                _buildDropdownField(
                  label: "City",
                  value: selectedCity,
                  items: selectedState == null
                      ? []
                      : statesAndCities[selectedState]!,
                  onChanged: (val) {
                    setState(() {
                      selectedCity = val;
                    });
                  },
                ),

                _buildLabeledField(
                  label: "Pincode",
                  controller: pincodeController,
                  tooltip: "Enter 6-digit pincode",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CustomerDetails(),
                          ),
                        );
                      },
                      child: const Text("Back"),
                    ),
                    ElevatedButton(
                      onPressed: () {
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

  // Reusable Text Field
  Widget _buildLabeledField({
    required String label,
    required TextEditingController controller,
    required String tooltip,
    required TextInputType keyboardType,
    List<TextInputFormatter>? inputFormatters,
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

  // Reusable Dropdown Field
  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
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
            child: DropdownButtonFormField<String>(
              value: value,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: items
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
