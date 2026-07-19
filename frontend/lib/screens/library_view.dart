import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:google_fonts/google_fonts.dart';

class LibraryView extends StatefulWidget {
  final Function(String) onNavigate;

  const LibraryView({Key? key, required this.onNavigate}) : super(key: key);

  @override
  State<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {
  String _searchQuery = "";
  String _selectedStatus = "todos"; // todos, draft, published, review

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PopProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Filtrar localmente por busca e status
    final filteredPops = provider.pops.where((pop) {
      final matchesSearch = pop.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          pop.area.toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesStatus = _selectedStatus == "todos" || pop.status == _selectedStatus;
      
      return matchesSearch && matchesStatus;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Biblioteca de POPs",
                    style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  const Text("Gerencie, edite e sincronize todos os procedimentos da sua empresa.", style: TextStyle(color: Colors.white38)),
                ],
              ),
              // Search Input
              Container(
                width: 300,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: "Buscar por título ou área...",
                    hintStyle: TextStyle(color: Colors.white24, fontSize: 13),
                    prefixIcon: Icon(Icons.search, color: Colors.white24, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              )
            ],
          ),
          
          const SizedBox(height: 40),

          // Filters Row
          Row(
            children: [
              _buildFilterChip("Todos", "todos"),
              const SizedBox(width: 12),
              _buildFilterChip("Publicados", "published"),
              const SizedBox(width: 12),
              _buildFilterChip("Em Revisão", "review"),
              const SizedBox(width: 12),
              _buildFilterChip("Rascunhos", "draft"),
            ],
          ),

          const SizedBox(height: 32),

          // Grid list
          Expanded(
            child: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : filteredPops.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 1.4,
                    ),
                    itemCount: filteredPops.length,
                    itemBuilder: (context, index) {
                      final pop = filteredPops[index];
                      return GlassCard(
                        onClick: () => widget.onNavigate("detail-${pop.id}"),
                        children: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.04),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        pop.area.toUpperCase(), 
                                        style: const TextStyle(fontSize: 9, color: Colors.white54, fontWeight: FontWeight.bold, letterSpacing: 0.5)
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: pop.status == 'published' 
                                            ? const Color(0xFF10B981).withOpacity(0.1) 
                                            : const Color(0xFFFBBF24).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        pop.status.toUpperCase(), 
                                        style: TextStyle(
                                          color: pop.status == 'published' ? const Color(0xFF10B981) : const Color(0xFFFBBF24),
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold
                                        )
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  pop.title, 
                                  style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.person_outline, size: 14, color: Colors.white30),
                                    const SizedBox(width: 6),
                                    Text(
                                      pop.responsible, 
                                      style: const TextStyle(fontSize: 11, color: Colors.white30),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                Text(
                                  "v${pop.version}",
                                  style: const TextStyle(fontSize: 11, color: Colors.white24, fontWeight: FontWeight.bold),
                                )
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedStatus == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2563EB) : Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? Colors.transparent : Colors.white10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white60,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.folder_open, size: 48, color: Colors.white24),
          const SizedBox(height: 16),
          const Text("Nenhum procedimento encontrado", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          const Text("Revise seus filtros ou faça uma nova busca.", style: TextStyle(color: Colors.white30, fontSize: 13)),
        ],
      ),
    );
  }
}
