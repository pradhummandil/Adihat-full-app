import 'package:flutter/material.dart';

class PatientSearchBar extends StatefulWidget {
  final Function(String query) onSearchSubmit;

  const PatientSearchBar({Key? key, required this.onSearchSubmit})
      : super(key: key);

  @override
  State<PatientSearchBar> createState() => _PatientSearchBarState();
}

class _PatientSearchBarState extends State<PatientSearchBar> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _recentSearches = ['PADHE35100', 'PADH9823A', 'Prashant', 'Diabetes'];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xff005AC4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff005AC4).withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            decoration: InputDecoration(
              icon: const Icon(Icons.search, color: Color(0xff005AC4)),
              hintText: 'Search by Patient ID (PADH...), Name, Phone, Disease...',
              hintStyle: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.normal,
              ),
              border: InputBorder.none,
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward, color: Color(0xff005AC4)),
                onPressed: () {
                  if (_searchController.text.trim().isNotEmpty) {
                    widget.onSearchSubmit(_searchController.text.trim());
                  }
                },
              ),
            ),
            onSubmitted: (val) {
              if (val.trim().isNotEmpty) {
                widget.onSearchSubmit(val.trim());
              }
            },
          ),
        ),
        const SizedBox(height: 8),
        // Recent Searches chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Text(
                'Recent: ',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
              ),
              ..._recentSearches.map((term) {
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ActionChip(
                    backgroundColor: const Color(0xffEBF5FF),
                    side: const BorderSide(color: Color(0xffB2E4FF)),
                    label: Text(
                      term,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff005AC4),
                      ),
                    ),
                    onPressed: () {
                      _searchController.text = term;
                      widget.onSearchSubmit(term);
                    },
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}
