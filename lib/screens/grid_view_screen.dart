
import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> employees = const [
    {
      "name": "Rachel",
      "image": "https://i.pravatar.cc/150?img=1",
    },
    {
      "name": "Shristina",
      "image": "https://i.pravatar.cc/150?img=2",
    },
    {
      "name": "Harry",
      "image": "https://i.pravatar.cc/150?img=3",
    },
    {
      "name": "Aakriti",
      "image": "https://i.pravatar.cc/150?img=4",
    },
    {
      "name": "Silvani",
      "image": "https://i.pravatar.cc/150?img=5",
    },
    {
      "name": "Romeo",
      "image": "https://i.pravatar.cc/150?img=6",
    },
    {
      "name": "Bounty",
      "image": "https://i.pravatar.cc/150?img=7",
    },
    {
      "name": "Nisha",
      "image": "https://i.pravatar.cc/150?img=8",
    },
    {
      "name": "Alish",
      "image": "https://i.pravatar.cc/150?img=9",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid View Screen"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: employees.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      employees[index]["image"]!,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    employees[index]["name"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}