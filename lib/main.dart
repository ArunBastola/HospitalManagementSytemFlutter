import 'package:flutter/material.dart';
import 'package:hospital_app/app_service.dart';

void main() {
  runApp(HospitalApp());
}

class HospitalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hospital Management',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hospital Management System')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('Register Patient'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterPage()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Book Appointment'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AppointmentPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  int? age;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Patient Registration')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Name'),
                onSaved: (val) => name = val ?? '',
                validator: (val) => val!.isEmpty ? 'Enter name' : null,
              ),

              TextFormField(
                decoration: InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                onSaved: (val) => age = int.tryParse(val ?? ''),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Enter age';
                  }

                  final number = int.tryParse(val);
                  if (number == null) {
                    return 'Enter a valid number';
                  }

                  if (number <= 0) {
                    return 'Age must be greater than 0';
                  }

                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Submit'),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    await ApiService.addPatient(name, age!);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Patient Registered')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentPage extends StatefulWidget {
  @override
  _AppointmentPageState createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  final _formKey = GlobalKey<FormState>();
  String patientName = '';
  String date = '';
  String doctor = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Appointment')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Patient Name'),
                onSaved: (val) => patientName = val ?? '',
                validator: (val) => val!.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Date'),
                onSaved: (val) => date = val ?? '',
                validator: (val) => val!.isEmpty ? 'Enter date' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Doctor'),
                onSaved: (val) => doctor = val ?? '',
                validator: (val) => val!.isEmpty ? 'Enter doctor name' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Book'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Appointment Booked')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
