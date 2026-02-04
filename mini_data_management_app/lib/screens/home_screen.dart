
import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storage = StorageService();
  final AuthService _authService = AuthService();
  
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  
  List<Map<String, String>> _addresses = [];
  String? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _cityController.dispose();
    _streetController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    _currentUser = _authService.getCurrentUser();
    
    String storageKey = _currentUser != null ? 'addresses_$_currentUser' : 'addresses';
    String? addressesJson = _storage.getString(storageKey);

    if (addressesJson != null) {
      try {
        List<dynamic> decoded = jsonDecode(addressesJson);
        setState(() {
          _addresses = decoded.map((item) => Map<String, String>.from(item)).toList();
        });
      } catch (e) {
        print('Error decoding addresses: $e');
      }
    }
  }

  Future<void> _addAddress() async {
    String city = _cityController.text.trim();
    String street = _streetController.text.trim();

    if (city.isEmpty || street.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill both City and Street fields')),
      );
      return;
    }

    Map<String, String> newAddress = {
      'city': city,
      'street': street,
    };

    setState(() {
      _addresses.add(newAddress);
    });

    String jsonString = jsonEncode(_addresses);
    String storageKey = _currentUser != null ? 'addresses_$_currentUser' : 'addresses';
    await _storage.setString(storageKey, jsonString);

    _cityController.clear();
    _streetController.clear();
    FocusScope.of(context).unfocus();
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16.0),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Add New Address',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: 'City',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _streetController,
                    decoration: const InputDecoration(
                      labelText: 'Street',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _addAddress,
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
          ),
          
          const Divider(),
          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Saved Addresses',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Expanded(
            child: _addresses.isEmpty
                ? const Center(child: Text('No addresses added yet.'))
                : ListView.builder(
                    itemCount: _addresses.length,
                    itemBuilder: (context, index) {
                      final address = _addresses[index];
                      return ListTile(
                        leading: const Icon(Icons.location_on, color: Colors.blue),
                        title: Text(address['street'] ?? ''),
                        subtitle: Text(address['city'] ?? ''),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}