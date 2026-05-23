import 'package:flutter/material.dart';

class DiscussionForumScreen extends StatelessWidget {
  const DiscussionForumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final discussions = [
      {
        'title': 'How to solve triple integrals?',
        'author': 'John Doe',
        'replies': 12,
        'category': 'Mathematics'
      },
      {
        'title': 'Best resources for learning Flutter',
        'author': 'Jane Smith',
        'replies': 25,
        'category': 'Computer Science'
      },
      {
        'title': 'Organic Chemistry mechanism help',
        'author': 'Sam Wilson',
        'replies': 5,
        'category': 'Chemistry'
      },
      {
        'title': 'Tips for the upcoming midterm',
        'author': 'Emma Brown',
        'replies': 18,
        'category': 'General'
      },
    ];

    return Scaffold(
      body: ListView.builder(
        itemCount: discussions.length,
        itemBuilder: (context, index) {
          final post = discussions[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                post['title'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('Started by ${post['author']} • ${post['category']}'),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.comment, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('${post['replies']} replies', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              isThreeLine: true,
              onTap: () {},
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'New Discussion',
        child: const Icon(Icons.add_comment),
      ),
    );
  }
}
