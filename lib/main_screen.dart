import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  final bool isGuest;

  const MainScreen({super.key, required this.isGuest});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isGuest ? 'Guest Mode' : 'User Mode'),
      ),
      body: Center(
        child: Text(
          _pageTitle(),
          style: const TextStyle(fontSize: 20),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
         
          if (widget.isGuest && (index == 2 || index == 3 || index == 4)) {
            _showLoginRequired(context);
            return;
          }

          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  String _pageTitle() {
    switch (currentIndex) {
      case 0:
        return 'Home (Feed)';
      case 1:
        return 'Search';
      case 2:
        return 'Add (Login required)';
      case 3:
        return 'Messages (Login required)';
      case 4:
        return 'Profile';
      default:
        return '';
    }
  }

  void _showLoginRequired(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Login required'),
        content: const Text('Бул функция логинден кийин ачылат'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
