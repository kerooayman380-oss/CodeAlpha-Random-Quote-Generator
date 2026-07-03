import 'dart:math';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> quotes = [
    {
      "quote": "Believe you can and you're halfway there.",
      "author": "Theodore Roosevelt",
    },
    {
      "quote":
      "Success is not final. Failure is not fatal. It is the courage to continue that counts.",
      "author": "Winston Churchill",
    },
    {
      "quote": "The future depends on what you do today.",
      "author": "Mahatma Gandhi",
    },
    {
      "quote": "Dream big and dare to fail.",
      "author": "Norman Vaughan",
    },
    {
      "quote": "Stay hungry. Stay foolish.",
      "author": "Steve Jobs",
    },
    {
      "quote": "Do one thing every day that scares you.",
      "author": "Eleanor Roosevelt",
    },
    {
      "quote": "Your only limit is your mind.",
      "author": "Unknown",
    },
    {
      "quote": "Opportunities don't happen. You create them.",
      "author": "Chris Grosser",
    },
    {
      "quote": "Don't watch the clock; do what it does. Keep going.",
      "author": "Sam Levenson",
    },
    {
      "quote": "Great things never come from comfort zones.",
      "author": "Unknown",
    },
    {
      "quote": "Small steps every day lead to big results.",
      "author": "Unknown",
    },
    {
      "quote": "Discipline is the bridge between goals and accomplishment.",
      "author": "Jim Rohn",
    },
    {
      "quote": "Action is the foundational key to all success.",
      "author": "Pablo Picasso",
    },
    {
      "quote": "Don't be afraid to give up the good to go for the great.",
      "author": "John D. Rockefeller",
    },
    {
      "quote": "Everything you can imagine is real.",
      "author": "Pablo Picasso",
    },
    {
      "quote": "The secret of getting ahead is getting started.",
      "author": "Mark Twain",
    },
    {
      "quote": "Push yourself because no one else is going to do it for you.",
      "author": "Unknown",
    },
  ];

  int currentIndex = 0;

  void randomQuote() {
    setState(() {
      currentIndex = Random().nextInt(quotes.length);
    });
  }

  @override
  void initState() {
    super.initState();
    randomQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xffF8F9FF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Random Quote",
          style: TextStyle(
            color: Color(0xff3525CD),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Quote ${currentIndex + 1} of ${quotes.length}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        '"${quotes[currentIndex]["quote"]!}"',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff3525CD),
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        "- ${quotes[currentIndex]["author"]!}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: randomQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3525CD),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "New Quote",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}