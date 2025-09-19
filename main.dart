import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: Homepage()),
  );
}

class Homepage extends StatelessWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue, // Main page background color
      appBar: AppBar(
        title: const Text('Maraon Route Transition'), // Updated title
        backgroundColor: Colors.blue[900], // Dark blue header
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                // Navigate to Page 2 with a bottom-to-top transition
                Navigator.of(
                  context,
                ).push(_createRoute(Page2(), Offset(0.0, 1.0)));
              },
              child: const Text(
                'Page 2 ^^',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                // Navigate to Page 3 with a left-to-right transition
                Navigator.of(
                  context,
                ).push(_createRoute(Page3(), const Offset(-1.0, 0.0)));
              },
              child: const Text(
                'Page 3 >>',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: () {
                // Navigate to Page 4 with a right-to-left transition
                Navigator.of(
                  context,
                ).push(_createRoute(Page4(), const Offset(1.0, 0.0)));
              },
              child: const Text(
                'Page 4 <<',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Function to create a custom route with a slide transition
Route _createRoute(Widget page, Offset beginOffset) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var end = Offset.zero;
      var curve = Curves.ease;

      var tween = Tween(
        begin: beginOffset,
        end: end,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('Page 2'),
      ),
      body: const Center(child: Text('This is Page 2')),
    );
  }
}

class Page3 extends StatelessWidget {
  const Page3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text('Page 3'),
      ),
      body: const Center(child: Text('This is Page 3')),
    );
  }
}

class Page4 extends StatelessWidget {
  const Page4({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text('Page 4'),
      ),
      body: const Center(child: Text('This is Page 4')),
    );
  }
}
