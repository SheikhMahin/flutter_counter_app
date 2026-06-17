import 'package:flutter/material.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final int counterValue;
  final VoidCallback onIncrement;

  const HomeScreen({
    super.key,
    required this.counterValue,
    required this.onIncrement,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('HomeScreen: initState called');
  }

  @override
  void dispose() {
    debugPrint('HomeScreen: dispose called');
    super.dispose();
  }

  void _navigateToDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(
          counterValue: widget.counterValue,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6FD),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF6FD),
        elevation: 0,
        titleSpacing: 24,
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),

            // Cursor / caret indicator matching screenshot flag shape
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 3,
                  height: 20,
                  color: const Color(0xFF4CAF50),
                ),
                Container(
                  width: 6,
                  height: 3,
                  color: const Color(0xFF4CAF50),
                ),
              ],
            ),

            const Spacer(),

            // Counter display section
            Center(
              child: Column(
                children: [
                  const Text(
                    'Counter value',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.counterValue}',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Increment button
                      ElevatedButton(
                        onPressed: widget.onIncrement,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEDE7F6),
                          foregroundColor: const Color(0xFF7B5EA7),
                          elevation: 0,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        child: const Text(
                          'Increment',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Open Details button
                      ElevatedButton(
                        onPressed: _navigateToDetails,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEDE7F6),
                          foregroundColor: const Color(0xFF7B5EA7),
                          elevation: 0,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        child: const Text(
                          'Open Details',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
