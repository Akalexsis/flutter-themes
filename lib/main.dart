import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override // creates stateful widget
  State<RunMyApp> createState() => _RunMyAppState();
}

// stateful widget creation
class _RunMyAppState extends State<RunMyApp> {
  // Variable to manage and track the current theme mode
  ThemeMode _themeMode = ThemeMode.system;

  // Changes and re-renders app theme to the theme passed to it
  void changeTheme(ThemeMode themeMode) {
    // setState(() {
    //   _themeMode = themeMode;
    // });
    print("Data updated! Current mode is now: $_themeMode");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',
      
      // TODO: Customize these themes further if desired
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200], // Light mode background
      ),
      darkTheme: ThemeData.dark(), // Dark mode configuration
      
      themeMode: _themeMode, // Connects the state to the app

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // PART 1 TASK: Container and Text
              AnimatedContainer(
                width: 300,
                height: 200,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  // Use a ternary operator to check theme brightness
                  color: _themeMode == ThemeMode.dark
                      ? Colors.white 
                      : Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                duration: Duration(milliseconds: 500), // REQUIRED to animate for certain amt of time
                child: const Text(
                  'Mobile App Development Testing',
                  style: TextStyle(fontSize: 18, color: Colors.black), // CHANGED - hope text changes color
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 20),
              
              const Text('Choose the Theme:', style: TextStyle(fontSize: 16)),
              
              const SizedBox(height: 10),

              // toggle between light and dark mode
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // ElevatedButton(
                  //   onPressed: () => changeTheme(ThemeMode.light), // desired theme passed to changeTheme to set it
                  //   child: const Text('Light Theme'),
                  // ),
                  // ElevatedButton(
                  //   onPressed: () => changeTheme(ThemeMode.dark),
                  //   child: const Text('Dark Theme'),
                  // ),
                  Text(
                    "Light Mode",
                    style: TextStyle(
                      fontSize: 24,
                      color: _themeMode == ThemeMode.dark ? Colors.white : Colors.amber),
                  ),
                  Switch(
                    value: _themeMode == ThemeMode.dark,
                    onChanged: (isDark) { // changes the state of the app
                      setState(() {
                        _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
                      });
                    }
                  ),
                  Text(
                    "Dark Mode",
                    style: TextStyle(
                      fontSize: 24,
                      color: _themeMode == ThemeMode.dark ? Colors.purpleAccent : Colors.black),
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
        