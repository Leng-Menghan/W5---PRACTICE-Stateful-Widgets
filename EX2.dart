import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor:Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title:const Text("Favorites cards"),
        ),
        body: Column(
          children: [
            MyFavorite(),
            MyFavorite(),
            MyFavorite(),
          ],
        ),
      ),
    ),
  );
}

class MyFavorite extends StatefulWidget {
  const MyFavorite({super.key});

  @override
  State<MyFavorite> createState() => _MyFavoriteState();
}

class _MyFavoriteState extends State<MyFavorite> {
  bool isFavorite = false;

  void onPress(){
    setState(() {
      isFavorite = !isFavorite;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding:const EdgeInsets.all(15),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "title",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text("description"),
              ],
            ),
          ),
          IconButton(
            onPressed: onPress,
            icon: isFavorite
                ?const Icon(Icons.favorite, color: Colors.red)
                :const Icon(Icons.favorite_border, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

