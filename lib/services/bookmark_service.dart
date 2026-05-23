import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {

  static const String
  bookmarkKey = "bookmarked_notes";

  Future saveBookmark(
      String title,
      String content,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> bookmarks =
        prefs.getStringList(
          bookmarkKey,
        ) ?? [];

    Map<String, dynamic> note = {

      'title': title,
      'content': content,
    };

    bookmarks.add(jsonEncode(note));

    await prefs.setStringList(
      bookmarkKey,
      bookmarks,
    );
  }

  Future<List<Map<String, dynamic>>>
  getBookmarks() async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> bookmarks =
        prefs.getStringList(
          bookmarkKey,
        ) ?? [];

    return bookmarks.map((note) {

      return jsonDecode(note)
      as Map<String, dynamic>;

    }).toList();
  }

  Future removeBookmark(
      int index,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> bookmarks =
        prefs.getStringList(
          bookmarkKey,
        ) ?? [];

    bookmarks.removeAt(index);

    await prefs.setStringList(
      bookmarkKey,
      bookmarks,
    );
  }
}