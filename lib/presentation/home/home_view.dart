import 'package:flutter/material.dart';
import 'package:test_interview/core/shared_pref.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expance Tracker"),
        actions: [
          IconButton(
            onPressed: () {
              SharedPref().logout(context);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(child: Text("Home")),
    );
  }
}
