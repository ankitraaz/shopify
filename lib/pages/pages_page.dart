import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;

class PagesPage extends StatefulWidget {
  const PagesPage({super.key});

  @override
  State<PagesPage> createState() => _PagesPageState();
}

class _PagesPageState extends State<PagesPage> {
  final _formKey = GlobalKey<FormState>();

  final titleCtrl = TextEditingController();
  final contentCtrl = TextEditingController();
  final seoTitleCtrl = TextEditingController();
  final seoDescCtrl = TextEditingController();
  final urlHandleCtrl = TextEditingController();

  String visibility = 'Hidden';
  String template = 'Default page';

  String? uploadedFileUrl;

  Future<void> pickAndUploadFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'pdf'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final fileName = path.basename(file.path);

      final ref = FirebaseStorage.instance.ref().child(
        'page_uploads/$fileName',
      );
      await ref.putFile(file);
      final url = await ref.getDownloadURL();

      setState(() {
        uploadedFileUrl = url;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Uploaded: $fileName")));
    }
  }

  Future<void> _savePage() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await FirebaseFirestore.instance.collection('pages').add({
        'title': titleCtrl.text,
        'content': contentCtrl.text,
        'visibility': visibility,
        'template': template,
        'seo_title': seoTitleCtrl.text,
        'seo_description': seoDescCtrl.text,
        'url_handle': urlHandleCtrl.text,
        'file_url': uploadedFileUrl,
        'created_at': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Page saved successfully")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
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
            const Text('Add Page', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: "Title",
                      hintText: "e.g. About Us, FAQ, etc.",
                    ),
                    validator: (val) =>
                        val!.isEmpty ? "Title is required" : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: contentCtrl,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      labelText: "Content",
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: pickAndUploadFile,
                    icon: const Icon(Icons.upload_file),
                    label: const Text("Upload PDF/Image"),
                  ),
                  if (uploadedFileUrl != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        "Uploaded File URL: $uploadedFileUrl",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  const SizedBox(height: 12),
                  const Text("Visibility"),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'Visible',
                        groupValue: visibility,
                        onChanged: (val) => setState(() => visibility = val!),
                      ),
                      const Text("Visible"),
                      Radio<String>(
                        value: 'Hidden',
                        groupValue: visibility,
                        onChanged: (val) => setState(() => visibility = val!),
                      ),
                      const Text("Hidden"),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: template,
                    decoration: const InputDecoration(labelText: "Template"),
                    items: ['Default page', 'Contact page']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) => setState(() => template = val!),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Search engine listing",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: seoTitleCtrl,
                    decoration: const InputDecoration(labelText: "Page title"),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: seoDescCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: "Meta description",
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: urlHandleCtrl,
                    decoration: const InputDecoration(
                      labelText: "URL handle",
                      prefixText: "pages/",
                    ),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: ElevatedButton(
                      onPressed: _savePage,
                      child: const Text("Save"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
