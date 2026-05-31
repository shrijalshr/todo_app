import 'package:flutter/material.dart';
import '../widgets/todo_item.dart';

// A simple model class to represent a Todo task
class Todo {
  String title;
  bool isDone;

  Todo({
    required this.title,
    this.isDone = false,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Our simple list of todos. It starts empty.
  final List<Todo> _todos = [];

  // A controller to read the text from the TextField when adding a new task
  final TextEditingController _textController = TextEditingController();

  // Function to add a new task to the list
  void _addTodo(String title) {
    if (title.isNotEmpty) {
      // Using setState tells Flutter to redraw the screen with the new item
      setState(() {
        _todos.add(Todo(title: title));
      });
      _textController.clear(); // Clear the text field for next time
    }
  }

  // Function to toggle the completion status of a task
  void _toggleTodo(int index) {
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;
    });
  }

  // Function to remove a task from the list
  void _deleteTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  // Show a simple dialog to get user input for a new task
  void _showAddTodoDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add a new task'),
          content: TextField(
            controller: _textController,
            decoration: const InputDecoration(
              hintText: 'e.g. Buy milk',
            ),
            autofocus: true,
          ),
          actions: [
            // Cancel button
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
                _textController.clear();
              },
              child: const Text('Cancel'),
            ),
            // Add button
            ElevatedButton(
              onPressed: () {
                _addTodo(_textController.text);
                Navigator.pop(context); // Close the dialog
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todo List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
      ),
      // If the list is empty, show a friendly message. Otherwise, show the list.
      body: _todos.isEmpty
          ? const Center(
              child: Text(
                'No tasks yet! Add one using the + button.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return TodoItem(
                  title: todo.title,
                  isDone: todo.isDone,
                  // Pass down the functions to the widget
                  onToggle: () => _toggleTodo(index),
                  onDelete: () => _deleteTodo(index),
                );
              },
            ),
      // A floating button at the bottom right to add new tasks
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    // Always dispose controllers when the widget is destroyed
    _textController.dispose();
    super.dispose();
  }
}
