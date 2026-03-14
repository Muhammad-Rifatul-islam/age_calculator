import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController currentController = TextEditingController();
  TextEditingController birthController = TextEditingController();

  DateTime? birthDate;
  DateTime? currentDate;

  int years = 0;
  int months = 0;
  int days = 0;

  @override
  void dispose() {
    currentController.dispose();
    birthController.dispose();
    super.dispose();
  }


  Future<void> selectBirthDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      birthDate = picked;
      birthController.text =
      "${picked.year}-${picked.month}-${picked.day}";
    }
  }


  Future<void> selectCurrentDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      currentDate = picked;
      currentController.text =
      "${picked.year}-${picked.month}-${picked.day}";
    }
  }


  void calculateAge() {
    if (birthDate == null) return;

    DateTime today = currentDate ?? DateTime.now();

    if (today.isBefore(birthDate!)) return;

    int y = today.year - birthDate!.year;
    int m = today.month - birthDate!.month;
    int d = today.day - birthDate!.day;

    if (d < 0) {
      m--;
      DateTime previousMonth =
      DateTime(today.year, today.month, 0);
      d += previousMonth.day;
    }

    if (m < 0) {
      y--;
      m += 12;
    }

    setState(() {
      years = y;
      months = m;
      days = d;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffeff1f5),
     
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              const Text(
                "Select Your Date Of Birth",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),


              TextField(
                readOnly: true,
                controller: birthController,
                decoration: const InputDecoration(
                  labelText: "Date of Birth",
                  border: OutlineInputBorder(),
                ),
                onTap: () {
                  selectBirthDate();
                },
              ),

              const SizedBox(height: 20),


              TextField(
                readOnly: true,
                controller: currentController,
                decoration: const InputDecoration(
                  labelText: "Current Date ",
                  border: OutlineInputBorder(),
                ),
                onTap: () {
                  selectCurrentDate();
                },
              ),

              const SizedBox(height: 20),


              ElevatedButton(
                onPressed: calculateAge,
                child: const Text("Calculate"),
              ),

              const SizedBox(height: 30),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "$years",
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold),
                      ),
                      const Text("Years"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "$months",
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold),
                      ),
                      const Text("Months"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "$days",
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold),
                      ),
                      const Text("Days"),
                    ],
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