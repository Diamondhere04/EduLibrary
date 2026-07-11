import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/contact_model.dart';
import 'add_contact_page.dart';
import 'dart:io';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  List<Contact> contacts = [];
  int? expandedIndex;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await DBHelper.instance.getAll();
    setState(() => contacts = data);
  }

  void deleteData(int id) async {
    await DBHelper.instance.delete(id);
    loadData();
  }

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Kontak"),
        content: const Text("Yakin ingin menghapus kontak ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () async {
              await DBHelper.instance.delete(id);
              Navigator.pop(context);
              loadData();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Kontak berhasil dihapus")),
              );
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Contact")),
      body: contacts.isEmpty
          ? const Center(child: Text("Belum ada kontak"))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final c = contacts[index];

                return InkWell(
                  onTap: () {
                    setState(() {
                      expandedIndex = expandedIndex == index ? null : index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // 🔹 HEADER
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: c.photo != null
                                  ? FileImage(File(c.photo!))
                                  : null,
                              child: c.photo == null
                                  ? const Icon(Icons.person)
                                  : null,
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    c.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    c.phone,
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),

                            // ✏️ EDIT
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => AddContactPage(contact: c),
                                  ),
                                );
                                loadData();
                              },
                            ),

                            // 🗑 DELETE
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => confirmDelete(c.id!),
                            ),

                            // 🔽 ICON
                            Icon(
                              expandedIndex == index
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              color: Colors.grey,
                            ),
                          ],
                        ),

                        // 🔥 EXPAND CONTENT (NO FOTO LAGI)
                        if (expandedIndex == index) ...[
                          const SizedBox(height: 10),
                          const Divider(),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.email,
                                  size: 18, color: Colors.blue),
                              const SizedBox(width: 8),
                              Expanded(child: Text(c.email)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 18, color: Colors.blue),
                              const SizedBox(width: 8),
                              Expanded(child: Text(c.address)),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddContactPage()),
          );
          loadData();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
