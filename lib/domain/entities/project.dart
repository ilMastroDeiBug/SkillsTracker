import 'package:equatable/equatable.dart';

/// Represents a tracked project for productivity logging.
///
/// Projects are standalone entities that can be referenced
/// by multiple [ProductivityLog] entries across different days.
class Project extends Equatable {
  final String id;
  final String name;
  final String? status;
  final DateTime? createdAt;

  const Project({
    required this.id,
    required this.name,
    this.status,
    this.createdAt,
  });

  Project copyWith({
    String? id,
    String? name,
    String? status,
    DateTime? createdAt,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'] as String,
      name: map['name'] as String,
      status: map['status'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'status': status,
    };
  }

  @override
  List<Object?> get props => [id, name, status];
}
