import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../database/db_helper.dart';
import '../models/contact_model.dart';

class AddContactPage extends StatefulWidget {
  final Contact? contact;

  const AddContactPage({super.key, this.contact});

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  final name = TextEditingController();
  final address = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();

  File? imageFile;

  @override
  void initState() {
    super.initState();

    if (widget.contact != null) {
      name.text = widget.contact!.name;
      address.text = widget.contact!.address;
      phone.text = widget.contact!.phone;
      email.text = widget.contact!.email;

      if (widget.contact!.photo != null) {
        imageFile = File(widget.contact!.photo!);
      }
    }
  }

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  void save() async {
    final contact = Contact(
      id: widget.contact?.id,
      name: name.text,
      address: address.text,
      phone: phone.text,
      email: email.text,
      photo: imageFile?.path,
    );

    if (widget.contact == null) {
      await DBHelper.instance.insert(contact);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kontak berhasil disimpan")),
      );
    } else {
      await DBHelper.instance.update(contact);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kontak berhasil diperbarui")),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contact == null ? "Tambah Kontak" : "Edit Kontak"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage:
                    imageFile != null ? FileImage(imageFile!) : null,
                child: imageFile == null
                    ? const Icon(Icons.camera_alt, size: 30)
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
                controller: name,
                decoration: const InputDecoration(labelText: "Nama")),
            TextField(
                controller: address,
                decoration: const InputDecoration(labelText: "Alamat")),
            TextField(
                controller: phone,
                decoration: const InputDecoration(labelText: "Telepon")),
            TextField(
                controller: email,
                decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: save, child: const Text("Simpan")),
          ],
        ),
      ),
    );
  }
}
