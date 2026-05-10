import 'package:flutter/material.dart';

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final employeeIdController = TextEditingController();
  final fullNameController = TextEditingController();
  final departmentController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  String employeeId = "";
  String fullName = "";
  String department = "";
  String username = "";
  String password = "";

  void saveData() {
    setState(() {
      employeeId = employeeIdController.text;
      fullName = fullNameController.text;
      department = departmentController.text;
      username = usernameController.text;
      password = passwordController.text;
    });
  }

  @override
  void dispose() {
    employeeIdController.dispose();
    fullNameController.dispose();
    departmentController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Screen"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildTextField(
                "Employee ID",
                controller: employeeIdController,
              ),
              const SizedBox(height: 15),

              buildTextField(
                "Full Name",
                controller: fullNameController,
              ),
              const SizedBox(height: 15),

              buildTextField(
                "Department",
                controller: departmentController,
              ),
              const SizedBox(height: 15),

              buildTextField(
                "Username",
                controller: usernameController,
              ),
              const SizedBox(height: 15),

              buildTextField(
                "Password",
                controller: passwordController,
                isPassword: true,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: saveData,
                  child: const Text(
                    "Save",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              if (employeeId.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Employee Details",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),

                      Text("Employee ID: $employeeId"),
                      Text("Full Name: $fullName"),
                      Text("Department: $department"),
                      Text("Username: $username"),
                      Text("Password: $password"),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
    String label, {
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}