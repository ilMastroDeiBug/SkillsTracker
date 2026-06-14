import 'package:equatable/equatable.dart';

/// Represents mountain bike session data for a specific day.
///
/// Linked to a [DailyLog] via [dailyLogId]. Tracks performance
/// metrics: max speed, average speed, elevation gain, and total distance.
class MtbLog extends Equatable {
  final String id;
  final String dailyLogId;
  final double? maxKmh;
  final double? avgKmh;
  final double? elevationGain;
  final double? totalKm;
  final DateTime? createdAt;

  const MtbLog({
    required this.id,
    required this.dailyLogId,
    this.maxKmh,
    this.avgKmh,
    this.elevationGain,
    this.totalKm,
    this.createdAt,
  });

  /// Creates a copy with the given fields replaced.
  MtbLog copyWith({
    String? id,
    String? dailyLogId,
    double? maxKmh,
    double? avgKmh,
    double? elevationGain,
    double? totalKm,
    DateTime? createdAt,
  }) {
    return MtbLog(
      id: id ?? this.id,
      dailyLogId: dailyLogId ?? this.dailyLogId,
      maxKmh: maxKmh ?? this.maxKmh,
      avgKmh: avgKmh ?? this.avgKmh,
      elevationGain: elevationGain ?? this.elevationGain,
      totalKm: totalKm ?? this.totalKm,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Deserializes from a JSON map (used at the data layer boundary).
  factory MtbLog.fromMap(Map<String, dynamic> map) {
    return MtbLog(
      id: map['id'] as String,
      dailyLogId: map['daily_log_id'] as String,
      maxKmh: (map['max_kmh'] as num?)?.toDouble(),
      avgKmh: (map['avg_kmh'] as num?)?.toDouble(),
      elevationGain: (map['elevation_gain'] as num?)?.toDouble(),
      totalKm: (map['total_km'] as num?)?.toDouble(),
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  /// Serializes to a JSON map for persistence.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'daily_log_id': dailyLogId,
      'max_kmh': maxKmh,
      'avg_kmh': avgKmh,
      'elevation_gain': elevationGain,
      'total_km': totalKm,
    };
  }

  @override
  List<Object?> get props => [id, dailyLogId, maxKmh, avgKmh, elevationGain, totalKm];
}
