import 'dart:io';

class Student {
  String name;
  Map<String, int> subjects;
  Student(this.name, this.subjects);
  double get average => subjects.values.reduce((a, b) => a + b) / subjects.length;
  String get grade {
    double avg = average;
    if (avg >= 90) return "A";
    if (avg >= 80) return "B";
    if (avg >= 70) return "C";
    if (avg >= 60) return "D";
    return "F";
  }
  String get status => average >= 60 ? "Pass" : "Fail";
}

void main() {
  List<Student> students = [
    Student("Alice Johnson", {"Math": 85, "Science": 92, "English": 78}),
    Student("Bob", {"Math": 90, "Science": 87, "English": 92}),
    Student("Charlie", {"Math": 70, "Science": 75, "English": 80}),
  ];
  print("=== Student Report System ===");
  for (var s in students) {
    print("Student : ${s.name}");
    print("Subjects : ${s.subjects.entries.map((e) => "${e.key} (${e.value})").join(" , ")}");
    print("Average : ${s.average.toStringAsFixed(1)}");
    print("Grade : ${s.grade}");
    print("Status : ${s.status}\n");
  }
  int totalStudents = students.length;
  double classAverage = students.map((s) => s.average).reduce((a, b) => a + b) / totalStudents;
  Student topStudent = students.reduce((a, b) => a.average > b.average ? a : b);
  int subjectsCount = students.first.subjects.length;
  int passCount = students.where((s) => s.status == "Pass").length;
  print("Class Summary :");
  print("Total Students : $totalStudents");
  print("Class Average : ${classAverage.toStringAsFixed(1)}");
  print("Highest Scorer : ${topStudent.name} (${topStudent.average.toStringAsFixed(1)})");
  print("Subjects taught : $subjectsCount");
  print("Pass Rate : ${(passCount / totalStudents * 100).toStringAsFixed(0)}%");
}
