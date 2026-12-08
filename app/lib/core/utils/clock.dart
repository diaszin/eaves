/// Fonte de "agora", injetável para testes.
typedef Clock = DateTime Function();

/// Relógio do sistema.
DateTime systemClock() => DateTime.now();
