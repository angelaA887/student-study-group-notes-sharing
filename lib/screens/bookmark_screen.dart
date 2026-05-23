import 'package:flutter/material.dart';

import '../services/bookmark_service.dart';

class BookmarkScreen
    extends StatefulWidget {

  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() =>
      _BookmarkScreenState();
}

class _BookmarkScreenState
    extends State<BookmarkScreen> {

  final BookmarkService
  bookmarkService =
  BookmarkService();

  List<Map<String, dynamic>>
  bookmarks = [];

  @override
  void initState() {

    super.initState();

    loadBookmarks();
  }

  Future loadBookmarks() async {

    final data =
    await bookmarkService
        .getBookmarks();

    setState(() {

      bookmarks = data;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text(
          "Bookmarked Notes",
        ),
      ),

      body: bookmarks.isEmpty

          ? const Center(
        child:
        Text("No bookmarks yet"),
      )

          : ListView.builder(

        itemCount:
        bookmarks.length,

        itemBuilder:
            (context, index) {

          final note =
          bookmarks[index];

          return Card(

            margin:
            const EdgeInsets.all(10),

            child: ListTile(

              title:
              Text(note['title']),

              subtitle:
              Text(note['content']),

              trailing:
              IconButton(

                icon:
                const Icon(
                  Icons.delete,
                ),

                onPressed: () async {

                  await bookmarkService
                      .removeBookmark(
                    index,
                  );

                  loadBookmarks();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}