import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final _tenantController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<PopProvider>(context, listen: false);
    _tenantController.text = provider.currentTenant;
  }

  @override
  void dispose() {
    _tenantController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PopProvider>(context);
    final isDark = provider.isDarkTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            "Configurações",
            style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text("Gerencie as variáveis globais, configurações visuais e testes de inquilinos.", style: TextStyle(color: Colors.white38)),
          
          const SizedBox(height: 40),

          // 1. Configurações de Aparência (Regra 3)
          Text("APARÊNCIA", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 16),
          GlassCard(
            children: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Tema Escuro (Dark Mode)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    SizedBox(height: 4),
                    Text("Inicia por padrão no tema escuro. Alterne para claro se preferir.", style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
                Switch(
                  value: provider.isDarkTheme,
                  onChanged: (val) => provider.toggleTheme(),
                  activeColor: const Color(0xFF2563EB),
                )
              ],
            ),
          ),

          const SizedBox(height: 40),

          // 2. Configurações de Multi-Tenant (Regra 9)
          Text("MULTI-TENANT (INQUILINOS)", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 16),
          GlassCard(
            children: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Identificador de Tenant", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                const Text("Toda chamada à API enviará este valor no cabeçalho 'x-tenant-id'. Mude para simular outros inquilinos.", style: TextStyle(color: Colors.white38, fontSize: 12)),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: TextField(
                          controller: _tenantController,
                          style: const TextStyle(fontSize: 14),
                          decoration: const InputDecoration(
                            hintText: "Digite o Tenant ID (ex: default, empresa_a)",
                            hintStyle: TextStyle(color: Colors.white24, fontSize: 13),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    CustomButton(
                      variant: ButtonVariant.primary,
                      onPressed: () {
                        if (_tenantController.text.isNotEmpty) {
                          provider.changeTenant(_tenantController.text);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Tenant alterado para: '${provider.currentTenant}'")),
                          );
                        }
                      },
                      child: const Text("Atualizar"),
                    )
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 40),

          // 3. Status WebMCP e APIs
          Text("DESENVOLVEDOR & WEBMCP", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 16),
          GlassCard(
            children: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.hub_outlined, color: Colors.blueAccent, size: 18),
                    SizedBox(width: 12),
                    Text("Protocolo WebMCP Ativo", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Este sistema declara explicitamente suas capacidades operacionais como ferramentas para agentes de IA autônomos por meio de rotas WebMCP.",
                  style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.02),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Endereço das Ferramentas MCP:", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white24, letterSpacing: 0.5)),
                      SizedBox(height: 8),
                      SelectableText(
                        "GET http://localhost:8000/api/v1/webmcp/tools",
                        style: TextStyle(fontFamily: 'monospace', fontSize: 12, color: Colors.blueAccent),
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
}
