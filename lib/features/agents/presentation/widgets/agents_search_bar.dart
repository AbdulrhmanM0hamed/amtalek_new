import 'dart:async';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../generated/app_localizations.dart';

class AgentsSearchBar extends StatefulWidget {
  final Function(String) onSearch;
  final VoidCallback? onFilterTap;

  const AgentsSearchBar({
    super.key,
    required this.onSearch,
    this.onFilterTap,
  });

  @override
  State<AgentsSearchBar> createState() => _AgentsSearchBarState();
}

class _AgentsSearchBarState extends State<AgentsSearchBar> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;

  @override
  void dispose() {
    _searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {}); // لتحديث UI (إظهار/إخفاء زر المسح)
    
    // إلغاء المؤقت السابق
    _debounceTimer?.cancel();

    // إنشاء مؤقت جديد
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      widget.onSearch(value.trim());
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
    });
    widget.onSearch('');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 14,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.search_agent_developer,
          hintStyle: TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 14,
            color: Colors.grey[500],
          ),
          prefixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: FaIcon(
              FontAwesomeIcons.magnifyingGlass,
              size: 18,
              color: Colors.grey[400],
            ),
          ),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_searchController.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear, size: 20),
                  onPressed: _clearSearch,
                  color: Colors.grey[600],
                ),
            //   if (widget.onFilterTap != null)
            //     Container(
            //       padding: const EdgeInsets.all(8),
            //       margin: const EdgeInsets.only(right: 8),
            //       child: InkWell(
            //         onTap: widget.onFilterTap,
            //         borderRadius: BorderRadius.circular(8),
            //         child: Container(
            //           padding: const EdgeInsets.all(8),
            //           decoration: BoxDecoration(
            //             color: const Color(0xFF1E88E5).withValues(alpha: 0.1),
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //           child: const FaIcon(
            //             FontAwesomeIcons.sliders,
            //             size: 16,
            //             color: Color(0xFF1E88E5),
            //           ),
            //         ),
            //       ),
            //     ),
             ],
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        onChanged: _onSearchChanged,
      ),
    );
  }
}
