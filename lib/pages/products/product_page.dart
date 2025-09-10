import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<ProductPage> {
  final _formKey = GlobalKey<FormState>();
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final comparePriceCtrl = TextEditingController();
  final costCtrl = TextEditingController();
  final quantityCtrl = TextEditingController();
  final weightCtrl = TextEditingController();
  final skuCtrl = TextEditingController();
  final seoTitleCtrl = TextEditingController();
  final seoDescCtrl = TextEditingController();

  String status = 'Active';
  String category = '';
  String? uploadedMediaUrl;
  bool isPhysical = true;
  bool continueSelling = false;
  bool hasSku = false;

  Future<void> pickAndUploadMedia() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'mp4', 'glb'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final fileName = path.basename(file.path);
      final ref = FirebaseStorage.instance.ref().child(
        'product_media/$fileName',
      );
      await ref.putFile(file);
      final url = await ref.getDownloadURL();
      setState(() => uploadedMediaUrl = url);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Uploaded: $fileName")));
    }
  }

  Future<void> saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    final price = double.tryParse(priceCtrl.text.trim()) ?? 0;
    final comparePrice = double.tryParse(comparePriceCtrl.text.trim()) ?? 0;
    final cost = double.tryParse(costCtrl.text.trim()) ?? 0;
    final quantity = int.tryParse(quantityCtrl.text.trim()) ?? 0;
    final weight = double.tryParse(weightCtrl.text.trim()) ?? 0;

    final profit = price - cost;
    final margin = (price > 0)
        ? ((profit / price) * 100).toStringAsFixed(2)
        : '0';

    try {
      await FirebaseFirestore.instance.collection('products').add({
        'title': titleCtrl.text.trim(),
        'description': descCtrl.text.trim(),
        'media_url': uploadedMediaUrl,
        'category': category,
        'price': price,
        'compare_at_price': comparePrice,
        'cost_per_item': cost,
        'profit': profit,
        'margin_percent': margin,
        'quantity': quantity,
        'continue_selling': continueSelling,
        'sku': skuCtrl.text.trim(),
        'has_sku': hasSku,
        'is_physical': isPhysical,
        'weight': weight,
        'status': status,
        'seo_title': seoTitleCtrl.text.trim(),
        'seo_description': seoDescCtrl.text.trim(),
        'created_at': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product saved successfully")),
      );
      _formKey.currentState?.reset();
      setState(() {
        uploadedMediaUrl = null;
        continueSelling = false;
        hasSku = false;
        isPhysical = true;
        status = 'Active';
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    priceCtrl.dispose();
    comparePriceCtrl.dispose();
    costCtrl.dispose();
    quantityCtrl.dispose();
    weightCtrl.dispose();
    skuCtrl.dispose();
    seoTitleCtrl.dispose();
    seoDescCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/shopify.png', height: 28),
            const SizedBox(width: 10),
            const Text('Add Product', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: descCtrl,
                maxLines: 4,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: pickAndUploadMedia,
                icon: const Icon(Icons.upload),
                label: const Text("Upload Media"),
              ),
              if (uploadedMediaUrl != null)
                Text(
                  "Uploaded URL: $uploadedMediaUrl",
                  style: const TextStyle(fontSize: 12),
                ),
              const Divider(),

              TextFormField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Price"),
              ),
              TextFormField(
                controller: comparePriceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Compare-at Price",
                ),
              ),
              TextFormField(
                controller: costCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Cost per item"),
              ),
              const Divider(),

              TextFormField(
                controller: quantityCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Quantity"),
              ),
              Row(
                children: [
                  Checkbox(
                    value: continueSelling,
                    onChanged: (val) => setState(() => continueSelling = val!),
                  ),
                  const Text("Continue selling when out of stock"),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: hasSku,
                    onChanged: (val) => setState(() => hasSku = val!),
                  ),
                  const Text("This product has a SKU or barcode"),
                ],
              ),
              if (hasSku)
                TextFormField(
                  controller: skuCtrl,
                  decoration: const InputDecoration(labelText: "SKU"),
                ),
              const Divider(),

              Row(
                children: [
                  Checkbox(
                    value: isPhysical,
                    onChanged: (val) => setState(() => isPhysical = val!),
                  ),
                  const Text("This is a physical product"),
                ],
              ),
              TextFormField(
                controller: weightCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Weight (kg)"),
              ),
              const Divider(),

              DropdownButtonFormField<String>(
                value: status,
                items: ['Active', 'Draft']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) => setState(() => status = val!),
                decoration: const InputDecoration(labelText: "Status"),
              ),
              const Divider(),

              TextFormField(
                controller: seoTitleCtrl,
                decoration: const InputDecoration(labelText: "SEO Title"),
              ),
              TextFormField(
                controller: seoDescCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: "SEO Description"),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: saveProduct,
                child: const Text("Save Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
