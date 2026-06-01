import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  // Ortiz Premium Palette
  static const charcoalDark = Color(0xFF222831); 
  static const softGold = Color(0xFFD4AF37);  
  static const offWhite = Color(0xFFF5F5F5);

  final TextEditingController _controller = TextEditingController();

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // CREATE: Add task
  Future<void> _addTodo(String taskName) async {
    if (taskName.trim().isEmpty || _uid.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(_uid)
          .collection('todos')
          .add({
        'task': taskName.trim(),
        'isDone': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
      _controller.clear();
      _showSuccessToast("TASK SUCCESSFULLY ADDED");
    } catch (e) {
      debugPrint("Error adding task: $e");
    }
  }

  // UPDATE: Toggle status
  Future<void> _toggleTodoStatus(String docId, bool currentStatus) async {
    if (_uid.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(_uid)
          .collection('todos')
          .doc(docId)
          .update({'isDone': !currentStatus});
    } catch (e) {
      debugPrint("Error updating status: $e");
    }
  }

  // UPDATE: Edit text
  Future<void> _editTodoName(String docId, String currentText) async {
    _controller.text = currentText;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text(
          "UPDATE TASK", 
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: charcoalDark)
        ),
        content: TextField(
          controller: _controller,
          style: const TextStyle(color: charcoalDark, fontSize: 15),
          decoration: const InputDecoration(
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: softGold, width: 1.5)),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _controller.clear();
              Navigator.pop(context);
            },
            child: const Text("CANCEL", style: TextStyle(color: Colors.black38, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          TextButton(
            onPressed: () async {
              if (_controller.text.trim().isNotEmpty) {
                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(_uid)
                    .collection('todos')
                    .doc(docId)
                    .update({'task': _controller.text.trim()});
                _controller.clear();
                if (!mounted) return;
                Navigator.pop(context);
                _showSuccessToast("CHANGES SAVED");
              }
            },
            child: const Text("SAVE", style: TextStyle(color: softGold, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // DELETE: Permanent removal
  Future<void> _deleteTodo(String docId) async {
    if (_uid.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(_uid)
          .collection('todos')
          .doc(docId)
          .delete();
      _showSuccessToast("TASK REMOVED");
    } catch (e) {
      debugPrint("Error deleting task: $e");
    }
  }

  // NEW: Delete Confirmation Dialog
  void _confirmDelete(String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("DELETE TASK", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: charcoalDark)),
        content: const Text("Are you sure you want to delete this task?", style: TextStyle(color: Colors.black54, fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text("CANCEL", style: TextStyle(color: Colors.black38, fontSize: 12, fontWeight: FontWeight.bold))
          ),
          TextButton(
            onPressed: () {
              _deleteTodo(docId);
              Navigator.pop(context);
            }, 
            child: const Text("DELETE", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12))
          ),
        ],
      ),
    );
  }

  void _showSuccessToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(letterSpacing: 1.0, fontSize: 11, color: softGold, fontWeight: FontWeight.bold)),
        backgroundColor: charcoalDark,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("NEW TASK", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: charcoalDark)),
        content: TextField(
          controller: _controller,
          autofocus: true,
          style: const TextStyle(color: charcoalDark, fontSize: 15),
          decoration: const InputDecoration(
            hintText: "Enter task name...", 
            hintStyle: TextStyle(color: Colors.black26, fontSize: 14),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: softGold, width: 1.5)),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () { 
              _controller.clear(); 
              Navigator.pop(context); 
            }, 
            child: const Text("CANCEL", style: TextStyle(color: Colors.black38, fontSize: 12, fontWeight: FontWeight.bold))
          ),
          TextButton(
            onPressed: () { 
              _addTodo(_controller.text); 
              Navigator.pop(context); 
            }, 
            child: const Text("ADD TASK", style: TextStyle(color: softGold, fontWeight: FontWeight.bold, fontSize: 12))
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: offWhite,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          "TASK MANAGER", 
          style: TextStyle(fontWeight: FontWeight.w400, letterSpacing: 4.0, color: Colors.white, fontSize: 14)
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. TOP HERO GRADIENT SECTION
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [charcoalDark, Color(0xFF393E46)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40),
                Text(
                  "DAILY ACTIONS & TO-DOS",
                  style: TextStyle(
                    color: Colors.white30,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
          ),

          // 2. LIVE FIREBASE STREAM SEGMENT
          Expanded(
            child: _uid.isEmpty
                ? const Center(child: Text("Authentication missing. Please re-login."))
                : StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(_uid)
                        .collection('todos')
                        .orderBy('createdAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(color: softGold));
                      }
                      final docs = snapshot.data?.docs ?? [];
                      if (docs.isEmpty) {
                        return const Center(
                          child: Text(
                            "No tasks today.", 
                            style: TextStyle(color: Colors.black26, fontStyle: FontStyle.italic, fontSize: 14)
                          )
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final String docId = doc.id;
                          final String taskText = doc['task'] ?? '';
                          final bool isDone = doc['isDone'] ?? false;

                          return Dismissible(
                            key: Key(docId),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6.0),
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: Colors.redAccent.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                            ),
                            onDismissed: (direction) => _deleteTodo(docId),
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.02), 
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ],
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                leading: Checkbox(
                                  activeColor: softGold,
                                  checkColor: charcoalDark,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                  value: isDone,
                                  onChanged: (val) => _toggleTodoStatus(docId, isDone),
                                ),
                                title: Text(
                                  taskText,
                                  style: TextStyle(
                                    color: isDone ? Colors.black26 : charcoalDark,
                                    fontWeight: isDone ? FontWeight.normal : FontWeight.w500,
                                    fontSize: 14,
                                    decoration: isDone ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_note_rounded, size: 22, color: Colors.black26),
                                      onPressed: () => _editTodoName(docId, taskText),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Colors.redAccent),
                                      onPressed: () => _confirmDelete(docId),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: charcoalDark,
        foregroundColor: softGold,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        onPressed: _showAddDialog,
        child: const Icon(Icons.add_rounded, size: 28),
      ),
    );
  }
}