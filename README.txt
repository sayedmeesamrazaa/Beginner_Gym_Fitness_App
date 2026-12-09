BEGINNER GYM FITNESS APP
========================

A simple Flutter + Dart fitness app with a dark black and teal design.

FEATURES
--------
- Home dashboard with welcome message and daily overview
- Five beginner-friendly exercises
- BMI calculator (height and weight)
- Water tracker with add/remove buttons
- Editable basic profile details
- Bottom navigation between all screens
- No Firebase, database, or third-party UI packages

REQUIREMENTS
------------
- Flutter SDK installed
- VS Code with the Flutter and Dart extensions
- Android emulator, Android phone, or another Flutter-supported device

RUN ON WINDOWS
--------------
1. Extract Beginner_Gym_Fitness_App.zip.
2. Open the extracted Beginner_Gym_Fitness_App folder in VS Code.
3. Open Terminal > New Terminal.
4. Run:

   flutter doctor
   flutter pub get
   flutter run

5. If more than one device is connected, run `flutter devices` and then
   `flutter run -d DEVICE_ID`.

NOTES
-----
- The app stores temporary screen state in memory. Profile edits and water
  tracking reset when the app is restarted.
- BMI is an informational estimate, not a medical diagnosis.
- No external image assets are required; the assets/images folder is included
  for future additions.
