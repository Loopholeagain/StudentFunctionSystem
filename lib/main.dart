import 'package:flutter/material.dart';

void main() {
  runApp(const StudentRecordsApp());
}

class Student {
  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.course,
  });

  final int id;
  String name;
  int age;
  String course;
}

class StudentRecordsApp extends StatelessWidget {
  const StudentRecordsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Record Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: const StudentRecordPage(),
    );
  }
}

class StudentRecordPage extends StatefulWidget {
  const StudentRecordPage({super.key});

  @override
  State<StudentRecordPage> createState() => _StudentRecordPageState();
}

class _StudentRecordPageState extends State<StudentRecordPage> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _courseController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final List<Student> _students = [];
  int? _editingId;
  int _nextId = 1;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _ageController.clear();
    _courseController.clear();
    setState(() {
      _editingId = null;
    });
  }

  void _createStudent() {
    if (!_formKey.currentState!.validate()) return;

    final student = Student(
      id: _nextId++,
      name: _nameController.text.trim(),
      age: int.tryParse(_ageController.text.trim()) ?? 0,
      course: _courseController.text.trim(),
    );

    setState(() {
      _students.add(student);
    });

    _showMessage('Student added successfully');
    _resetForm();
  }

  void _startEditStudent(int id) {
    final student = _students.firstWhere((s) => s.id == id);
    _nameController.text = student.name;
    _ageController.text = student.age.toString();
    _courseController.text = student.course;

    setState(() {
      _editingId = id;
    });
  }

  void _updateStudent() {
    if (_editingId == null) {
      _showMessage('Select a student to edit first.');
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    final index = _students.indexWhere((s) => s.id == _editingId);
    if (index < 0) return;

    setState(() {
      _students[index].name = _nameController.text.trim();
      _students[index].age = int.tryParse(_ageController.text.trim()) ?? 0;
      _students[index].course = _courseController.text.trim();
      _editingId = null;
    });

    _showMessage('Student updated successfully');
    _resetForm();
  }

  void _deleteStudent(int id) {
    setState(() {
      _students.removeWhere((s) => s.id == id);
      if (_editingId == id) {
        _editingId = null;
        _resetForm();
      }
    });

    _showMessage('Student deleted');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _courseController.dispose();
    super.dispose();
  }

  Widget _buildForm() {
    return Card(
      color: Colors.red.shade900,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Add / Update Student',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  labelStyle: TextStyle(color: Colors.amber),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  labelStyle: TextStyle(color: Colors.amber),
                  filled: true,
                  fillColor: Colors.white,
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final age = int.tryParse(value ?? '');
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an age';
                  }
                  if (age == null || age <= 0) {
                    return 'Enter a valid age';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _courseController,
                decoration: const InputDecoration(
                  labelText: 'Course',
                  labelStyle: TextStyle(color: Colors.amber),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a course';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: _createStudent,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Student'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _updateStudent,
                    icon: const Icon(Icons.save),
                    label: const Text('Update Student'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _resetForm,
                    icon: const Icon(Icons.clear),
                    label: const Text('Clear'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade700,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTable() {
    return Card(
      color: Colors.red.shade900,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Student Records',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('ID')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Age')),
                  DataColumn(label: Text('Course')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: _students
                    .map(
                      (s) => DataRow(
                        selected: _editingId == s.id,
                        cells: [
                          DataCell(Text(s.id.toString())),
                          DataCell(Text(s.name)),
                          DataCell(Text(s.age.toString())),
                          DataCell(Text(s.course)),
                          DataCell(Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                color: Colors.amber,
                                tooltip: 'Edit',
                                onPressed: () => _startEditStudent(s.id),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                color: Colors.redAccent,
                                tooltip: 'Delete',
                                onPressed: () => _deleteStudent(s.id),
                              ),
                            ],
                          )),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        title: const Text('Student Record Management'),
        backgroundColor: Colors.red.shade900,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildForm(),
              const SizedBox(height: 16),
              _buildTable(),
            ],
          ),
        ),
      ),
    );
  }
}
