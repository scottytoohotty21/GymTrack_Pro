import 'package:flutter/material.dart';
import 'models/exercise.dart';
import 'models/workout_activity.dart';
import 'logic/library_manager.dart';

void main() {
  runApp(GymTrackApp());
}

class GymTrackApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GymTrack Pro',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GymDashboard(),
    );
  }
}

class GymDashboard extends StatefulWidget {
  @override
  _GymDashboardState createState() => _GymDashboardState();
}

class _GymDashboardState extends State<GymDashboard> {
  // Pulling in your separate pieces here!
  final LibraryManager manager = LibraryManager();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GymTrack Pro: Welcome Scott")),
      body: Column(
        children: [
          // This part pulls from your exercise.dart model
          ListTile(
            title: Text("Today's Plan"),
            subtitle: Text("Laurie is also training today!"),
            trailing: Icon(Icons.celebration), // Placeholder for PB celebrations
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: manager.exerciseLibrary.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(manager.exerciseLibrary[index].name),
                  subtitle: Text(manager.exerciseLibrary[index].muscleGroup),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
