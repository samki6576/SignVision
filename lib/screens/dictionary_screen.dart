import 'package:flutter/material.dart';
import 'package:untitled3/config/app_theme.dart';
import 'package:untitled3/data/default_sign_data.dart';
import 'package:untitled3/models/sign_models.dart';
import 'package:untitled3/widgets/ambient_background.dart';
import 'package:untitled3/widgets/asl_hand_widget.dart';
import 'package:untitled3/widgets/glass_card.dart';

class DictionaryScreen extends StatefulWidget {
  const DictionaryScreen({super.key});

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final Map<String, SignModel> _allSigns = DefaultSignData.getSigns();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  SignModel? _selectedSign;

  @override
  void initState() {
    super.initState();
    _selectedSign = _allSigns['A'];
  }

  @override
  Widget build(BuildContext context) {
    final filteredSigns = _allSigns.values.where((s) {
      final q = _searchQuery.toLowerCase();
      return s.title.toLowerCase().contains(q) || s.letter.toLowerCase().contains(q);
    }).toList();

    return AmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('ASL Dictionary Catalog')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Search Input Bar
              GlassCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: const InputDecoration(
                    hintText: 'Search letter or sign name...',
                    prefixIcon: Icon(Icons.search, color: SignVisionTheme.emerald),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Active Selected Preview Stage
              if (_selectedSign != null)
                GlassCard(
                  child: Column(
                    children: [
                      Text(
                        _selectedSign!.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: SignVisionTheme.emerald,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 180,
                        child: AslHandWidget(pose: _selectedSign!.pose),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _selectedSign!.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13, color: SignVisionTheme.textSecondary),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 16),

              // Catalog List
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 80,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: filteredSigns.length,
                  itemBuilder: (context, idx) {
                    final sign = filteredSigns[idx];
                    final isSelected = _selectedSign?.letter == sign.letter;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedSign = sign),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? SignVisionTheme.emerald.withOpacity(0.3)
                              : SignVisionTheme.glassSurface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected ? SignVisionTheme.emerald : SignVisionTheme.glassBorder,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Text(
                          sign.letter,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : SignVisionTheme.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
