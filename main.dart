import 'package:flutter/material.dart';

void main() {
  runApp(PODApp());
}

class PODApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POD SA Bodyguards',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RequestScreen(),
    );
  }
}

class RequestScreen extends StatefulWidget {
  @override
  _RequestScreenState createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  String selectedType = 'Escort';
  int duration = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Request Protection')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedType,
              items: ['Escort', 'Event', 'Travel']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedType = val!),
              decoration: InputDecoration(labelText: 'Type'),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField<int>(
              value: duration,
              items: [1, 2, 3, 4, 5]
                  .map((e) => DropdownMenuItem(value: e, child: Text('$e hrs')))
                  .toList(),
              onChanged: (val) => setState(() => duration = val!),
              decoration: InputDecoration(labelText: 'Duration'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GuardListScreen(duration: duration),
                  ),
                );
              },
              child: Text('Find Guards'),
            ),
          ],
        ),
      ),
    );
  }
}

class Guard {
  final String name;
  final String tier;
  final double rate;

  Guard(this.name, this.tier, this.rate);
}

class GuardListScreen extends StatelessWidget {
  final int duration;

  GuardListScreen({required this.duration});

  final List<Guard> guards = [
    Guard('John M.', 'PRO', 150),
    Guard('Thabo S.', 'BASIC', 100),
    Guard('Mike D.', 'ELITE', 250),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nearby Guards')),
      body: ListView.builder(
        itemCount: guards.length,
        itemBuilder: (context, index) {
          final guard = guards[index];
          return Card(
            child: ListTile(
              title: Text(guard.name),
              subtitle: Text('${guard.tier} - R${guard.rate}/hr'),
              trailing: ElevatedButton(
                child: Text('Select'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingScreen(
                        guard: guard,
                        duration: duration,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class BookingScreen extends StatelessWidget {
  final Guard guard;
  final int duration;

  BookingScreen({required this.guard, required this.duration});

  @override
  Widget build(BuildContext context) {
    double total = guard.rate * duration;
    double fee = total * 0.1;

    return Scaffold(
      appBar: AppBar(title: Text('Confirm Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Guard: ${guard.name}'),
            Text('Tier: ${guard.tier}'),
            Text('Duration: $duration hrs'),
            Text('Rate: R${guard.rate}/hr'),
            SizedBox(height: 10),
            Text('Total: R$total'),
            Text('Platform Fee: R${fee.toStringAsFixed(2)}'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TrackingScreen(guard: guard),
                  ),
                );
              },
              child: Text('Confirm & Simulate Payment'),
            ),
          ],
        ),
      ),
    );
  }
}

class TrackingScreen extends StatelessWidget {
  final Guard guard;

  TrackingScreen({required this.guard});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tracking Guard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${guard.name} is on the way'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RatingScreen()),
                );
              },
              child: Text('Simulate Arrival & Complete'),
            ),
          ],
        ),
      ),
    );
  }
}

class RatingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rate Guard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Rate your experience'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text('Submit & Finish'),
            ),
          ],
        ),
      ),
    );
  }
}
