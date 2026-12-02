import 'package:flutter/material.dart';

// SETTINGS PAGE

class SettingsPage extends StatefulWidget {

  final String clockFormat;
  final String timeUnit;

  final bool buffer;
  final bool roundUp;
  final bool showFinishTime;

  const SettingsPage({
    Key? key,
    required this.clockFormat,
    required this.timeUnit,
    required this.buffer,
    required this.roundUp,
    required this.showFinishTime,
  }) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  late String clockFormat;
  late String timeUnit;

  late bool buffer;
  late bool roundUp;
  late bool showFinishTime;

  @override
  void initState() {
    super.initState();

    clockFormat = widget.clockFormat;
    timeUnit = widget.timeUnit;

    buffer = widget.buffer;
    roundUp = widget.roundUp;
    showFinishTime = widget.showFinishTime;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Clock format',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Clock format radio buttons

            RadioListTile<String>(
              title: const Text('12-hour'),
              value: '12-hour',
              groupValue: clockFormat,
              onChanged: (value) {
                setState(() {
                  clockFormat = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('24-hour'),
              value: '24-hour',
              groupValue: clockFormat,
              onChanged: (value) {
                setState(() {
                  clockFormat = value!;
                });
              },
            ),

            const Divider(),

            const Text(
              'Time unit',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Time unit radio buttons

            RadioListTile<String>(
              title: const Text('Minutes'),
              value: 'Minutes',
              groupValue: timeUnit,
              onChanged: (value) {
                setState(() {
                  timeUnit = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Seconds'),
              value: 'Seconds',
              groupValue: timeUnit,
              onChanged: (value) {
                setState(() {
                  timeUnit = value!;
                });
              },
            ),

            const Divider(),

            const Text(
              'Options',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Safety buffer checkbox

            CheckboxListTile(
              title: const Text('Add 10% safety buffer'),
              value: buffer,
              onChanged: (value) {
                setState(() {
                  buffer = value!;
                });
              },
            ),

            // Round up checkbox

            CheckboxListTile(
              title: const Text('Round up to 5 min'),
              value: roundUp,
              onChanged: (value) {
                setState(() {
                  roundUp = value!;
                });
              },
            ),

            // Finishing time checkbox

            CheckboxListTile(
              title: const Text('Show finishing time'),
              value: showFinishTime,
              onChanged: (value) {
                setState(() {
                  showFinishTime = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Save settings and return home

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {

                  Navigator.pop(context, {
                    'clockFormat': clockFormat,
                    'timeUnit': timeUnit,
                    'buffer': buffer,
                    'roundUp': roundUp,
                    'showFinishTime': showFinishTime,
                  });

                },
                child: const Text('SAVE & BACK'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// RESULT PAGE

class ResultPage extends StatelessWidget {

  final String waitingTime;
  final String finishTime;
  final String queueType;
  final String people;

  final int counters;

  final bool buffer;
  final bool roundUp;
  final bool showFinishTime;

  const ResultPage({
    Key? key,
    required this.waitingTime,
    required this.finishTime,
    required this.queueType,
    required this.people,
    required this.counters,
    required this.buffer,
    required this.roundUp,
    required this.showFinishTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Result'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const Text(
                'Estimated waiting time',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                waitingTime,
                style: const TextStyle(
                  fontSize: 30,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              if (showFinishTime) ...[

                const Text(
                  'Expected finishing time',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  finishTime,
                  style: const TextStyle(
                    fontSize: 28,
                    color: Colors.blue,
                  ),
                ),
              ],

              const Divider(height: 40),

              const Text(
                'Summary',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text('Queue: $queueType'),

              const SizedBox(height: 10),

              Text('People ahead: $people'),

              const SizedBox(height: 10),

              Text('Counters: $counters'),

              const SizedBox(height: 10),

              Text('Buffer: ${buffer ? 'On' : 'Off'}'),

              const SizedBox(height: 10),

              Text('Round up: ${roundUp ? 'On' : 'Off'}'),

              const SizedBox(height: 30),

              // Return to Home page

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(
                      context,
                          (route) => route.isFirst,
                    );
                  },
                  child: const Text('NEW ESTIMATE'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}