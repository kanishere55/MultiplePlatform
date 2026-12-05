import 'package:flutter/material.dart';
import 'package:student_app/student.dart';
import 'package:student_app/student_repository.dart';

class StudentPage extends StatefulWidget {
  final String title;
  const StudentPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Student> list = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    var data = await StudentRepository.getStudents();
    setState(() {
      list = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          Student item = list[index];
          return ListTile(
            leading: Text('${item.id}'),
            title: Text(item.fullName),
            subtitle: Text(item.className),
            trailing: IconButton(
              onPressed: () => _delete(item.id),
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        child: Icon(Icons.add),
      ),
    );
  }

  void _add() {
    final fullNameController = TextEditingController();
    final classNameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Student'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: fullNameController,
                decoration: InputDecoration(labelText: 'Full name'),
              ),
              TextField(
                controller: classNameController,
                decoration: InputDecoration(labelText: 'Class'),
              ),
            ],
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                var item = Student(
                  id: 0,
                  fullName: fullNameController.text.trim(),
                  className: classNameController.text.trim(),
                );
                _save(item);
              },
              label: Text('Save'),
              icon: Icon(Icons.save),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              label: Text('Cancel'),
              icon: Icon(Icons.cancel),
            ),
          ],
        );
      },
    );
  }

  void _save(Student obj) async {
    int ret = await StudentRepository.add(obj);
    if (!mounted) return;
    if (ret > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Insert success')),
      );
      _loadData();
      Navigator.pop(context);
    }
  }

  void _delete(int id) async {
    int ret = await StudentRepository.delete(id);
    if (!mounted) return;
    if (ret > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete success')),
      );
      _loadData();
    }
  }
}
