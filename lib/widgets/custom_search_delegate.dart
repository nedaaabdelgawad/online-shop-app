import 'package:flutter/material.dart';
import 'package:my_fashion_app/constants/colors.dart';
import 'package:my_fashion_app/data/mock_data.dart';


class CustomSearchDelegate extends SearchDelegate {
  
  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: kTextColor),
        titleTextStyle: TextStyle(color: kTextColor, fontSize: 18),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: kTextColor.withOpacity(0.6)),
        border: InputBorder.none,
      ),
    );
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null); 
      },
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; 
          showSuggestions(context); 
        },
      ),
    ];
  }

  @override
  Widget buildResults(BuildContext context) {
    final List<Product> matchQuery = allProducts.where(
      (product) => product.title.toLowerCase().contains(query.toLowerCase()),
    ).toList();

    return Container(
      color: kBackgroundColor,
      child: ListView.builder(
        itemCount: matchQuery.length,
        itemBuilder: (context, index) {
          final product = matchQuery[index];
          return ListTile(
            leading: Image.asset(product.imagePath, width: 50, height: 50, fit: BoxFit.cover), 
            title: Text(product.title, style: TextStyle(color: kTextColor)),
            subtitle: Text(product.price, style: TextStyle(color: kPrimaryColor)),
            onTap: () {
              close(context, null);
              Navigator.pushNamed(context, '/detail', arguments: product); 
            },
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final List<Product> suggestionList = allProducts.where(
      (product) => product.title.toLowerCase().contains(query.toLowerCase()),
    ).toList();

    return Container(
      color: kBackgroundColor,
      child: ListView.builder(
        itemCount: suggestionList.length,
        itemBuilder: (context, index) {
          final product = suggestionList[index];
          return ListTile(
            leading: const Icon(Icons.search, color: kTextColor),
            title: Text(
              product.title,
              style: TextStyle(color: kTextColor),
            ),
            onTap: () {
              query = product.title; 
              showResults(context); 
            },
          );
        },
      ),
    );
  }
}