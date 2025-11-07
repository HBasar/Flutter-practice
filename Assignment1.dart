import 'dart:io';

void main() {
 var name;
 var ID;
 var score;
 var numberOfStudents;
 List<Map<String, dynamic>> students = [];
 print("enter number of students:");
  numberOfStudents = int.parse(stdin.readLineSync()!);
  
  for (var i = 0; i < numberOfStudents; i++) {
    print("Enter details for student ${i + 1}:");
    print("Enter your name:");
    name = stdin.readLineSync();
    print("Enter your ID:");
    ID = stdin.readLineSync();
    print("Enter your score:");
    score = stdin.readLineSync();
    print("\n");

    Map<String, dynamic> student = {
      'name': name,
      'ID': ID,
      'score': score,
    };
    students.add(student);
  }
  for (var i = 0; i < students.length; i++) {
    var student = students[i];
    print('Student ${i + 1} Details:');
    print('Name: ${student['name']}');
    print('ID: ${student['ID']}');
    print('Score: ${student['score']}');

    switch (int.parse(student['score'])) {
      case var score when score >= 90:
        print('Grade: A');
        break;
      case var score when score >= 80:
        print('Grade: A-');
        break;
      case var score when score >= 70:
        print('Grade: B');
        break;
      case var score when score >= 60:
        print('Grade: B-');
        break;
      case var score when score >= 50:
        print('Grade: C');
        break;
      case var score when score >= 40:
        print('Grade: D');
        break;
      default:
        print('Grade: F');
    }
    print("\n");
  }
  students.sort((a, b) => int.parse(a['score']).compareTo(int.parse(b['score'])));
  print("Students sorted by score:");
  for (var student in students) {
    print('Name: ${student['name']}, ID: ${student['ID']}, Score: ${student['score']}');
  }
  print("\nNumber of students: $numberOfStudents");
  print("\nhighest score: ${students.last['score']}");
  print("lowest score: ${students.first['score']}");
}