import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/env/env.dart';
import 'package:eaves/core/network/access_token_holder.dart';
import 'package:eaves/core/network/dio_client.dart';
import 'package:eaves/core/storage/secure_key_value_store.dart';
import 'package:eaves/core/utils/clock.dart';

/// Relógio (substituível em testes).
final clockProvider = Provider<Clock>((ref) => systemClock);

/// Token de acesso em memória.
final accessTokenHolderProvider = Provider<AccessTokenHolder>((ref) => AccessTokenHolder());

/// Armazenamento seguro.
final keyValueStoreProvider = Provider<KeyValueStore>((ref) => SecureKeyValueStore());

/// Cliente HTTP da API.
final dioProvider = Provider<Dio>((ref) {
  final dio = createDioClient(baseUrl: Env.apiUrl, tokens: ref.watch(accessTokenHolderProvider));
  ref.onDispose(dio.close);
  return dio;
});
