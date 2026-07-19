class PopStep {
  final String title;
  final String description;

  PopStep({required this.title, required this.description});

  factory PopStep.fromJson(Map<String, dynamic> json) {
    return PopStep(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
    };
  }
}

class PopModel {
  final int? id;
  final String title;
  final String area;
  final String objective;
  final String responsible;
  final String preparedBy;
  final String reviewer;
  final String approver;
  final String observations;
  final String version;
  final String status;
  final String tenantId;
  final List<String> materials;
  final List<PopStep> steps;
  final List<String> risks;
  final String lastUpdated;

  PopModel({
    this.id,
    required this.title,
    required this.area,
    required this.objective,
    required this.responsible,
    this.preparedBy = "",
    this.reviewer = "",
    this.approver = "",
    this.observations = "",
    this.version = "1.0",
    this.status = "draft",
    this.tenantId = "default",
    required this.materials,
    required this.steps,
    required this.risks,
    this.lastUpdated = "",
  });

  factory PopModel.fromJson(Map<String, dynamic> json) {
    return PopModel(
      id: json['id'],
      title: json['title'] ?? '',
      area: json['area'] ?? '',
      objective: json['objective'] ?? '',
      responsible: json['responsible'] ?? '',
      preparedBy: json['prepared_by'] ?? '',
      reviewer: json['reviewer'] ?? '',
      approver: json['approver'] ?? '',
      observations: json['observations'] ?? '',
      version: json['version'] ?? '1.0',
      status: json['status'] ?? 'draft',
      tenantId: json['tenant_id'] ?? 'default',
      materials: List<String>.from(json['materials'] ?? []),
      steps: (json['steps'] as List?)?.map((s) => PopStep.fromJson(s)).toList() ?? [],
      risks: List<String>.from(json['risks'] ?? []),
      lastUpdated: json['last_updated'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'area': area,
      'objective': objective,
      'responsible': responsible,
      'prepared_by': preparedBy,
      'reviewer': reviewer,
      'approver': approver,
      'observations': observations,
      'version': version,
      'status': status,
      'tenant_id': tenantId,
      'materials': materials,
      'steps': steps.map((s) => s.toJson()).toList(),
      'risks': risks,
      'last_updated': lastUpdated,
    };
  }

  PopModel copyWith({
    int? id,
    String? title,
    String? area,
    String? objective,
    String? responsible,
    String? preparedBy,
    String? reviewer,
    String? approver,
    String? observations,
    String? version,
    String? status,
    String? tenantId,
    List<String>? materials,
    List<PopStep>? steps,
    List<String>? risks,
    String? lastUpdated,
  }) {
    return PopModel(
      id: id ?? this.id,
      title: title ?? this.title,
      area: area ?? this.area,
      objective: objective ?? this.objective,
      responsible: responsible ?? this.responsible,
      preparedBy: preparedBy ?? this.preparedBy,
      reviewer: reviewer ?? this.reviewer,
      approver: approver ?? this.approver,
      observations: observations ?? this.observations,
      version: version ?? this.version,
      status: status ?? this.status,
      tenantId: tenantId ?? this.tenantId,
      materials: materials ?? this.materials,
      steps: steps ?? this.steps,
      risks: risks ?? this.risks,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
