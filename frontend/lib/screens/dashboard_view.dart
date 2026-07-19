import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:frontend/models/pop_model.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardView extends StatelessWidget {
  final Function(String) onNavigate;

  const DashboardView({Key? key, required this.onNavigate}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final popProvider = Provider.of<PopProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                    "Olá, Operador",
                    style: GoogleFonts.outfit(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Sua base de conhecimento está 15% mais organizada hoje.",
                    style: TextStyle(
                      color: isDark ? Colors.white38 : Colors.black45,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  // Search Bar
                  Container(
                    width: 260,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Buscar procedimentos...",
                        hintStyle: TextStyle(color: Colors.white30, fontSize: 13),
                        prefixIcon: Icon(Icons.search, color: Colors.white30, size: 18),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Bell Notifications
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                    ),
                    child: const Icon(Icons.notifications_outlined, color: Colors.white54, size: 20),
                  ),
                  const SizedBox(width: 16),
                  // User Avatar
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        popProvider.currentTenant.substring(0, 1).toUpperCase(),
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
          
          const SizedBox(height: 40),
          
          // Stats Row
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  Icons.description, 
                  "Total de POPs", 
                  "${popProvider.pops.length}", 
                  const Color(0xFF2563EB)
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: _buildStatCard(
                  context, 
                  Icons.check_circle_outline, 
                  "Publicados", 
                  "${popProvider.pops.where((p) => p.status == 'published').length}", 
                  const Color(0xFF10B981)
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: _buildStatCard(
                  context, 
                  Icons.auto_awesome, 
                  "Sugestões de IA", 
                  "${popProvider.pops.length * 2}", 
                  const Color(0xFFA855F7)
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Main Split Content
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Recent POPs List
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Procedimentos Recentes", 
                            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)
                          ),
                          TextButton(
                            onPressed: () => onNavigate("library"),
                            child: const Text("Ver todos", style: TextStyle(color: Color(0xFF60A5FA))),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      
                      Expanded(
                        child: popProvider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : popProvider.pops.isEmpty
                            ? _buildEmptyState(context)
                            : ListView.builder(
                                itemCount: popProvider.pops.length > 5 ? 5 : popProvider.pops.length,
                                itemBuilder: (context, index) {
                                  final pop = popProvider.pops[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 16.0),
                                    child: GlassCard(
                                      onClick: () => onNavigate("detail-${pop.id}"),
                                      padding: const EdgeInsets.all(20),
                                      children: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                width: 44,
                                                height: 44,
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withOpacity(0.04),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: const Icon(Icons.file_copy, color: Colors.white30, size: 20),
                                              ),
                                              const SizedBox(width: 16),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(pop.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    "${pop.area} • Atualizado em ${pop.lastUpdated}", 
                                                    style: const TextStyle(color: Colors.white38, fontSize: 12)
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 1.0
                                                  )
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              const Icon(Icons.chevron_right, color: Colors.white24),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      )
                    ],
                  ),
                ),
                
                const SizedBox(width: 40),

                // AI Suggestions Side Bar
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sugestões de IA Rápidas",
                        style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
                      ),
                      const SizedBox(height: 28),
                      
                      _buildAISuggestionSideItem(
                        "Adicione uma etapa de conferência visual antes de fechar o compartimento.",
                        const Color(0xFF2563EB)
                      ),
                      const SizedBox(height: 16),
                      _buildAISuggestionSideItem(
                        "O responsável 'Gerente' parece sobrecarregado, considere delegar a conferência final.",
                        const Color(0xFFA855F7)
                      ),
                      const SizedBox(height: 16),
                      _buildAISuggestionSideItem(
                        "Este POP pode ser resumido em 3 áudios de 30s para o NotebookLM.",
                        const Color(0xFF10B981)
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, IconData icon, String label, String value, Color color) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      children: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white30, fontSize: 13)),
              const SizedBox(height: 4),
              Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAISuggestionSideItem(String text, Color accentColor) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      children: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome, color: accentColor, size: 18),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text, 
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4)
            ),
          )
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(40),
      children: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.library_books_outlined, size: 48, color: Colors.white24),
            const SizedBox(height: 16),
            const Text("Nenhum procedimento cadastrado", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            const Text("Comece importando um documento antigo ou criando um POP do zero.", style: TextStyle(color: Colors.white30, fontSize: 13)),
            const SizedBox(height: 24),
            CustomButton(
              onPressed: () => onNavigate("create"),
              child: const Text("Criar Primeiro POP"),
            )
          ],
        ),
      ),
    );
  }
}
