import 'package:flutter/material.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';

class PresentationView extends StatefulWidget {
  const PresentationView({Key? key}) : super(key: key);

  @override
  State<PresentationView> createState() => _PresentationViewState();
}

class _PresentationViewState extends State<PresentationView> {
  int _currentSlide = 0;

  final List<Map<String, dynamic>> _slides = [
    {
      "tag": "DESAFIO",
      "title": "Manuais Técnicos Estáticos Estão Mortos",
      "desc": "A maioria dos procedimentos operacionais de uma empresa termina arquivada em PDFs antigos e esquecidos, resultando em descumprimento de prazos, acidentes de trabalho e perda do know-how operacional.",
      "points": [
        "Desatualização constante por excesso de burocracia.",
        "Dificuldade de consulta em campo pelos colaboradores.",
        "Onboarding de novos funcionários longo e ineficiente."
      ],
      "icon": Icons.dangerous_outlined,
      "color": Colors.redAccent
    },
    {
      "tag": "SOLUÇÃO",
      "title": "Transforme Documentos em Conhecimento Vivo",
      "desc": "O POP AI integra IA Generativa Avançada para fazer o scan OCR e auditar procedimentos. Em segundos, rascunhos desconexos se tornam roteiros altamente estruturados prontos para execução.",
      "points": [
        "Extração inteligente multimodal de textos e imagens.",
        "Auditoria ativa de riscos e indicação automática de EPIs.",
        "Sugestões de IA para clareza e escrita concisa."
      ],
      "icon": Icons.auto_awesome_outlined,
      "color": const Color(0xFFA855F7)
    },
    {
      "tag": "NOTEBOOKLM",
      "title": "Integração Direta com Podcasts de Voz",
      "desc": "Chega de ler longos calhamaços de papel. Converta seus manuais técnicos em formatos prontos para NotebookLM. Treine seus operadores por áudios de discussões sintéticas e podcasts dinâmicos de 2 minutos.",
      "points": [
        "Sintetização otimizada de roteiros de áudio.",
        "Prompts inteligentes customizados para a IA do Google.",
        "Consulta rápida por voz no celular dos colaboradores."
      ],
      "icon": Icons.spatial_audio_outlined,
      "color": const Color(0xFF10B981)
    },
    {
      "tag": "RETORNO",
      "title": "Ganhos Operacionais e Economia",
      "desc": "Empresas reais que adotam padronização assistida por IA colhem resultados imediatos na produtividade e redução de sinistros.",
      "points": [
        "Redução de 90% no tempo gasto desenhando novos processos.",
        "Aumento da taxa de conformidade interna.",
        "Redução significativa em desvios e erros de operação."
      ],
      "icon": Icons.trending_up,
      "color": const Color(0xFF2563EB)
    }
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final slide = _slides[_currentSlide];
    final color = slide["color"] as Color;

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            "Pitch para o Gestor",
            style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text("Use estes slides para apresentar as vantagens de adotar o POP AI na sua diretoria.", style: TextStyle(color: Colors.white38)),
          
          const SizedBox(height: 40),

          // Slide Area
          Expanded(
            child: GlassCard(
              blur: 20,
              borderColor: color.withOpacity(0.2),
              children: Row(
                children: [
                  // Slide Content
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                slide["tag"], 
                                style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold, letterSpacing: 1.0)
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              slide["title"],
                              style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              slide["desc"],
                              style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.6),
                            ),
                          ],
                        ),
                        
                        // Points List
                        Column(
                          children: (slide["points"] as List<String>).map((p) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline, color: color, size: 18),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(p, style: const TextStyle(fontSize: 13, color: Colors.white60)),
                                )
                              ],
                            ),
                          )).toList(),
                        ),

                        // Navigation Slide Bottom
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "SLIDE ${_currentSlide + 1} DE ${_slides.length}",
                              style: const TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                            ),
                            Row(
                              children: [
                                CustomButton(
                                  variant: ButtonVariant.secondary,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  disabled: _currentSlide == 0,
                                  onPressed: () {
                                    setState(() {
                                      _currentSlide--;
                                    });
                                  },
                                  child: const Text("Voltar"),
                                ),
                                const SizedBox(width: 12),
                                CustomButton(
                                  variant: ButtonVariant.primary,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  onPressed: () {
                                    setState(() {
                                      if (_currentSlide < _slides.length - 1) {
                                        _currentSlide++;
                                      } else {
                                        _currentSlide = 0; // Loop
                                      }
                                    });
                                  },
                                  child: Text(_currentSlide == _slides.length - 1 ? "Reiniciar" : "Avançar"),
                                ),
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  
                  const SizedBox(width: 48),

                  // Slide Visual Accent
                  if (MediaQuery.of(context).size.width > 900)
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.02),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: color.withOpacity(0.1)),
                        ),
                        child: Center(
                          child: Icon(
                            slide["icon"],
                            size: 80,
                            color: color.withOpacity(0.4),
                          ),
                        ),
                      ),
                    )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
