import 'package:flutter/material.dart';

class AttendancePage extends StatefulWidget {
  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  TextEditingController nameController = TextEditingController();

  List<Map<String, dynamic>> students = [];
  int presentCount = 0;

  void addStudent() {
    String name = nameController.text.trim();
    if (name.isEmpty) return;

    setState(() {
      students.add({"name": name, "present": false});
      nameController.clear();
    });
  }

  void markPresent(int index) {
    setState(() {
      if (!students[index]["present"]) {
        students[index]["present"] = true;
        presentCount++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Class Attendance System"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Enter student name",
              ),
            ),

            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addStudent,
              child: Text("Add Student"),
            ),

            SizedBox(height: 20),

            Text(
              "Present Students: $presentCount",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(students[index]["name"]),
                    trailing: ElevatedButton(
                      onPressed: students[index]["present"]
                          ? null
                          : () => markPresent(index),
                      child: Text(
                        students[index]["present"]
                            ? "Present"
                            : "Mark Present",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
