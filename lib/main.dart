import 'package:flutter/material.dart';

void main() {
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> names = [
    'Alice',
    'Elena',
    'Kelly',
    'John',
    'Jenna',
    'Anna',
    'Caroline',
    'Bonnie',
    'Damon',
    'Stefan',
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        foregroundColor: Colors.purple,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.chat)),
        title: Text('Chats'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.add_ic_call))],
      ),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  names[index][0],
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(names[index]),
              subtitle: Text('Last Seen...', style: TextStyle(fontSize: 12)),
              trailing: IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_forward_ios),
                color: theme.primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
