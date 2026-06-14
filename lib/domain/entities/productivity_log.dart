import 'package:equatable/equatable.dart';

/// Represents a productivity session for a specific project on a given day.
///
/// Linked to both a [DailyLog] via [dailyLogId] and a [Project] via [projectId].
/// Tracks hours dedicated, lessons learned, and improvements.
class ProductivityLog extends Equatable {
  final String id;
  final String dailyLogId;
  final String projectId;
  final double? hoursDedicated;
  final String? learnedNotes;
  final String? improvementsNotes;
  final DateTime? createdAt;

  const ProductivityLog({
    required this.id,
    required this.dailyLogId,
    required this.projectId,
    this.hoursDedicated,
    this.learnedNotes,
    this.improvementsNotes,
    this.createdAt,
  });

  ProductivityLog copyWith({
    String? id,
    String? dailyLogId,
    String? projectId,
    double? hoursDedicated,
    String? learnedNotes,
    String? improvementsNotes,
    DateTime? createdAt,
  }) {
    return ProductivityLog(
      id: id ?? this.id,
      dailyLogId: dailyLogId ?? this.dailyLogId,
      projectId: projectId ?? this.projectId,
      hoursDedicated: hoursDedicated ?? this.hoursDedicated,
      learnedNotes: learnedNotes ?? this.learnedNotes,
      improvementsNotes: improvementsNotes ?? this.improvementsNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory ProductivityLog.fromMap(Map<String, dynamic> map) {
    return ProductivityLog(
      id: map['id'] as String,
      dailyLogId: map['daily_log_id'] as String,
      projectId: map['project_id'] as String,
      hoursDedicated: (map['hours_dedicated'] as num?)?.toDouble(),
      learnedNotes: map['learned_notes'] as String?,
      improvementsNotes: map['improvements_notes'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'daily_log_id': dailyLogId,
      'project_id': projectId,
      'hours_dedicated': hoursDedicated,
      'learned_notes': learnedNotes,
      'improvements_notes': improvementsNotes,
    };
  }

  @override
  List<Object?> get props => [
        id,
        dailyLogId,
        projectId,
        hoursDedicated,
        learnedNotes,
        improvementsNotes,
      ];
}
