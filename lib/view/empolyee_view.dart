import 'package:flutter/material.dart';

class EmpolyeeView extends StatefulWidget {
  const EmpolyeeView({super.key});

  @override
  State<EmpolyeeView> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmpolyeeView> {
  String gender = "Male";

  final List<String> departments = [
    "HR",
    "IT",
    "Finance",
    "Marketing",
  ];

  String selectedDepartment = "HR";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Form"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // Employee ID
            TextField(
              decoration: InputDecoration(
                labelText: "Employee ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Full Name
            TextField(
              decoration: InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Gender Title
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Gender",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Male & Female in Same Line
            Row(
              children: [

                Expanded(
                  child: RadioListTile(
                    title: const Text("Female"),
                    value: "Female",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),
                ),

                Expanded(
                  child: RadioListTile(
                    title: const Text("Male"),
                    value: "Male",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),
                ),

              ],
            ),

            const SizedBox(height: 10),

            
            DropdownButtonFormField<String>(
              value: selectedDepartment,

              decoration: InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(),
              ),

              items: departments.map((dept) {
                return DropdownMenuItem<String>(
                  value: dept,
                  child: Text(dept),
                );
              }).toList(),

              onChanged: (value) {
                setState(() {
                  selectedDepartment = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

          
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {

                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Submitted Successfully"),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  
                  Future.delayed(const Duration(seconds: 3), () {
                    Navigator.pop(context);
                  });
                },

                child: const Text(
                  "Submit",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}