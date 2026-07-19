import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:frontend/core/api_service.dart';
import 'package:frontend/models/pop_model.dart';
import 'package:frontend/models/suggestion_model.dart';

class PopProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<PopModel> _pops = [];
  bool _isLoading = false;
  bool _isDarkTheme = true; // Regra 3: Escuro como padrão
  String _currentTenant = "default"; // Regra 9: Multi-tenant

  List<SuggestionModel> _activeSuggestions = [];
  bool _isAnalyzingFile = false;
  bool _isAnalyzingSuggestions = false;

  // Form temporário para criação assistida
  PopModel _draftPop = PopModel(
    title: "",
    area: "",
    objective: "",
    responsible: "",
    materials: [""],
    steps: [PopStep(title: "", description: "")],
    risks: [""],
  );

  // Getters
  List<PopModel> get pops => _pops;
  bool get isLoading => _isLoading;
  bool get isDarkTheme => _isDarkTheme;
  String get currentTenant => _currentTenant;
  List<SuggestionModel> get activeSuggestions => _activeSuggestions;
  bool get isAnalyzingFile => _isAnalyzingFile;
  bool get isAnalyzingSuggestions => _isAnalyzingSuggestions;
  PopModel get draftPop => _draftPop;

  // Construtor
  PopProvider() {
    loadPops();
  }

  // Alternância de Tema (Regra 3)
  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme;
    notifyListeners();
  }

  // Alteração de Tenant (Regra 9)
  void changeTenant(String tenant) {
    _currentTenant = tenant;
    ApiService.tenantId = tenant;
    loadPops();
    notifyListeners();
  }

  // Carregar todos os POPs do backend
  Future<void> loadPops() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.client.get("/pops/");
      if (response.statusCode == 200) {
        final List data = response.data;
        _pops = data.map((json) => PopModel.fromJson(json)).toList();
      }
    } catch (e) {
      print("Erro ao carregar POPs: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Criar um novo POP
  Future<bool> createPop(PopModel pop) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.client.post("/pops/", data: pop.toJson());
      if (response.statusCode == 200) {
        final newPop = PopModel.fromJson(response.data);
        _pops.insert(0, newPop);
        clearDraft();
        return true;
      }
    } catch (e) {
      print("Erro ao criar POP: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  // Atualizar POP existente
  Future<bool> updatePop(PopModel pop) async {
    if (pop.id == null) return false;
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.client.put("/pops/${pop.id}", data: pop.toJson());
      if (response.statusCode == 200) {
        final updatedPop = PopModel.fromJson(response.data);
        final idx = _pops.indexWhere((p) => p.id == pop.id);
        if (idx != -1) {
          _pops[idx] = updatedPop;
        }
        return true;
      }
    } catch (e) {
      print("Erro ao atualizar POP: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  // Excluir POP
  Future<bool> deletePop(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.client.delete("/pops/$id");
      if (response.statusCode == 200) {
        _pops.removeWhere((p) => p.id == id);
        return true;
      }
    } catch (e) {
      print("Erro ao deletar POP: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  // Atualizar Draft do formulário manualmente
  void updateDraft(PopModel updated) {
    _draftPop = updated;
    notifyListeners();
  }

  void clearDraft() {
    _draftPop = PopModel(
      title: "",
      area: "",
      objective: "",
      responsible: "",
      materials: [""],
      steps: [PopStep(title: "", description: "")],
      risks: [""],
    );
    _activeSuggestions = [];
    notifyListeners();
  }

  // Upload e Análise de Documento (OCR) via IA
  Future<void> analyzeDocumentFile(Uint8List fileBytes, String filename, String contentType) async {
    _isAnalyzingFile = true;
    notifyListeners();
    try {
      // Criar MultipartFile a partir dos bytes
      final multipartFile = MultipartFile.fromBytes(
        fileBytes,
        filename: filename,
      );

      final formData = FormData.fromMap({
        "file": multipartFile,
      });

      final response = await _apiService.client.post(
        "/ai/analyze-file",
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        
        // Atualizar formulário com dados extraídos
        _draftPop = PopModel(
          title: data['title'] ?? '',
          area: data['area'] ?? '',
          objective: data['objective'] ?? '',
          responsible: data['responsible'] ?? '',
          preparedBy: data['prepared_by'] ?? '',
          reviewer: data['reviewer'] ?? '',
          approver: data['approver'] ?? '',
          materials: List<String>.from(data['materials'] ?? []),
          steps: (data['steps'] as List?)?.map((s) => PopStep.fromJson(s)).toList() ?? [],
          risks: List<String>.from(data['risks'] ?? []),
        );

        // Disparar análise de sugestões de melhoria logo após
        await getAiSuggestionsForDraft();
      }
    } catch (e) {
      print("Erro ao analisar arquivo via IA: $e");
    } finally {
      _isAnalyzingFile = false;
      notifyListeners();
    }
  }

  // Obter sugestões de melhoria (clarity, safety, conciseness) para o Draft atual
  Future<void> getAiSuggestionsForDraft() async {
    _isAnalyzingSuggestions = true;
    notifyListeners();
    try {
      final response = await _apiService.client.post("/ai/suggest", data: _draftPop.toJson());
      if (response.statusCode == 200) {
        final List data = response.data;
        _activeSuggestions = data.map((json) => SuggestionModel.fromJson(json)).toList();
      }
    } catch (e) {
      print("Erro ao buscar sugestões de IA: $e");
    } finally {
      _isAnalyzingSuggestions = false;
      notifyListeners();
    }
  }

  // Aplicar uma sugestão de IA diretamente no rascunho
  void applySuggestion(SuggestionModel suggestion) {
    if (suggestion.targetField == 'objective') {
      _draftPop = _draftPop.copyWith(objective: suggestion.improvement);
    } else if (suggestion.targetField == 'steps' && suggestion.targetIndex != null) {
      final newSteps = List<PopStep>.from(_draftPop.steps);
      final idx = suggestion.targetIndex!;
      
      if (idx < newSteps.length) {
        newSteps[idx] = PopStep(
          title: newSteps[idx].title, 
          description: suggestion.improvement
        );
      } else {
        newSteps.add(PopStep(title: "Etapa Extra", description: suggestion.improvement));
      }
      _draftPop = _draftPop.copyWith(steps: newSteps);
    } else if (suggestion.targetField == 'risks' && suggestion.targetIndex != null) {
      final newRisks = List<String>.from(_draftPop.risks);
      final idx = suggestion.targetIndex!;
      if (idx < newRisks.length) {
        if (newRisks[idx].isEmpty) {
          newRisks[idx] = suggestion.improvement;
        } else {
          newRisks.add(suggestion.improvement);
        }
      } else {
        newRisks.add(suggestion.improvement);
      }
      _draftPop = _draftPop.copyWith(risks: newRisks);
    }

    // Remover a sugestão aplicada da lista
    _activeSuggestions.removeWhere((s) => s.id == suggestion.id);
    notifyListeners();
  }

  // Descartar uma sugestão
  void dismissSuggestion(String id) {
    _activeSuggestions.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  // Exportar POP para NotebookLM
  Future<Map<String, dynamic>?> exportToNotebookLM(PopModel pop) async {
    try {
      final response = await _apiService.client.post("/ai/export/notebooklm", data: pop.toJson());
      if (response.statusCode == 200) {
        return response.data;
      }
    } catch (e) {
      print("Erro ao exportar para NotebookLM: $e");
    }
    return null;
  }
}
