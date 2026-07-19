import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/models/pop_model.dart';
import 'package:frontend/models/suggestion_model.dart';
import 'package:frontend/widgets/glass_card.dart';
import 'package:frontend/widgets/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';

class CreatePopView extends StatefulWidget {
  final Function(String) onNavigate;

  const CreatePopView({Key? key, required this.onNavigate}) : super(key: key);

  @override
  State<CreatePopView> createState() => _CreatePopViewState();
}

class _CreatePopViewState extends State<CreatePopView> {
  // Controllers
  final _titleController = TextEditingController();
  final _areaController = TextEditingController();
  final _responsibleController = TextEditingController();
  final _objectiveController = TextEditingController();
  final _preparedByController = TextEditingController();
  final _reviewerController = TextEditingController();
  final _approverController = TextEditingController();
  final _observationsController = TextEditingController();

  String? _uploadedFilename;
  Uint8List? _uploadedFileBytes;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<PopProvider>(context, listen: false);
      provider.clearDraft();
      _syncControllersWithDraft(provider.draftPop);
    });
  }

  void _syncControllersWithDraft(PopModel draft) {
    _titleController.text = draft.title;
    _areaController.text = draft.area;
    _responsibleController.text = draft.responsible;
    _objectiveController.text = draft.objective;
    _preparedByController.text = draft.preparedBy;
    _reviewerController.text = draft.reviewer;
    _approverController.text = draft.approver;
    _observationsController.text = draft.observations;
  }

  void _updateDraftInProvider() {
    final provider = Provider.of<PopProvider>(context, listen: false);
    final currentDraft = provider.draftPop;
    provider.updateDraft(currentDraft.copyWith(
      title: _titleController.text,
      area: _areaController.text,
      responsible: _responsibleController.text,
      objective: _objectiveController.text,
      preparedBy: _preparedByController.text,
      reviewer: _reviewerController.text,
      approver: _approverController.text,
      observations: _observationsController.text,
    ));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _areaController.dispose();
    _responsibleController.dispose();
    _objectiveController.dispose();
    _preparedByController.dispose();
    _reviewerController.dispose();
    _approverController.dispose();
    _observationsController.dispose();
    super.dispose();
  }

  Future<void> _pickFile(PopProvider provider) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx', 'png', 'jpg', 'jpeg'],
      withData: true,
    );

    if (result != null && result.files.first.bytes != null) {
      setState(() {
        _uploadedFilename = result.files.first.name;
        _uploadedFileBytes = result.files.first.bytes;
      });
    }
  }

  Future<void> _startFileAnalysis(PopProvider provider) async {
    if (_uploadedFileBytes == null || _uploadedFilename == null) return;
    
    await provider.analyzeDocumentFile(
      _uploadedFileBytes!, 
      _uploadedFilename!, 
      _uploadedFilename!.endsWith(".pdf") ? "application/pdf" : "image/png"
    );

    // Sync controllers
    _syncControllersWithDraft(provider.draftPop);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PopProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Formulário Principal
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white60),
                      onPressed: () => widget.onNavigate("dashboard"),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Criar Novo POP", 
                      style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.only(left: 48.0),
                  child: Text(
                    "Preencha os detalhes abaixo para construir seu procedimento padrão.",
                    style: TextStyle(color: Colors.white38),
                  ),
                ),
                
                const SizedBox(height: 40),

                // Upload Card
                _buildUploadSection(provider, isDark),
                
                const SizedBox(height: 32),

                // Form Fields
                _buildFormFields(provider, isDark),
                
                const SizedBox(height: 40),
                
                // Save Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      CustomButton(
                        variant: ButtonVariant.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                        onPressed: () async {
                          _updateDraftInProvider();
                          final success = await provider.createPop(provider.draftPop);
                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("POP criado com sucesso!")),
                            );
                            widget.onNavigate("dashboard");
                          }
                        },
                        child: const Text("Salvar Procedimento", style: TextStyle(fontSize: 15)),
                      ),
                      const SizedBox(width: 16),
                      CustomButton(
                        variant: ButtonVariant.ghost,
                        onPressed: () {
                          provider.clearDraft();
                          _syncControllersWithDraft(provider.draftPop);
                        },
                        child: const Text("Limpar"),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),

        // Vertical Divider
        Container(width: 1, color: Colors.white.withOpacity(0.05)),

        // 2. Painel Lateral de IA (Sugestões)
        Expanded(
          flex: 1,
          child: _buildAISuggestionsPanel(provider, isDark),
        )
      ],
    );
  }

  Widget _buildUploadSection(PopProvider provider, bool isDark) {
    return GlassCard(
      padding: const EdgeInsets.all(32),
      children: Column(
        children: [
          if (_uploadedFilename == null) ...[
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.cloud_upload, color: Color(0xFF3B82F6), size: 24),
            ),
            const SizedBox(height: 16),
            const Text(
              "Tem um POP antigo em PDF ou Imagem?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            const Text(
              "Suba o arquivo para que a IA extraia as etapas e sugira melhorias.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 24),
            CustomButton(
              variant: ButtonVariant.secondary,
              onPressed: () => _pickFile(provider),
              child: const Text("Selecionar Arquivo"),
            ),
          ] else ...[
            Row(
              children: [
                const Icon(Icons.insert_drive_file, color: Color(0xFF3B82F6), size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _uploadedFilename!, 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${(_uploadedFileBytes!.length / 1024).toStringAsFixed(1)} KB", 
                        style: const TextStyle(color: Colors.white30, fontSize: 11)
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white30),
                  onPressed: () {
                    setState(() {
                      _uploadedFilename = null;
                      _uploadedFileBytes = null;
                    });
                  },
                )
              ],
            ),
            const SizedBox(height: 24),
            CustomButton(
              variant: ButtonVariant.primary,
              fullWidth: true,
              disabled: provider.isAnalyzingFile,
              onPressed: () => _startFileAnalysis(provider),
              child: provider.isAnalyzingFile
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                        ),
                        SizedBox(width: 12),
                        Text("Analisando Documento via OCR...")
                      ],
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, size: 16),
                        SizedBox(width: 8),
                        Text("Iniciar Revisão por IA"),
                      ],
                    ),
            )
          ]
        ],
      ),
    );
  }

  Widget _buildFormFields(PopProvider provider, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Informações Gerais
        _buildSectionHeader(Icons.description, "Informações Gerais"),
        const SizedBox(height: 20),
        _buildTextField("Nome do Procedimento", _titleController, "Ex: Higienização de Ar Condicionado"),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildTextField("Área / Setor", _areaController, "Ex: Manutenção")),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField("Responsável", _responsibleController, "Ex: Técnico de Refrigeração")),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField("Objetivo", _objectiveController, "Qual o resultado final esperado do processo?", maxLines: 3),
        
        const SizedBox(height: 40),

        // 2. Controle de Documento
        _buildSectionHeader(Icons.person, "Controle de Documento"),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _buildTextField("Elaborado Por", _preparedByController, "Ex: Marcelo")),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField("Revisor", _reviewerController, "Ex: Carlos")),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField("Aprovador", _approverController, "Ex: Ana")),
          ],
        ),
        
        const SizedBox(height: 40),

        // 3. Materiais / EPIs (Dinâmico)
        _buildDynamicListSection(
          "Materiais & Insumos", 
          provider.draftPop.materials, 
          "Adicionar Material",
          (index, val) {
            final list = List<String>.from(provider.draftPop.materials);
            list[index] = val;
            provider.updateDraft(provider.draftPop.copyWith(materials: list));
          },
          () {
            final list = List<String>.from(provider.draftPop.materials)..add("");
            provider.updateDraft(provider.draftPop.copyWith(materials: list));
          },
          (index) {
            final list = List<String>.from(provider.draftPop.materials)..removeAt(index);
            provider.updateDraft(provider.draftPop.copyWith(materials: list));
          }
        ),

        const SizedBox(height: 40),

        // 4. Etapas (Dinâmico)
        _buildDynamicStepsSection(provider),

        const SizedBox(height: 40),

        // 5. Riscos (Dinâmico)
        _buildDynamicListSection(
          "Riscos & Segurança", 
          provider.draftPop.risks, 
          "Adicionar Risco",
          (index, val) {
            final list = List<String>.from(provider.draftPop.risks);
            list[index] = val;
            provider.updateDraft(provider.draftPop.copyWith(risks: list));
          },
          () {
            final list = List<String>.from(provider.draftPop.risks)..add("");
            provider.updateDraft(provider.draftPop.copyWith(risks: list));
          },
          (index) {
            final list = List<String>.from(provider.draftPop.risks)..removeAt(index);
            provider.updateDraft(provider.draftPop.copyWith(risks: list));
          }
        ),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF3B82F6), size: 18),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF60A5FA),
            letterSpacing: 1.5
          ),
        )
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, {int maxLines = 1}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white38)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.03),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            style: const TextStyle(fontSize: 14),
            onChanged: (_) => _updateDraftInProvider(),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.white24, fontSize: 13),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDynamicListSection(
    String title, 
    List<String> items, 
    String addLabel,
    Function(int, String) onChanged,
    VoidCallback onAdd,
    Function(int) onRemove
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(Icons.inventory_2_outlined, title),
        const SizedBox(height: 16),
        ...List.generate(items.length, (index) => Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: TextField(
                    controller: TextEditingController(text: items[index])..selection = TextSelection.fromPosition(TextPosition(offset: items[index].length)),
                    onChanged: (val) => onChanged(index, val),
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: "Digite o item...",
                      hintStyle: TextStyle(color: Colors.white24, fontSize: 13),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent, size: 20),
                onPressed: () => onRemove(index),
              )
            ],
          ),
        )),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add, size: 16, color: Color(0xFF60A5FA)),
          label: Text(addLabel, style: const TextStyle(color: Color(0xFF60A5FA), fontSize: 13)),
        )
      ],
    );
  }

  Widget _buildDynamicStepsSection(PopProvider provider) {
    final steps = provider.draftPop.steps;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(Icons.format_list_numbered, "Etapas do Processo"),
        const SizedBox(height: 16),
        ...List.generate(steps.length, (index) => Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: GlassCard(
            padding: const EdgeInsets.all(20),
            children: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Etapa ${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white60)),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                      onPressed: () {
                        final list = List<PopStep>.from(steps)..removeAt(index);
                        provider.updateDraft(provider.draftPop.copyWith(steps: list));
                      },
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white10)),
                  child: TextField(
                    controller: TextEditingController(text: steps[index].title)..selection = TextSelection.fromPosition(TextPosition(offset: steps[index].title.length)),
                    onChanged: (val) {
                      final list = List<PopStep>.from(steps);
                      list[index] = PopStep(title: val, description: steps[index].description);
                      provider.updateDraft(provider.draftPop.copyWith(steps: list));
                    },
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: "Título da Etapa (Ex: Preparação do Local)",
                      hintStyle: TextStyle(color: Colors.white24, fontSize: 12),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white10)),
                  child: TextField(
                    controller: TextEditingController(text: steps[index].description)..selection = TextSelection.fromPosition(TextPosition(offset: steps[index].description.length)),
                    onChanged: (val) {
                      final list = List<PopStep>.from(steps);
                      list[index] = PopStep(title: steps[index].title, description: val);
                      provider.updateDraft(provider.draftPop.copyWith(steps: list));
                    },
                    style: const TextStyle(fontSize: 13),
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: "O que deve ser feito e como fazer...",
                      hintStyle: TextStyle(color: Colors.white24, fontSize: 12),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () {
            final list = List<PopStep>.from(steps)..add(PopStep(title: "", description: ""));
            provider.updateDraft(provider.draftPop.copyWith(steps: list));
          },
          icon: const Icon(Icons.add, size: 16, color: Color(0xFF60A5FA)),
          label: const Text("Adicionar Etapa", style: TextStyle(color: Color(0xFF60A5FA), fontSize: 13)),
        )
      ],
    );
  }

  Widget _buildAISuggestionsPanel(PopProvider provider, bool isDark) {
    return Container(
      color: isDark ? const Color(0xFF0A0A0A) : const Color(0xFFF3F4F6),
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Melhorias de IA",
                style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              if (provider.isAnalyzingSuggestions)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.purpleAccent)),
                )
              else
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white30, size: 20),
                  onPressed: () async {
                    _updateDraftInProvider();
                    await provider.getAiSuggestionsForDraft();
                  },
                )
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Veja abaixo as falhas de segurança e clareza mapeadas pela IA sobre seu texto.",
            style: TextStyle(color: Colors.white30, fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 32),
          
          Expanded(
            child: provider.activeSuggestions.isEmpty
              ? _buildEmptySuggestionsState()
              : ListView.builder(
                  itemCount: provider.activeSuggestions.length,
                  itemBuilder: (context, index) {
                    final suggestion = provider.activeSuggestions[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: _buildSuggestionCard(provider, suggestion),
                    );
                  },
                ),
          )
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(PopProvider provider, SuggestionModel suggestion) {
    Color accentColor;
    IconData icon;
    switch (suggestion.type) {
      case 'safety':
        accentColor = const Color(0xFFA855F7); // Roxo para segurança
        icon = Icons.shield;
        break;
      case 'conciseness':
        accentColor = const Color(0xFFFBBF24); // Amarelo para concisão
        icon = Icons.cut_outlined;
        break;
      case 'clarity':
      default:
        accentColor = const Color(0xFF3B82F6); // Azul para clareza
        icon = Icons.visibility;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withOpacity(0.2), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(icon, color: accentColor, size: 16),
                const SizedBox(width: 8),
                Text(
                  suggestion.type.toUpperCase(), 
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: accentColor, letterSpacing: 1.0)
                ),
              ],
            ),
          ),
          
          // Body Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              suggestion.text,
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Proposed replacement
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              suggestion.improvement,
              style: const TextStyle(color: Colors.white54, fontSize: 12, fontStyle: FontStyle.italic),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => provider.dismissSuggestion(suggestion.id),
                child: const Text("Descartar", style: TextStyle(color: Colors.white30, fontSize: 12)),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 12.0, bottom: 8.0),
                child: CustomButton(
                  variant: ButtonVariant.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  borderRadius: 8,
                  onPressed: () {
                    provider.applySuggestion(suggestion);
                    // Sync controllers back
                    _syncControllersWithDraft(provider.draftPop);
                  },
                  child: const Text("Aplicar", style: TextStyle(fontSize: 12)),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildEmptySuggestionsState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, size: 40, color: Colors.white24),
          const SizedBox(height: 16),
          const Text("Nenhuma sugestão ativa", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),
          const Text("Preencha o formulário e clique em atualizar para varrer melhorias.", textAlign: TextAlign.center, style: TextStyle(color: Colors.white24, fontSize: 12)),
        ],
      ),
    );
  }
}
