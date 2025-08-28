import 'package:flutter/material.dart';

class NoteDetailsScrn extends StatelessWidget {
  const NoteDetailsScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back)),
        title: Text(
          "Notes Title",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Note title",
              maxLines: 3,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Text(
              "John Felix Anthony Cena ( born April 23, 1977) is an American actor and professional wrestler. As a wrestler, he has been signed to WWE since 2001, and is a record 16-time world champion as recognized by WWE.[a] He is widely regarded as one of the greatest professional wrestlers of all time.",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
