import 'package:flutter/material.dart';
import '../widget/attendance_card.dart';
import '../widget/task_card.dart';
import '../widget/progress_card.dart';

class EmployeeDashboard extends StatelessWidget {
  const EmployeeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Dashboard"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            AttendanceCard(),
            SizedBox(height: 16),
            TaskCard(),
            SizedBox(height: 16),
            ProgressCard(),
          ],
        ),
      ),
    );
  }
}
