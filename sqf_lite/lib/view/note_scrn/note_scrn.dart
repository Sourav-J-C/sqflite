import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:sqf_lite/view/add_note_scrn/add_note_scrn.dart';
import 'package:sqf_lite/view/note_details_scrn/note_details_scrn.dart';

class NoteScrn extends StatelessWidget {
  const NoteScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          elevation: 10,
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => AddNoteScrn()));
          },
          foregroundColor: Colors.white,
          child: Icon(
            Icons.add,
            size: 45,
          ),
        ),
        endDrawer: Drawer(),
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          leading: Center(
            child: CircleAvatar(),
          ),
          title: Text(
            "HAWK",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          backgroundColor: Colors.transparent,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "My Notes",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            // Center(
            //   child: TabBar(
            //     tabAlignment: TabAlignment.center,
            //     unselectedLabelColor: Colors.grey,
            //     labelColor: Colors.black,
            //     isScrollable: true,
            //     indicator: BoxDecoration(
            //       borderRadius: BorderRadius.circular(10),
            //       color: Colors.white,
            //     ),
            //     indicatorSize: TabBarIndicatorSize.tab,
            //     dividerHeight: 0,
            //     tabs: [
            //       Tab(text: "All", height: 30),
            //       Tab(text: "cat 1", height: 30),
            //       Tab(text: "cat 2", height: 30),
            //       Tab(text: "cat 3", height: 30),
            //     ],
            //   ),
            // ),
            Expanded(
              child: MasonryGridView.builder(
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2),
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NoteDetailsScrn(),
                        ));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 54, 10, 62),
                    ),
                    // height: index * 100,
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "CENA",
                          maxLines: 3,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          "John Felix Anthony Cena is a professional wrestler and is a record 16-time world champion as recognized by WWE.He is the the greatest professional wrestlers of all time",
                          textAlign: TextAlign.justify,
                          maxLines: index + 1,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12),
                        ),
                        Row(
                          spacing: 20,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Icons.date_range,
                              color: Colors.white,
                            ),
                            Text(
                              "12/12/2012",
                              style: TextStyle(color: Colors.white),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
