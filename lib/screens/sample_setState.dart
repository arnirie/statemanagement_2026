import 'package:flutter/material.dart';

class SampleSetState extends StatefulWidget {
  const SampleSetState({super.key});

  @override
  State<SampleSetState> createState() => _SampleSetStateState();
}

class _SampleSetStateState extends State<SampleSetState> {
  var color = Colors.red;

  @override
  Widget build(BuildContext context) {
    print('build called');
    return Scaffold(
      backgroundColor: color,
      body: SafeArea(
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              print('setState called');
              color = Colors.blue;
            });
          },
          child: Text('Refresh'),
        ),
      ),
    );
  }
}
