import "package:flutter/material.dart";
import "package:medicine_reminder/models/medicine.dart";
import "package:medicine_reminder/providers/medicine_provider.dart";
import "package:provider/provider.dart";
import 'package:medicine_reminder/services/notification_service.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  int selectedDay = 7;

  final List<Map<String, dynamic>> days = [
    {"name": "Daily", "value": 0},
    {"name": "Monday", "value": 1},
    {"name": "Tuesday", "value": 2},
    {"name": "Wednesday", "value": 3},
    {"name": "Thursday", "value": 4},
    {"name": "Friday", "value": 5},
    {"name": "Saturday", "value": 6},
    {"name": "Sunday", "value": 7},
  ];

  final nameController = TextEditingController();
  final doseController = TextEditingController();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add New Medicine"), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Medicine Name")),
            TextField(controller: doseController, decoration: const InputDecoration(labelText: "Dosage (e.g. 1 pill)")),
            const SizedBox(height: 20),
            DropdownButtonFormField<int>(
              initialValue: selectedDay,
              decoration: const InputDecoration(labelText: "Frequency"),
              items: days.map((day) {
                return DropdownMenuItem<int>(
                  value: day["value"],
                  child: Text(day["name"]),
                );
              }).toList(),
              onChanged: (value) => setState(() => selectedDay = value!),
            ),

            ListTile(
              title: Text("Selected Time: ${selectedTime.format(context)}"),
              trailing: const Icon(Icons.access_time, color: Colors.teal),
              onTap: () async {
                final TimeOfDay? time = await showTimePicker(context: context, initialTime: selectedTime);
                if(time != null) setState(() => selectedTime = time);
              },
            ),

            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              onPressed: () async {
                if (nameController.text.isNotEmpty && doseController.text.isNotEmpty) {
                  // Creating medicine object
                  final newMed = Medicine(
                    name: nameController.text,
                    dosage: doseController.text,
                    time: selectedTime.format(context),
                    dayOfWeek: selectedDay,
                  );
                  // save it using Provider
                  Provider.of<MedicineProvider>(context, listen: false).addMedicine(newMed);

                  if (selectedDay > 0) {
                    await NotificationService.scheduleWeeklyNotification(
                      DateTime.now().millisecond,
                      nameController.text,
                      doseController.text,
                      selectedDay,
                      selectedTime.hour,
                      selectedTime.minute,
                    );
                  } else {
                    // notification_service
                    final now = DateTime.now();
                    final scheduledDate = DateTime(
                      now.year, now.month, now.day, selectedTime.hour, selectedTime.minute);
                  
                    // call service 
                    await NotificationService.scheduleNotification(
                      DateTime.now().millisecond,
                      "Medicine Reminder: ${nameController.text}",
                      "Its time to take you ${doseController.text} dose.",
                      scheduledDate,
                    );
                  }

                  // go back to home screen
                  if (mounted) Navigator.pop(context);
                } else {
                  // no saving empty forms
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill in all details")),
                  );
                }
              },
              child: const Text("Save Medicine"),
            )
          ],
        ),
      ),
    );
  }
}