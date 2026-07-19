import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/screens/dashboard_view.dart';
import 'package:frontend/screens/create_pop_view.dart';
import 'package:frontend/screens/library_view.dart';
import 'package:frontend/screens/pop_detail_view.dart';
import 'package:frontend/screens/pitch_view.dart';
import 'package:frontend/screens/settings_view.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onLogout;

  const HomeScreen({Key? key, required this.onLogout}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activePage = "dashboard";

  @override
  Widget build(BuildContext context) {
    final popProvider = Provider.of<PopProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Row(
        children: [
          // 1. Sidebar (Barra Lateral)
          _buildSidebar(context, isDark, popProvider),
          
          // 2. Active Screen Content
          Expanded(
            child: Container(
              color: isDark ? const Color(0xFF050505) : const Color(0xFFF9FAFB),
              child: _buildActivePageContent(),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, bool isDark, PopProvider provider) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0D0D0D) : const Color(0xFFFFFFFF),
        border: Border(
          right: BorderSide(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
            width: 1.2
          ),
        ),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => setState(() => _activePage = "dashboard"),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: const Icon(Icons.flash_on, color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "POP AI",
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 48),

          // Nav Items
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSidebarButton(Icons.dashboard_outlined, "Dashboard", "dashboard", isDark),
                const SizedBox(height: 8),
                _buildSidebarButton(Icons.cloud_upload_outlined, "Ler Documento", "create", isDark),
                const SizedBox(height: 8),
                _buildSidebarButton(Icons.add_circle_outline, "Novo POP", "create-blank", isDark),
                const SizedBox(height: 8),
                _buildSidebarButton(Icons.book_outlined, "Biblioteca", "library", isDark),
                const SizedBox(height: 8),
                _buildSidebarButton(Icons.article_outlined, "Pitch para o Gestor", "presentation", isDark),
              ],
            ),
          ),

          // Sidebar Footer
          Column(
            children: [
              _buildSidebarButton(Icons.settings_outlined, "Configurações", "settings", isDark),
              const SizedBox(height: 16),
              
              // Limits Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.05)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "PLANO GRÁTIS",
                      style: GoogleFonts.outfit(
                        fontSize: 9, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.blueAccent,
                        letterSpacing: 1.0
                      )
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: provider.pops.length / 10,
                        minHeight: 4,
                        backgroundColor: Colors.white10,
                        valueColor: const AlwaysStoppedAnimation(Colors.blueAccent),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "${provider.pops.length} de 10 POPs usados", 
                      style: const TextStyle(fontSize: 10, color: Colors.white30)
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Logout Button
              _buildSidebarButton(Icons.logout, "Sair para a Landing", "logout", isDark, onClick: widget.onLogout),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSidebarButton(
    IconData icon, 
    String label, 
    String pageId, 
    bool isDark,
    {VoidCallback? onClick}
  ) {
    final isSelected = _activePage == pageId || 
        (pageId == "create" && _activePage == "create-blank"); // Mapear criação ativa
        
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isSelected 
            ? const Color(0xFF2563EB).withOpacity(0.1) 
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onClick ?? () {
            if (pageId == "create-blank") {
              final provider = Provider.of<PopProvider>(context, listen: false);
              provider.clearDraft();
            }
            setState(() => _activePage = pageId);
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  icon, 
                  color: isSelected 
                      ? const Color(0xFF3B82F6) 
                      : (isDark ? Colors.white38 : Colors.black45), 
                  size: 20
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected 
                        ? const Color(0xFF60A5FA) 
                        : (isDark ? Colors.white70 : Colors.black87),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActivePageContent() {
    if (_activePage.startsWith("detail-")) {
      final idStr = _activePage.split("-")[1];
      final popId = int.tryParse(idStr) ?? 0;
      return PopDetailView(
        popId: popId,
        onNavigate: (page) => setState(() => _activePage = page),
      );
    }

    switch (_activePage) {
      case "dashboard":
        return DashboardView(
          onNavigate: (page) => setState(() => _activePage = page),
        );
      case "create":
      case "create-blank":
        return CreatePopView(
          onNavigate: (page) => setState(() => _activePage = page),
        );
      case "library":
        return LibraryView(
          onNavigate: (page) => setState(() => _activePage = page),
        );
      case "presentation":
        return const PresentationView();
      case "settings":
        return const SettingsView();
      default:
        return Center(
          child: Text("Página '$_activePage' em desenvolvimento."),
        );
    }
  }
}
