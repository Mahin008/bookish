import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class BookDetailsPage extends StatefulWidget {
  final String bookId;

  const BookDetailsPage({super.key, required this.bookId});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  late DatabaseReference bookRef;
  Map<String, dynamic>? bookData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    bookRef = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL:
      'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app',
    ).ref('Books/${widget.bookId}');

    fetchBookDetails();
  }

  Future<void> fetchBookDetails() async {
    final snapshot = await bookRef.get();
    if (snapshot.exists) {
      setState(() {
        bookData = Map<String, dynamic>.from(snapshot.value as Map);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
        bookData = null;
      });
    }
  }

  void requestBorrow() async {
    final user = FirebaseAuth.instance.currentUser;
    final userId = user?.uid;

    // ✅ Check if current user is the book uploader
    final ownerId = bookData?['owner_id'];
    if (ownerId == userId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("⚠️ You can't request your own book!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final borrowRef = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL:
      'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app',
    ).ref('BorrowRequests/${widget.bookId}/$userId');

    try {
      final snapshot = await borrowRef.get();

      if (snapshot.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("⚠️ You have already requested this book!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      await borrowRef.set({
        'book_title': bookData?['title'] ?? '',
        'author_name': bookData?['author_name'] ?? '',
        'genre': bookData?['genre'] ?? '',
        'description': bookData?['description'] ?? '',
        'timestamp': DateTime.now().toIso8601String(),
        'requester_id': userId,
        'requester_email': user?.email ?? '',
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Borrow request sent successfully!"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Failed to request book: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Details"),
        backgroundColor: Colors.orange[300],
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : bookData == null
          ? const Center(child: Text("Book not found"))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Book ID: ${widget.bookId}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                bookData?['title'] ?? 'No Title',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Author: ${bookData?['author_name'] ?? 'Unknown'}",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                "Genre: ${bookData?['genre'] ?? 'N/A'}",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),
              const Text(
                "Description:",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                bookData?['description'] ??
                    'No description provided.',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[400],
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: requestBorrow,
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: const Text(
                    "Request Borrow",
                    style: TextStyle(
                        fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
