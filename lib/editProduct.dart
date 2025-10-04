import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'addProduct.dart';
import 'homePage.dart';

class EditProductPage extends StatefulWidget {
  final Map product;
  const EditProductPage({super.key, required this.product});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  late String name;
  late String description;
  late String price;

  final String apiUrl = 'http://localhost:8001/products';

  @override
  void initState() {
    super.initState();
    name = widget.product['name'];
    description = widget.product['description'];
    price = widget.product['price'].toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "Name"),
                initialValue: name,
                onChanged: (val) => name = val,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Description"),
                initialValue: description,
                onChanged: (val) => description = val,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter description" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                initialValue: price,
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
                      final response = await http.put(
                        Uri.parse('$apiUrl/${widget.product['id']}'),
                        headers: {'Content-Type': 'application/json'},
                        body: json.encode({
                          'name': name,
                          'description': description,
                          'price': priceValue,
                        }),
                      );
                      if (response.statusCode == 200) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Product updated!")),
                        );
                        Navigator.pop(context);
                      } else {
                        throw Exception(
                          'Failed to update: ${response.statusCode}',
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Error: $e")));
                    }
                  }
                },
                child: const Text("Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
