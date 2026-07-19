import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/models/pop_model.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';

class PopDetailView extends StatefulWidget {
  final int popId;
  final Function(String) onNavigate;

  const PopDetailView({Key? key, required this.popId, required this.onNavigate}) : super(key: key);

  @override
  State<PopDetailView> createState() => _PopDetailViewState();
}

class _PopDetailViewState extends State<PopDetailView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Map<String, dynamic>? _notebookLMData;
  bool _isGeneratingNotebookLM = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _generateNotebookLMBase(PopProvider provider, PopModel pop) async {
    setState(() => _isGeneratingNotebookLM = true);
    final data = await provider.exportToNotebookLM(pop);
    setState(() {
      _notebookLMData = data;
      _isGeneratingNotebookLM = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PopProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Buscar POP correspondente
    final pop = provider.pops.firstWhere(
      (p) => p.id == widget.popId,
      orElse: () => PopModel(
        title: "Não encontrado",
        area: "",
        objective: "",
        responsible: "",
        materials: [],
        steps: [],
        risks: [],
      ),
    );

    if (pop.title == "Não encontrado") {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Procedimento não encontrado"),
            const SizedBox(height: 16),
            CustomButton(onPressed: () => widget.onNavigate("dashboard"), child: const Text("Voltar")),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white60),
                onPressed: () => widget.onNavigate("dashboard"),
              ),
              Row(
                children: [
                  CustomButton(
                    variant: ButtonVariant.ghost,
                    onPressed: () async {
                      // Confirm delete dialog
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text("Confirmar Exclusão"),
                          content: const Text("Tem certeza que deseja deletar este procedimento permanente?"),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("Cancelar")),
                            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text("Deletar", style: TextStyle(color: Colors.red))),
                          ],
                        )
                      );
                      if (confirm == true && pop.id != null) {
                        await provider.deletePop(pop.id!);
                        widget.onNavigate("dashboard");
                      }
                    },
                    child: const Row(
                      children: [
                        Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                        SizedBox(width: 8),
                        Text("Deletar POP", style: TextStyle(color: Colors.redAccent)),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
          
          const SizedBox(height: 24),

          // Main Header Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            pop.area.toUpperCase(), 
                            style: const TextStyle(fontSize: 10, color: Colors.white54, fontWeight: FontWeight.bold)
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          "v${pop.version}",
                          style: const TextStyle(fontSize: 12, color: Colors.white30, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      pop.title,
                      style: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Última atualização em ${pop.lastUpdated}",
                      style: const TextStyle(color: Colors.white24, fontSize: 13),
                    )
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: pop.status == 'published' 
                      ? const Color(0xFF10B981).withOpacity(0.1) 
                      : const Color(0xFFFBBF24).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: pop.status == 'published' 
                        ? const Color(0xFF10B981).withOpacity(0.2) 
                        : const Color(0xFFFBBF24).withOpacity(0.2)
                  ),
                ),
                child: Text(
                  pop.status.toUpperCase(),
                  style: TextStyle(
                    color: pop.status == 'published' ? const Color(0xFF10B981) : const Color(0xFFFBBF24),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: 1.0
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 40),

          // Tab Bar
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.white.withOpacity(0.05),
            indicatorColor: const Color(0xFF2563EB),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white38,
            tabs: const [
              Tab(text: "Procedimento"),
              Tab(text: "NotebookLM Integração"),
            ],
          ),

          const SizedBox(height: 32),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // 1. Procedimento View
                _buildProcedimentoTab(pop, isDark),
                
                // 2. NotebookLM View
                _buildNotebookLMTab(provider, pop, isDark),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProcedimentoTab(PopModel pop, bool isDark) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Objective
          Text("OBJETIVO DO PROCESSO", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 12),
          Text(pop.objective, style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.5)),
          
          const SizedBox(height: 40),

          // Materials & EPIs
          Text("MATERIAIS & EPIS", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: pop.materials.map((m) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white12),
              ),
              child: Text(m, style: const TextStyle(color: Colors.white70, fontSize: 13)),
            )).toList(),
          ),

          const SizedBox(height: 40),

          // Steps
          Text("ETAPAS DE EXECUÇÃO", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: pop.steps.length,
            itemBuilder: (context, index) {
              final step = pop.steps[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2563EB),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "${index + 1}", 
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(step.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
                          const SizedBox(height: 6),
                          Text(step.description, style: const TextStyle(color: Colors.white54, fontSize: 13, height: 1.5)),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 40),

          // Risks
          Text("RISCOS OPERACIONAIS & ADVERTÊNCIAS", style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)),
          const SizedBox(height: 16),
          ...pop.risks.map((risk) => Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.04),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.redAccent.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(risk, style: const TextStyle(color: Colors.redAccent, fontSize: 13, fontWeight: FontWeight.w500)),
                  )
                ],
              ),
            ),
          )).toList(),

          const SizedBox(height: 60),

          // Footer Signatures
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.02),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSignatureLabel("Elaborador", pop.preparedBy),
                _buildSignatureLabel("Revisor", pop.reviewer),
                _buildSignatureLabel("Aprovador", pop.approver),
              ],
            ),
          ),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSignatureLabel(String role, String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(role.toUpperCase(), style: const TextStyle(fontSize: 9, color: Colors.white30, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        const SizedBox(height: 6),
        Text(name.isEmpty ? "Não cadastrado" : name, style: const TextStyle(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildNotebookLMTab(PopProvider provider, PopModel pop, bool isDark) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Geração de Base para NotebookLM",
            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            "Converta as etapas do manual técnico em um roteiro estruturado otimizado para o gerador de podcasts por voz e consultas inteligentes de IA.",
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 32),
          
          if (_notebookLMData == null) ...[
            GlassCard(
              padding: const EdgeInsets.all(40),
              children: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.spatial_audio_off, size: 48, color: Colors.white24),
                    const SizedBox(height: 20),
                    const Text("Pronto para Geração", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 8),
                    const Text("Gere o roteiro e os prompts prontos para copiar na ferramenta do Google.", style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.center),
                    const SizedBox(height: 28),
                    CustomButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: const Color(0xFF1E293B),
                            title: Text(
                              "NotebookLM", 
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.white)
                            ),
                            content: const Text(
                              "É necessário a configuração individual do Notebook LM.",
                              style: TextStyle(color: Colors.white70)
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text("Entendido", style: TextStyle(color: Color(0xFF60A5FA))),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.spatial_audio, size: 16),
                          SizedBox(width: 8),
                          Text("NotebookLM Google"),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ] else ...[
            // Roteiro gerado
            Text(
              "ROTEIRO ESTRUTURADO DE VOZ (.TXT)", 
              style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.02),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white10),
              ),
              child: SelectableText(
                _notebookLMData!["raw_text"],
                style: const TextStyle(fontSize: 13, height: 1.5, color: Colors.white70, fontFamily: 'monospace'),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Prompts Recomendados
            Text(
              "PROMPTS DE VOZ RECOMENDADOS PARA NOTEBOOKLM", 
              style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF60A5FA), letterSpacing: 1.0)
            ),
            const SizedBox(height: 16),
            ...(_notebookLMData!["recommended_audio_prompts"] as List).map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB).withOpacity(0.04),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF2563EB).withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline, color: Color(0xFF60A5FA), size: 16),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(p, style: const TextStyle(fontSize: 13, color: Colors.white70)),
                    )
                  ],
                ),
              ),
            )).toList(),
            
            const SizedBox(height: 40),
            CustomButton(
              variant: ButtonVariant.secondary,
              onPressed: () {
                setState(() {
                  _notebookLMData = null;
                });
              },
              child: const Text("Recomeçar"),
            ),
            const SizedBox(height: 80),
          ]
        ],
      ),
    );
  }
}
