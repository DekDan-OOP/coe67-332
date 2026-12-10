// Lab L3 · registration form.
//
// Event flow you will build (Steps 3–5):
//   onPressed → _register() → validate() → every validator
//     invalid: red messages under the fields
//     valid:   setState(_count++), SnackBar 'Registered: <name> (<id>)', clear
import 'package:flutter/material.dart';
import 'package:lab03_register/validators.dart';

// TODO(Step 4): import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Lab L3', home: RegisterPage());
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();
  int _count = 0; // registrations so far

  @override
  void dispose() {
    for (final c in [_name, _id, _email, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  // TODO(Step 5): write _register():
  //   1. if (!_formKey.currentState!.validate()) return;
  //   2. read name and id with .text.trim()
  //   3. setState(() => _count++);
  //   4. show SnackBar(content: Text('Registered: $name ($id)'))
  //   5. clear the four controllers
  // Then delete the `skip:` in test/register_page_test.dart.

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Change the title to 'Lab L3 · ' + your student ID.
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L3 · 67100479')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: validateName,
            ),
            // ... Student ID, Email, Year: the same pattern
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(labelText: 'Student ID'),
              validator: validateStudentId,
            ),
            TextFormField( 
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: validateEmail,
            ),
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              validator: validateYear,
            ),
            const SizedBox(height: 16),
            FilledButton( 
              onPressed: () => _formKey.currentState!.validate(),
              child: const Text('Register'),
            ),
            const SizedBox(height: 16),
            Text('Registered: $_count'),
          ],
        ),
      ),
    );
  }
}
