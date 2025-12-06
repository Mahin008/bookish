import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class RequestedBooksPage extends StatefulWidget {
  const RequestedBooksPage({super.key});

  @override
  State<RequestedBooksPage> createState() => _RequestedBooksPageState();
}

class _RequestedBooksPageState extends State<RequestedBooksPage> {
  final user = FirebaseAuth.instance.currentUser;
  final db = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
    'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  bool isLoading = true;
  List<Map<String, dynamic>> requestedBooks = [];

  @override
  void initState() {
    super.initState();
    fetchRequestedBooks();
  }

  Future<void> fetchRequestedBooks() async {
    final borrowRef = db.ref('BorrowRequests');
    final bookRef = db.ref('Books');

    DataSnapshot borrowSnapshot = await borrowRef.get();
    DataSnapshot bookSnapshot = await bookRef.get();

    List<Map<String, dynamic>> temp = [];

    if (borrowSnapshot.exists && bookSnapshot.exists) {
      final borrowData = borrowSnapshot.value as Map<dynamic, dynamic>;
      final bookData = bookSnapshot.value as Map<dynamic, dynamic>;

      // Loop through all borrow requests
      borrowData.forEach((borrowKey, requests) {
        final requestsMap = Map<String, dynamic>.from(requests);
        requestsMap.forEach((requesterId, requestDetails) {
          final req = Map<String, dynamic>.from(requestDetails);
          final bookId = borrowKey.toString();

          // Check if this book belongs to the logged-in user
          if (bookData.containsKey(bookId)) {
            final bookInfo =
            Map<String, dynamic>.from(bookData[bookId] as Map<dynamic, dynamic>);
            if (bookInfo['owner_id'] == user?.uid) {
              temp.add({
                'book_id': bookId,
                'book_title': req['book_title'] ?? '',
                'author_name': req['author_name'] ?? '',
                'genre': req['genre'] ?? '',
                'description': req['description'] ?? '',
                'requester_email': req['requester_email'] ?? '',
                'requester_id': req['requester_id'] ?? '',
              });
            }
          }
        });
      });
    }

    setState(() {
      requestedBooks = temp;
      isLoading = false;
    });
  }

  Future<void> confirmRequest(String bookId, String requesterId) async {
    final bookRef = db.ref('Books/$bookId');
    final requestRef = db.ref('BorrowRequests/$bookId/$requesterId');

    // Delete both the book and its request
    await bookRef.remove();
    await requestRef.remove();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Request confirmed and book removed from listing!"),
        backgroundColor: Colors.green,
      ),
    );

    // Refresh UI
    fetchRequestedBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Requested Books"),
        centerTitle: true,
        backgroundColor: Colors.orange[400],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : requestedBooks.isEmpty
          ? const Center(
        child: Text(
          "No requests for your books yet!",
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: requestedBooks.length,
        itemBuilder: (context, index) {
          final book = requestedBooks[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book['book_title'] ?? '',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text("Author: ${book['author_name']}"),
                  Text("Genre: ${book['genre']}"),
                  Text("Requested by: ${book['requester_email']}"),
                  const SizedBox(height: 8),
                  Text(
                    book['description'] ?? '',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: () => confirmRequest(
                        book['book_id'],
                        book['requester_id'],
                      ),
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text("Confirm Request"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[600],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
