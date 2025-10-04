import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String description = '';
  String price = '';

  final String apiUrl = 'http://localhost:8001/products';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "Name"),
                onChanged: (val) => name = val,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Description"),
                onChanged: (val) => description = val,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter description" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                onChanged: (val) => price = val,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter price" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    try {
                      double priceValue = double.tryParse(price) ?? 0;
                      await http.post(
                        Uri.parse(apiUrl),
                        // บอก server ว่า “ข้อมูลที่เราส่งไปเป็น JSON”
                        //ถ้าไม่ใส่ บาง server อาจไม่เข้าใจว่าข้อมูลเป็น JSON → ส่งผลให้เกิด error 400 หรือ 500
                        headers: {'Content-Type': 'application/json'},
                        body: json.encode({
                          'name': name,
                          'description': description,
                          'price': priceValue,
                        }),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Product added!")),
                      );
                      Navigator.pop(context);
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Error: $e")));
                    }
                  }
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
