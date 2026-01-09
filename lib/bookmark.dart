import 'package:flutter/material.dart';

class BookmarkPage {
  final String image;
  final String title;
  final String subtitle;

  BookmarkPage({required this.image, required this.title, required this.subtitle});
}

class bookmark extends StatefulWidget {
  const bookmark({super.key});

  @override
  State<bookmark> createState() => _bookmarkState();
}

class _bookmarkState extends State<bookmark> {
  List<BookmarkPage> more = [
    BookmarkPage(
      image: 'Assets/images/book1.png',
      title: "Covid: Dr Scott Atlas - Trump's controversial coronavirus adviser - resigns",
      subtitle: '4 minutes ago  |   US & Canada',
    ),
    BookmarkPage(
      image: 'Assets/images/book2.png',
      title: 'UNS 1st December 1945 - Singer Bette Midler',
      subtitle: '4 minutes ago  |   US & Canada',
    ),
  ];

  List<int> selectedIndexes = [];

  void toggleSelection(int index) {
    setState(() {
      if (selectedIndexes.contains(index)) {
        selectedIndexes.remove(index);
      } else {
        selectedIndexes.add(index);
      }
    });
  }

  void deleteSelectedItems() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Are you sure you want to delete from your Bookmark?'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                // Sort selectedIndexes in descending order to avoid index-shifting issues
                selectedIndexes.sort((a, b) => b.compareTo(a));
                for (int index in selectedIndexes) {
                  more.removeAt(index);
                }
                selectedIndexes.clear();
              });
              Navigator.pop(context); // Close the dialog
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancel deletion
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "My Bookmarks",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        actions: [
          if (selectedIndexes.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: deleteSelectedItems,
            ),
        ],
      ),
      body: more.isNotEmpty
          ? Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset('Assets/images/terms.png', height: 24, width: 24),
                const SizedBox(width: 15),
                const Text(
                  "News",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                itemCount: more.length,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onLongPress: () => toggleSelection(i),
                    child: Container(
                      color: selectedIndexes.contains(i) ? Colors.grey.shade300 : null,
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        children: [
                          Image.asset(more[i].image, width: 140, height: 80),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  more[i].title,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  more[i].subtitle,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      )
          :  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('Assets/images/nobookmark.png', height: 390,width: 390,),
            const SizedBox(height: 20),
            const Text(
              "Your bookshelf has no news",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: Colors.black,
              ),
            ),
          ],
        ),

    );
  }
}


