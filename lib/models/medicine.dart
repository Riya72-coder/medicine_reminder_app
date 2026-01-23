class Medicine {
  final String name;
  final String dosage;
  final String time;
  final int dayOfWeek;

  Medicine({
    required this.name, 
    required this.dosage, 
    required this.time,
    required this.dayOfWeek,
    });

  Map<String, dynamic> toMap() {
    return {
      "name":name,
      "dosage": dosage,
      "time": time,
      "dayOfWeek": dayOfWeek,
    };
  }
}