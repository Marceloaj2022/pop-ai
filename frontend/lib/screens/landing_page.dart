import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';

class LandingPage extends StatefulWidget {
  final VoidCallback onStart;

  const LandingPage({Key? key, required this.onStart}) : super(key: key);

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final GlobalKey _benefitsKey = GlobalKey();
  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _notebookLMKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF050505),
            image: DecorationImage(
              image: NetworkImage("https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=1964&auto=format&fit=crop"),
              fit: BoxFit.cover,
              opacity: 0.03, // Efeito sutil no fundo
            ),
          ),
          child: Column(
            children: [
              // 1. Navigation Bar
              _buildNavbar(context),
              
              // 2. Hero Section
              _buildHeroSection(context, isMobile),
              
              // 3. Benefits Grid
              _buildBenefitsSection(context, isMobile),
              
              // 4. How it Works (Steps)
              _buildHowItWorksSection(context, isMobile),

              // 5. NotebookLM Section
              _buildNotebookLMSection(context, isMobile),

              // 6. Footer
              _buildFooter(context, isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB).withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: const Icon(Icons.flash_on, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                "POP AI",
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          Row(
            children: [
              if (MediaQuery.of(context).size.width > 700) ...[
                _buildNavLink("Benefícios", _benefitsKey),
                _buildNavLink("Como Funciona", _howItWorksKey),
                _buildNavLink("NotebookLM", _notebookLMKey),
                const SizedBox(width: 24),
              ],
              CustomButton(
                variant: ButtonVariant.primary,
                onPressed: widget.onStart,
                child: const Row(
                  children: [
                    Text("Entrar no App"),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0, curve: Curves.easeOut);
  }

  Widget _buildNavLink(String title, GlobalKey key) {
    return InkWell(
      onTap: () {
        if (key.currentContext != null) {
          Scrollable.ensureVisible(
            key.currentContext!,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
        }
      },
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white60,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            // Tag Sparkles
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF2563EB).withOpacity(0.2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFF3B82F6), size: 14),
                  const SizedBox(width: 8),
                  Text(
                    "INTELIGÊNCIA OPERACIONAL",
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF60A5FA),
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).scale(begin: const Offset(0.9, 0.9)),
            const SizedBox(height: 24),
            
            // Headline
            Text(
              "Seu procedimento antigo\npode virar um conhecimento vivo.",
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: isMobile ? 36 : 64,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.1,
                letterSpacing: -1.5,
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 24),
            
            // Subhead
            Text(
              "O POP AI lê seus documentos estáticos, extrai a inteligência e transforma\nprocessos esquecidos em uma base de conhecimento dinâmica e pronta para o futuro.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                fontSize: isMobile ? 14 : 18,
                height: 1.5,
              ),
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 40),
            
            // Call to action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  variant: ButtonVariant.primary,
                  onPressed: widget.onStart,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                  child: const Row(
                    children: [
                      Text("Testar Gratuitamente", style: TextStyle(fontSize: 16)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                CustomButton(
                  variant: ButtonVariant.secondary,
                  onPressed: () {},
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                  child: const Text("Ver como funciona", style: TextStyle(fontSize: 16)),
                ),
              ],
            ).animate().fadeIn(delay: 800.ms),
            
            const SizedBox(height: 60),

            // Floating Mock Preview 3D
            _buildInteractiveMockPreview(isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveMockPreview(bool isMobile) {
    return Container(
      width: double.infinity,
      height: isMobile ? 300 : 500,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.02),
            Colors.white.withOpacity(0.005),
          ],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Preview
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 16, width: 120, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(4))),
                        const SizedBox(height: 16),
                        Container(height: 12, width: 80, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(4))),
                        const SizedBox(height: 24),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.02),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white12, style: BorderStyle.values[0]), // Simulado tracejado
                            ),
                            child: const Center(
                              child: Icon(Icons.cloud_upload_outlined, size: 36, color: Colors.white24),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(width: 32),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 32, width: 240, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.2), borderRadius: BorderRadius.circular(8))),
                        const SizedBox(height: 24),
                        ...List.generate(3, (index) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Container(height: 50, decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white10))),
                        ))
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          
          // Floating OCR Badge
          Positioned(
            top: -20,
            right: isMobile ? 10 : -40,
            child: GlassCard(
              blur: 20,
              padding: const EdgeInsets.all(16),
              borderColor: const Color(0xFF2563EB).withOpacity(0.2),
              children: SizedBox(
                width: 220,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.description, color: Color(0xFF3B82F6), size: 16),
                        SizedBox(width: 8),
                        Text("SCANNER ATIVO", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white38)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(height: 6, decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.3), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(height: 8),
                    Container(height: 6, width: 140, decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Extraindo Etapas", style: TextStyle(fontSize: 10, color: Colors.white30)),
                        Text("85%", style: TextStyle(fontSize: 10, color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: const LinearProgressIndicator(value: 0.85, minHeight: 4, backgroundColor: Colors.white10, valueColor: AlwaysStoppedAnimation(Color(0xFF2563EB))),
                    )
                  ],
                ),
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .slideY(begin: 0, end: -0.05, duration: 2.seconds, curve: Curves.easeInOut),
          ),
          
          // Floating IA Suggestions Badge
          Positioned(
            bottom: -30,
            left: isMobile ? 10 : -30,
            child: GlassCard(
              blur: 20,
              padding: const EdgeInsets.all(16),
              borderColor: const Color(0xFFA855F7).withOpacity(0.2),
              children: SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Color(0xFFA855F7), size: 16),
                        SizedBox(width: 8),
                        Text("IA SUGESTÕES", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white38)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(height: 6, decoration: BoxDecoration(color: Colors.purpleAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(height: 8),
                    Container(height: 6, width: 120, decoration: BoxDecoration(color: Colors.purpleAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(width: 20, height: 20, decoration: BoxDecoration(color: Colors.purple.withOpacity(0.2), shape: BoxShape.circle)),
                        const SizedBox(width: 8),
                        Container(width: 20, height: 20, decoration: BoxDecoration(color: Colors.blue.withOpacity(0.2), shape: BoxShape.circle)),
                      ],
                    )
                  ],
                ),
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .slideY(begin: 0, end: 0.05, duration: 2.2.seconds, curve: Curves.easeInOut),
          )
        ],
      ),
    ).animate().fadeIn(delay: 1.seconds).slideY(begin: 0.1, end: 0);
  }

  Widget _buildBenefitsSection(BuildContext context, bool isMobile) {
    return Padding(
      key: _benefitsKey,
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 100.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: isMobile 
          ? Column(
              children: [
                _buildBenefitItem(Icons.bolt, "Velocidade Absurda", "Reduza o tempo de criação de procedimentos em até 90% com nossa IA especializada em processos operacionais.", const Color(0xFF2563EB)),
                const SizedBox(height: 40),
                _buildBenefitItem(Icons.shield_outlined, "Conformidade Total", "Garanta que todos os colaboradores sigam o mesmo padrão, reduzindo erros humanos e riscos operacionais.", const Color(0xFFA855F7)),
                const SizedBox(height: 40),
                _buildBenefitItem(Icons.layers_outlined, "Conhecimento Vivo", "Seus manuais deixam de ser PDFs estáticos e se tornam uma base de dados dinâmica e fácil de atualizar.", const Color(0xFF10B981)),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildBenefitItem(Icons.bolt, "Velocidade Absurda", "Reduza o tempo de criação de procedimentos em até 90% com nossa IA especializada em processos operacionais.", const Color(0xFF2563EB))),
                const SizedBox(width: 48),
                Expanded(child: _buildBenefitItem(Icons.shield_outlined, "Conformidade Total", "Garanta que todos os colaboradores sigam o mesmo padrão, reduzindo erros humanos e riscos operacionais.", const Color(0xFFA855F7))),
                const SizedBox(width: 48),
                Expanded(child: _buildBenefitItem(Icons.layers_outlined, "Conhecimento Vivo", "Seus manuais deixam de ser PDFs estáticos e se tornam uma base de dados dinâmica e fácil de atualizar.", const Color(0xFF10B981))),
              ],
            ),
      ),
    );
  }

  Widget _buildBenefitItem(IconData icon, String title, String desc, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          desc,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildHowItWorksSection(BuildContext context, bool isMobile) {
    return Container(
      key: _howItWorksKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 100.0),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "FLUXO DE TRABALHO",
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF60A5FA),
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "Como o POP AI funciona?",
                style: GoogleFonts.outfit(
                  fontSize: isMobile ? 28 : 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Transforme procedimentos obsoletos ou rascunhos em inteligência operacional ativa em apenas 3 passos.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38),
              ),
              const SizedBox(height: 60),
              
              // 3 Cards of Step
              isMobile 
                ? Column(
                    children: [
                      _buildStepCard("01", Icons.upload_file_outlined, "1. Upload ou Entrada", "Faça o upload de documentos legados (PDF, imagem, DOCX) ou inicie a criação de um novo procedimento do zero.", const Color(0xFF2563EB)),
                      const SizedBox(height: 24),
                      _buildStepCard("02", Icons.auto_awesome_outlined, "2. Refinamento de IA", "Nossos modelos revisam todas as informações em busca de falhas ou omissões de segurança, EPIs necessários, clareza e concisão.", const Color(0xFFA855F7)),
                      const SizedBox(height: 24),
                      _buildStepCard("03", Icons.download_done_outlined, "3. Base Viva & NotebookLM", "Sincronize as aprovações e exporte os arquivos estruturados diretamente para alimentar o NotebookLM e treinar equipes por voz.", const Color(0xFF10B981)),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: _buildStepCard("01", Icons.upload_file_outlined, "1. Upload ou Entrada", "Faça o upload de documentos legados (PDF, imagem, DOCX) ou inicie a criação de um novo procedimento do zero.", const Color(0xFF2563EB))),
                      const SizedBox(width: 24),
                      Expanded(child: _buildStepCard("02", Icons.auto_awesome_outlined, "2. Refinamento de IA", "Nossos modelos revisam todas as informações em busca de falhas ou omissões de segurança, EPIs necessários, clareza e concisão.", const Color(0xFFA855F7))),
                      const SizedBox(width: 24),
                      Expanded(child: _buildStepCard("03", Icons.download_done_outlined, "3. Base Viva & NotebookLM", "Sincronize as aprovações e exporte os arquivos estruturados diretamente para alimentar o NotebookLM e treinar equipes por voz.", const Color(0xFF10B981))),
                    ],
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard(String num, IconData icon, String title, String desc, Color color) {
    return GlassCard(
      blur: 15,
      children: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Text(
                num,
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.white.withOpacity(0.03),
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: const TextStyle(color: Colors.white54, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text("Análise ultra veloz", style: TextStyle(fontSize: 10, color: Colors.white54)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNotebookLMSection(BuildContext context, bool isMobile) {
    return Container(
      key: _notebookLMKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 100.0),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB).withOpacity(0.02),
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.05)),
          bottom: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isMobile
            ? Column(
                children: [
                  _buildNotebookLMText(isMobile),
                  const SizedBox(height: 40),
                  _buildNotebookLMPanel(),
                ],
              )
            : Row(
                children: [
                  Expanded(child: _buildNotebookLMText(isMobile)),
                  const SizedBox(width: 80),
                  Expanded(child: _buildNotebookLMPanel()),
                ],
              ),
        ),
      ),
    );
  }

  Widget _buildNotebookLMText(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB).withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text("INTEGRAÇÃO", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF60A5FA))),
        ),
        const SizedBox(height: 24),
        Text(
          "Pronto para o NotebookLM",
          style: GoogleFonts.outfit(
            fontSize: isMobile ? 28 : 42,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Gere automaticamente bases estruturadas para o NotebookLM do Google. Transforme seus POPs em podcasts de treinamento, guias de consulta rápida por voz e assistentes de IA para seus colaboradores.",
          style: TextStyle(color: Colors.white60, fontSize: 16, height: 1.6),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Row(
              children: List.generate(3, (index) => Container(
                margin: const EdgeInsets.only(right: -8.0),
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF050505), width: 1.5),
                ),
              )),
            ),
            const SizedBox(width: 16),
            const Text("+150 empresas usando para treinamento", style: TextStyle(fontSize: 12, color: Colors.white30)),
          ],
        )
      ],
    );
  }

  Widget _buildNotebookLMPanel() {
    return GlassCard(
      borderColor: const Color(0xFF2563EB).withOpacity(0.2),
      children: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Exportar para Base Viva", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              Icon(Icons.auto_awesome, color: Colors.blueAccent, size: 18),
            ],
          ),
          const SizedBox(height: 24),
          _buildExportFileItem("Guia de Treinamento.txt"),
          const SizedBox(height: 12),
          _buildExportFileItem("Resumo Executivo (Áudio)"),
          const SizedBox(height: 24),
          CustomButton(
            variant: ButtonVariant.primary,
            fullWidth: true,
            onPressed: () {},
            child: const Text("Gerar Base NotebookLM"),
          )
        ],
      ),
    );
  }

  Widget _buildExportFileItem(String name) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.file_copy_outlined, color: Colors.blueAccent, size: 18),
              const SizedBox(width: 12),
              Text(name, style: const TextStyle(fontSize: 13, color: Colors.white70)),
            ],
          ),
          const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 18),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
      child: Column(
        children: [
          Divider(color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 40),
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: const Icon(Icons.flash_on, color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 8),
                  Text("POP AI", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                ],
              ),
              if (isMobile) const SizedBox(height: 16),
              const Text("© 2026 POP AI. Padronização inteligente para empresas reais.", style: TextStyle(color: Colors.white30, fontSize: 12)),
              if (isMobile) const SizedBox(height: 16),
              Row(
                children: [
                  _buildFooterLink("Privacidade"),
                  const SizedBox(width: 16),
                  _buildFooterLink("Termos"),
                  const SizedBox(width: 16),
                  _buildFooterLink("Contato"),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildFooterLink(String name) {
    return Text(name, style: const TextStyle(color: Colors.white30, fontSize: 12));
  }
}
