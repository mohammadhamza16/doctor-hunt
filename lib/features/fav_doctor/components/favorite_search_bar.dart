import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class FavoriteSearchBar extends StatefulWidget {
  final ValueChanged<String> onSearch;

  const FavoriteSearchBar({super.key, required this.onSearch});

  @override
  State<FavoriteSearchBar> createState() => _FavoriteSearchBarState();
}

class _FavoriteSearchBarState extends State<FavoriteSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: TextField(
        controller: _controller,
        onChanged: widget.onSearch,
        decoration: InputDecoration(
          hintText: 'Search your favorites...',
          hintStyle: const TextStyle(color: AppColors.secondaryColor),
          prefixIcon: const Icon(Icons.search, color: AppColors.secondaryColor),
          suffixIcon: _controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    _controller.clear();
                    widget.onSearch('');
                  },
                  child: const Icon(
                    Icons.close,
                    color: AppColors.secondaryColor,
                  ),
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
