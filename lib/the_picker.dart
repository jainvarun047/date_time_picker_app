import 'package:flutter/material.dart';

class ThePicker extends StatefulWidget {
  const ThePicker({super.key});

  @override
  State<ThePicker> createState() => _ThePickerState();
}

class _ThePickerState extends State<ThePicker> {
  DateTime _dt = DateTime.now();
  TimeOfDay _tod = TimeOfDay.now();

  void _showDatePicker() {
    showDatePicker(
      context: context,
      firstDate: DateTime(1993),
      lastDate: DateTime(2099),
    ).then((value) {
      setState(() {
        _dt = value!;
        _tod = TimeOfDay(hour: _dt.hour, minute: _dt.minute);
      });
    });
  }

  void _showTimePicker() {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then((
      value,
    ) {
      setState(() {
        _tod = value!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(_dt.toString(), style: TextStyle(fontSize: 20)),
            MaterialButton(
              onPressed: _showDatePicker,
              color: Colors.amber,
              child: Text('Choose Date', style: TextStyle(fontSize: 20)),
            ),
            Text(
              _tod.format(context).toString(),
              style: TextStyle(fontSize: 20),
            ),
            MaterialButton(
              onPressed: _showTimePicker,
              color: Colors.amber,
              child: Text('Choose Time', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
