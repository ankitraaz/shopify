import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SegmentsPage extends StatefulWidget {
  const SegmentsPage({super.key});

  @override
  State<SegmentsPage> createState() => _SegmentsPageState();
}

class _SegmentsPageState extends State<SegmentsPage> {
  final TextEditingController searchController = TextEditingController();
  final List<String> selectedSegmentIds = [];

  Stream<QuerySnapshot> getSegmentStream() {
    return FirebaseFirestore.instance
        .collection('segments')
        .orderBy('created_at', descending: true)
        .snapshots();
  }

  void _showCreateSegmentDialog() {
    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController percentageCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Create Segment"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: percentageCtrl,
              decoration: const InputDecoration(labelText: '% of customers'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameCtrl.text.isNotEmpty) {
                await FirebaseFirestore.instance.collection('segments').add({
                  'name': nameCtrl.text.trim(),
                  'percentage': percentageCtrl.text.trim(),
                  'created_at': FieldValue.serverTimestamp(),
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Create"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Segments"),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ElevatedButton(
              onPressed: _showCreateSegmentDialog,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              child: const Text("Create segment"),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search segments',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Container(
            color: Colors.grey.shade200,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: const [
                SizedBox(width: 40, child: Text("")),
                Expanded(
                  child: Text(
                    "Name",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  "% of customers",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: getSegmentStream(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text("Something went wrong"));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final name = data['name'] ?? '';
                  return name.toLowerCase().contains(
                    searchController.text.toLowerCase(),
                  );
                }).toList();

                if (docs.isEmpty) {
                  return const Center(child: Text("No segments found"));
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final name = data['name'] ?? '';
                    final percentage = data['percentage'] ?? '';

                    final isSelected = selectedSegmentIds.contains(doc.id);

                    return CheckboxListTile(
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedSegmentIds.add(doc.id);
                          } else {
                            selectedSegmentIds.remove(doc.id);
                          }
                        });
                      },
                      title: Text(name),
                      secondary: Text(percentage),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
