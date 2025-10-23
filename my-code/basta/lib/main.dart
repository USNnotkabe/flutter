import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List data = [];
  TextEditingController sectionController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  String url = 'http://127.0.0.1:8000/api/sections';

  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    var response = await http.get(Uri.parse(url));
    var result = json.decode(response.body);
    setState(() {
      data = result['data'];
    });
  }

  void showAddDialog() {
    sectionController.clear();
    yearController.clear();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add Section'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: sectionController,
                decoration: InputDecoration(hintText: 'Section'),
              ),
              TextField(
                controller: yearController,
                decoration: InputDecoration(hintText: 'Year'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                createData();
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void showEditDialog(item) {
    sectionController.text = item['section'];
    yearController.text = item['year'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Section'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: sectionController,
                decoration: InputDecoration(hintText: 'Section'),
              ),
              TextField(
                controller: yearController,
                decoration: InputDecoration(hintText: 'Year'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                updateData(item['id']);
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void createData() async {
    if (sectionController.text.isEmpty || yearController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please fill all fields')));
      return;
    }

    await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'section': sectionController.text,
        'year': yearController.text,
      }),
    );
    getData();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Data added successfully')));
  }

  void updateData(int id) async {
    if (sectionController.text.isEmpty || yearController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please fill all fields')));
      return;
    }

    await http.put(
      Uri.parse('$url/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'section': sectionController.text,
        'year': yearController.text,
      }),
    );
    getData();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Data updated successfully')));
  }

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Delete'),
          content: Text('Are you sure you want to delete this?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                deleteData(id);
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void deleteData(int id) async {
    await http.delete(Uri.parse('$url/$id'));
    getData();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Data deleted successfully')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Colleen & Khenn    CRUD')),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(data[index]['section']),
            subtitle: Text(data[index]['year']),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => showEditDialog(data[index]),
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => confirmDelete(data[index]['id']),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
