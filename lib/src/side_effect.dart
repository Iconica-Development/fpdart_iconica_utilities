import "package:fpdart/fpdart.dart";

/// Provides side-effect operations for [TaskEither].
extension TaskEitherSideEffect<L, R> on TaskEither<L, R> {
  /// Executes [onLeft] when this [TaskEither] resolves to a [Left].
  ///
  /// The original left value is preserved and returned unchanged.
  ///
  /// Exceptions thrown by [onLeft] are intentionally swallowed and do not
  /// affect the result of this [TaskEither].
  ///
  /// Use this method for non-critical side effects that should not influence
  /// the outcome of the computation.
  TaskEither<L, R> sideEffectLeft(void Function(L left) onLeft) => mapLeft((left) {
    try {
      onLeft(left);
      // ignore: avoid_catches_without_on_clauses
    } catch (_) {
      // Side-effect failures must not affect the original result.
    }

    return left;
  });
}

/// Provides side-effect operations for [Either].
extension EitherSideEffect<L, R> on Either<L, R> {
  /// Executes [onLeft] when this [Either] contains a [Left].
  ///
  /// The original left value is preserved and returned unchanged.
  ///
  /// Exceptions thrown by [onLeft] are intentionally swallowed and do not
  /// affect the result of this [Either].
  ///
  /// Use this method for non-critical side effects that should not influence
  /// the outcome of the computation.
  Either<L, R> sideEffectLeft(void Function(L left) onLeft) => mapLeft((left) {
    try {
      onLeft(left);
      // ignore: avoid_catches_without_on_clauses
    } catch (_) {
      // Side-effect failures must not affect the original result.
    }

    return left;
  });
}
