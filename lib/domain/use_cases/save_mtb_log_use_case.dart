import '../entities/mtb_log.dart';
import '../repositories/mtb_log_repository.dart';

/// Persists an [MtbLog] (create or update).
///
/// Single Responsibility: one use case, one action.
class SaveMtbLogUseCase {
  final MtbLogRepository _repository;

  const SaveMtbLogUseCase(this._repository);

  /// Saves [log] and returns the persisted entity.
  Future<MtbLog> call(MtbLog log) {
    return _repository.save(log);
  }
}
