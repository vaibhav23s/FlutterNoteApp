import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController task1 = TextEditingController();
  TextEditingController task2 = TextEditingController();

  List<Map<String, String>> notes = [];

  
  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  
  Future<void> saveNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String data = jsonEncode(notes);
    await prefs.setString("notes", data);
  }

  
  Future<void> loadNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("notes");

    if (data != null) {
      List decoded = jsonDecode(data);
      setState(() {
        notes = decoded.map<Map<String, String>>((e) {
          return {
            "title": e["title"],
            "subtitle": e["subtitle"],
          };
        }).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          CircleAvatar()
        ],
        backgroundColor: const Color.fromRGBO(254, 224, 202, 1),
        title: Text(
          'Note Zone',
          style: GoogleFonts.laBelleAurore(fontSize: 24),
        ),
        
      ),

      body: notes.isEmpty
          ? const Center(child: Text("add new note"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.note),
                    title: Text(notes[index]['title'] ?? ''),
                    subtitle: Text(notes[index]['subtitle'] ?? ''),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          notes.removeAt(index);
                        });
                        saveNotes();
                      },
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("Add Note"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: task1,
                      decoration: const InputDecoration(
                        labelText: "Title",
                      ),
                    ),
                    TextField(
                      controller: task2,
                      decoration: const InputDecoration(
                        labelText: "Description",
                      ),
                    ),
                  ],
                ),
                actions: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(77, 242, 246, 100)
                    ),
                    onPressed: () {
                      if (task1.text.isNotEmpty) {
                        setState(() {
                          notes.add({
                            "title": task1.text,
                            "subtitle": task2.text,
                          });
                        });

                        saveNotes();

                        task1.clear();
                        task2.clear();
                        Navigator.pop(context);
                      }
                    },
                    child: const Text("Save",style:TextStyle(color: Colors.white),),
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}
