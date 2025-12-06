import 'package:flutter/material.dart';

class GenreDropdown extends StatelessWidget {
  TextEditingController genreController = TextEditingController();
  final List genreList=[
        "Action and Adventure",
        "Classic",
        "Contemporary",
        "Dystopian",
        "Fantasy",
        "Graphic Novel",
        "Historical Fiction",
        "Horror",
        "Mystery/Thriller",
        "Romance",
        "Science Fiction",
        "Young Adult (YA)",
        "Biography",
        "Cookbooks",
        "History",
        "How-to/DIY",
        "Humor",
        "Memoir",
        "Self-Help",
        "True Crime",
        "Travel",
        "Educational"
  ];
  GenreDropdown({super.key, required this.genreController});

  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
      controller: genreController,
      label:Text("Select Genre..."),
        dropdownMenuEntries: genreList.map((genre)=> DropdownMenuEntry(value: genre, label: genre)).toList(),
    );
  }
}
