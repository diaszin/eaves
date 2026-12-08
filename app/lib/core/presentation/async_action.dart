import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/network/dio_error_mapper.dart';

/// Converte um [Result] em [AsyncValue] para controllers de tela.
extension ResultToAsyncValue<T> on Result<T> {
  /// `AsyncData` no sucesso, `AsyncError(FailureException)` na falha.
  AsyncValue<T> toAsyncValue() => switch (this) {
    Ok<T>(:final value) => AsyncData<T>(value),
    Err<T>(:final failure) => AsyncError<T>(FailureException(failure), StackTrace.current),
  };
}

/// Mensagem para o usuário a partir de um erro de [AsyncValue].
String? failureMessageOf(Object? error) => switch (error) {
  null => null,
  final Object other => mapErrorToFailure(other).message,
};

/// Falha a partir de um erro de [AsyncValue].
Failure failureOf(Object error) => mapErrorToFailure(error);

/// Reage às transições de uma ação assíncrona: mostra o sheet de erro em
/// falhas e chama [onSuccess] quando a ação termina com sucesso.
void listenAction<T>(
  WidgetRef ref,
  ProviderListenable<AsyncValue<T>> provider,
  BuildContext context, {
  void Function(T value)? onSuccess,
}) {
  ref.listen<AsyncValue<T>>(provider, (previous, next) {
    final wasLoading = previous?.isLoading ?? false;
    if (!wasLoading || next.isLoading) return;
    switch (next) {
      case AsyncError(:final error):
        EavesBottomSheet.showError(context, message: failureMessageOf(error));
      case AsyncData(:final value):
        onSuccess?.call(value);
      case AsyncLoading():
        break;
    }
  });
}
