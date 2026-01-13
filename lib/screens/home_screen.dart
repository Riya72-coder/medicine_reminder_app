import "package:flutter/material.dart";
import "package:medicine_reminder/providers/medicine_provider.dart";
import "package:provider/provider.dart";
import "add_medicine_screen.dart";

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Medicines"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      
      body: Consumer<MedicineProvider>(
        builder: (context, provider, child) {
          // if list is empty, show old placeholder
          if(provider.medicines.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.medical_services_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text(
                    "No medicines added yet",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // if list has data show the List view
          return ListView.builder(
            itemCount: provider.medicines.length,
            itemBuilder: (context, index) {
              final med = provider.medicines[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: Colors.teal.shade50,
                child: ListTile(
                  leading: const Icon(Icons.medication, color: Colors.teal),
                  title: Text(med["name"], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Dose: ${med["dosage"]} \nTime: ${med["time"]}"),

                  // delete button
                  trailing: IconButton(
                   icon: const Icon(Icons.delete_outlined, color: Colors.redAccent),
                   onPressed: () {
                    provider.deleteMedicine(index);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Medicine deleted")),
                    );
                   },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddMedicineScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}