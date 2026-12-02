import 'package:flutter/material.dart';
import './Timeinline.dart' as pages;

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  String people = '';
  String serviceTime = '';

  String queueType = 'Bank';
  int counters = 1;

  String clockFormat = '12-hour';
  String timeUnit = 'Minutes';

  bool buffer = false;
  bool roundUp = false;
  bool showFinishTime = true;

  // Open Settings page
  void openSettings() async {

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => pages.SettingsPage(
          clockFormat: clockFormat,
          timeUnit: timeUnit,
          buffer: buffer,
          roundUp: roundUp,
          showFinishTime: showFinishTime,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        clockFormat = result['clockFormat'];
        timeUnit = result['timeUnit'];
        buffer = result['buffer'];
        roundUp = result['roundUp'];
        showFinishTime = result['showFinishTime'];
      });
    }
  }

  // Calculate waiting time
  void calculate() {

    double n = double.tryParse(people) ?? 0;
    double t = double.tryParse(serviceTime) ?? 0;

    if (people.trim() == '' ||
        serviceTime.trim() == '' ||
        n <= 0 || t <= 0) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid positive values'),
        ),
      );

    } else {

      // Convert seconds to minutes
      if (timeUnit == 'Seconds') {
        t = t / 60;
      }

      // Calculate rounds and waiting time
      double rounds = (n / counters).ceilToDouble();

      double wait = rounds * t;

      // Add 10% safety buffer
      if (buffer) {
        wait = wait * 1.10;
      }

      // Round up to 5 minutes
      if (roundUp) {
        wait = (wait / 5).ceil() * 5;
      }

      int totalMinutes = wait.ceil();

      int hours = totalMinutes ~/ 60;
      int minutes = totalMinutes % 60;

      String waitingTime = '';

      if (hours > 0) {
        waitingTime = '$hours hours $minutes minutes';
      } else {
        waitingTime = '$minutes minutes';
      }

      // Calculate expected finishing time
      DateTime finish = DateTime.now().add(
        Duration(minutes: totalMinutes),
      );

      String finishTime = '';

      if (clockFormat == '12-hour') {

        int hour = finish.hour % 12;

        if (hour == 0) {
          hour = 12;
        }

        String period = finish.hour >= 12 ? 'PM' : 'AM';

        finishTime =
        '$hour:${finish.minute.toString().padLeft(2, '0')} $period';

      } else {

        finishTime =
        '${finish.hour.toString().padLeft(2, '0')}:'
            '${finish.minute.toString().padLeft(2, '0')}';
      }

      // Open Result page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => pages.ResultPage(
            waitingTime: waitingTime,
            finishTime: finishTime,
            queueType: queueType,
            people: people,
            counters: counters,
            buffer: buffer,
            roundUp: roundUp,
            showFinishTime: showFinishTime,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Time in Line'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              'Waiting Time Predictor',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // People ahead
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'People ahead of you',
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                people = text;
              },
            ),

            const SizedBox(height: 20),

            // Average service time
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Average service time',
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                serviceTime = text;
              },
            ),

            const SizedBox(height: 20),

            // Queue type
            DropdownButtonFormField<String>(
              value: queueType,
              decoration: const InputDecoration(
                labelText: 'Queue type',
                border: OutlineInputBorder(),
              ),
              items: [
                'Bank',
                'Clinic',
                'Cafeteria',
                'Government Office',
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),

              onChanged: (value) {
                setState(() {
                  queueType = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Active counters
            DropdownButtonFormField<int>(
              value: counters,
              decoration: const InputDecoration(
                labelText: 'Active counters',
                border: OutlineInputBorder(),
              ),
              items: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
                  .map((int value) {
                return DropdownMenuItem<int>(
                  value: value,
                  child: Text('$value'),
                );
              }).toList(),

              onChanged: (value) {
                setState(() {
                  counters = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            // Settings button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: openSettings,
                child: const Text('SETTINGS'),
              ),
            ),

            const SizedBox(height: 10),

            // Calculate button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculate,
                child: const Text('CALCULATE'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}