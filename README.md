# Medicine Reminder App

A robust Flutter application designed to help users track and manage their daily medication schedules. This project was developed as part of the internship technical assessment.

## Key Features
- **Smart Sorting:** Automatically organizes medicines by time, ensuring the earliest dose (e.g., 8:00 AM) is always at the top of the list.

- **Persistent Storage:** Uses Hive, a lightweight and fast NoSQL database, to save medicine data locally so that no data is lost when the app is closed.

- **Automated Notifications:** Triggers precise alerts for each medicine dose using the flutter_local_notifications package.

- **Custom UI:** Implements a professional Teal and Orange color theme as per the project requirements.

-**Exact Weekly Scheduling:** Supports specific days of the week (e.g., "Only Sundays") perfect for weekly supplements.

## Technical Implementation
- **Background Tasks:** Configured Android Broadcast Receivers for reliable alarms even after device reboots.

- **Permissions:** Handles Android 13+ exact alarm and notification permissions dynamically at runtime.

- **Timezones:** Integrated the timezone package for accurate scheduling across different regions.

## Demo and APK
You can find the demo video and the installable APK file at the link below:
[Google Drive: APK and Demo Video](https://drive.google.com/drive/folders/1j3a0NtneBhAqpkPCkSBz-q7Rk9G82ZUd?usp=sharing)

## How to Run

### 1. Prerequisites
- Flutter SDK installed.
- Android Studio or VS Code configured.
- A physical Android device or an Emulator.

### 2. Setup
1. Clone the repository.
2. Run `flutter pub get` to install dependencies.

### 3. Running the App
- **Physical Device:** Enable USB Debugging on your phone. For Xiaomi/Redmi devices, ensure "Install via USB" and "Display pop-up windows while running in the background" are enabled in Developer Options.

- **Emulator:** For best results, use an emulator with Google Play Services. If running on Android 12 or higher, manually verify that "Alarms and Reminders" permission is allowed in the system settings.

- Use the following command to start the app:
  ```bash
<<<<<<< HEAD
  flutter run
=======
  flutter run
>>>>>>> 452be53 (added weekly scheduling and dosage support)
