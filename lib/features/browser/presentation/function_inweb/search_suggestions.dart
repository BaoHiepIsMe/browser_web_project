import 'package:flutter/material.dart';

class SearchSuggestionsWidget extends StatelessWidget {
  final List<String> suggestions;
  final Function(String) onSelected;

  const SearchSuggestionsWidget({
    super.key,
    required this.suggestions,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 60,
      left: 10,
      right: 10,
      child: Material(
        elevation: 0,
        borderRadius: BorderRadius.circular(8),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: suggestions.length,
          itemBuilder: (context, i) {
            final suggestion = suggestions[i];
            return ListTile(
              title: Text(suggestion),
              onTap: () => onSelected(suggestion),
            );
          },
        ),
      ),
    );
  }
}
