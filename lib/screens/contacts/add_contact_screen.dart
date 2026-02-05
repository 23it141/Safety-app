import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../models/contact_model.dart';
import '../../providers/contact_provider.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/primary_button.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _relationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Emergency Contact")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(
              label: "Name",
              hint: "Contact Name",
              prefixIcon: Icons.person,
              controller: _nameController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: "Phone Number",
              hint: "Contact Number",
              prefixIcon: Icons.phone,
              keyboardType: TextInputType.phone,
              controller: _numberController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: "Relationship",
              hint: "e.g. Parent, Sibling",
              prefixIcon: Icons.family_restroom,
              controller: _relationController,
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              text: "Save Contact",
              onPressed: () {
                if (_nameController.text.isNotEmpty &&
                    _numberController.text.isNotEmpty) {
                  final newContact = Contact(
                    id: const Uuid().v4(),
                    name: _nameController.text,
                    number: _numberController.text,
                    relationship: _relationController.text,
                  );
                  
                  Provider.of<ContactProvider>(context, listen: false)
                      .addContact(newContact);
                  
                  context.pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill required fields")),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
