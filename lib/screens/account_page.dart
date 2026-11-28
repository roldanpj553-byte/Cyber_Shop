
import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Account'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 55,
                child: Icon(
                  Icons.person,
                  size: 65,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'My Profile',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              const ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Name'),
                subtitle: Text('Cyber Shop User'),
              ),
              const ListTile(
                leading: Icon(Icons.email_outlined),
                title: Text('Email'),
                subtitle: Text('user@example.com'),
              ),
              const ListTile(
                leading: Icon(Icons.shopping_bag_outlined),
                title: Text('Account'),
                subtitle: Text('Customer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
