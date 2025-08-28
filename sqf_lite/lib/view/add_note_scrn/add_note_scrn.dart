import 'package:flutter/material.dart';

class AddNoteScrn extends StatefulWidget {
  const AddNoteScrn({super.key});

  @override
  State<AddNoteScrn> createState() => _AddNoteScrnState();
}

class _AddNoteScrnState extends State<AddNoteScrn> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ADD NOTE"),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              maxLines: 10,
              minLines: 5,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: "title",
                label: Text(
                  "description",
                  style: TextStyle(color: Colors.white),
                ),
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),
            DropdownButton(
              hint: Text(
                "Select",
                style: TextStyle(color: Colors.white),
              ),
              items: [],
              onChanged: (value) {},
            )
          ],
        ),
      ),
    );
  }
}
