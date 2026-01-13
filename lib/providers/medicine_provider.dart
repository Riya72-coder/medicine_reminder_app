import "package:flutter/material.dart";
import "package:hive/hive.dart";
import "package:medicine_reminder/models/medicine.dart";

class MedicineProvider extends ChangeNotifier {
  List _medicines = [];
  final _myBox = Hive.box("MedicineBox");

  List get medicines => _medicines;

  // func add medicine to the db
  void addMedicine(Medicine med) async {
    // save the medicine as a map(key-value pairs)
    await _myBox.add(med.toMap());

    // after adding, refresh the list
    fetchMedicines();
  }

   // func to delete medicine
  void deleteMedicine(int index) async {
    await _myBox.deleteAt(index);
    fetchMedicines();
  }

  // func. fetches data from db
  void fetchMedicines() {
    // convert hive data into list
    final data = _myBox.values.toList();

    // sorting by time
    data.sort((a,b) => a["time"].compareTo(b["time"]));

    _medicines = data;
    // tells UI to refresh
    notifyListeners();
  }
}
