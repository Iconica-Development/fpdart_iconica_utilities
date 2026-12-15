import "package:fpdart/fpdart.dart";
import "package:riverpod/misc.dart";
import "package:riverpod/riverpod.dart";

final class const _TaskEitherAutoDisposeProviderBuilder() {
  FutureProvider<Either<L, R>> call<L, R>(
    TaskEither<L, R> Function(Ref ref) taskEither,
  ) => FutureProvider.autoDispose((ref) async => taskEither(ref).run());

  _TaskEitherAutoDisposeFamilyProviderBuilder get family => const .new();
}

final class const _TaskEitherFamilyProviderBuilder() {
  FutureProviderFamily<Either<L, R>, Arg> call<L, R, Arg>(
    TaskEither<L, R> Function(Ref ref, Arg arg) taskEither,
  ) => FutureProvider.family((ref, arg) async => taskEither(ref, arg).run());

  _TaskEitherAutoDisposeFamilyProviderBuilder get autoDispose => const .new();
}

final class const _TaskEitherAutoDisposeFamilyProviderBuilder() {
  FutureProviderFamily<Either<L, R>, Arg> call<L, R, Arg>(
    TaskEither<L, R> Function(Ref ref, Arg arg) taskEither,
  ) => FutureProvider.family.autoDispose(
    (ref, arg) async => taskEither(ref, arg).run(),
  );
}

final class const _TaskEitherProviderBuilder() {
  FutureProvider<Either<L, R>> call<L, R>(
    TaskEither<L, R> Function(Ref ref) taskEither,
  ) => FutureProvider((ref) async => taskEither(ref).run());

  _TaskEitherFamilyProviderBuilder get family => const .new();
  _TaskEitherAutoDisposeProviderBuilder get autoDispose => const .new();
}

/// Provides constructors for `FutureProvider`s that execute [TaskEither].
///
/// The resulting providers expose the outcome as an [Either], allowing
/// failures to be handled explicitly rather than thrown as exceptions.
///
/// Supports regular, auto-dispose, and family providers.
// ignore: constant_identifier_names
const TaskEitherProvider = _TaskEitherProviderBuilder();

/// Extension methods for handling asynchronous [Either] values.
///
/// Combines the loading, error, and success states of [AsyncValue] with
/// the left and right cases of [Either].
extension AsyncValueTaskEitherExtension<L, R> on AsyncValue<Either<L, R>> {
  /// Handles all possible states of an asynchronous [Either].
  ///
  /// Calls [loading] when the value is loading, [onLeft] when the
  /// [Either] contains a left value, and [onRight] when it contains
  /// a right value.
  ///
  /// If the asynchronous operation fails, [unexpectedError] is called
  /// when provided. Otherwise, the error is rethrown with its original
  /// stack trace.
  T match<T>({
    required T Function() loading,
    required T Function(L left) onLeft,
    required T Function(R right) onRight,
    T Function(Object error, StackTrace stackTrace)? unexpectedError,
  }) => when(
    data: (either) => either.match(onLeft, onRight),
    error: unexpectedError?.call ?? Error.throwWithStackTrace,
    loading: loading,
  );
}
