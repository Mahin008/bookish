import 'package:bookish/auth/auth_gate.dart';
import 'package:bookish/pages/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseDatabase database= FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: 'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app',
  );
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home:AuthGate(),
  ));
}
