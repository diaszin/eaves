import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/utils/date_formats.dart';
import 'package:eaves/features/personal_journal/presentation/providers/create_journal_entry_controller.dart';
import 'package:eaves/features/personal_journal/presentation/providers/journal_providers.dart';

/// "Minha memória": registro de um desabafo.
class CreateJournalEntryScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const CreateJournalEntryScreen({super.key});

  @override
  ConsumerState<CreateJournalEntryScreen> createState() => _CreateJournalEntryScreenState();
}

class _CreateJournalEntryScreenState extends ConsumerState<CreateJournalEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _content = TextEditingController();
  int? _emotionId;
  bool _showEmotionError = false;

  @override
  void dispose() {
    _content.dispose();
    super.dispose();
  }

  void _submit() {
    final validForm = _formKey.currentState?.validate() ?? false;
    setState(() => _showEmotionError = _emotionId == null);
    if (!validForm || _emotionId == null) return;
    ref.read(createJournalEntryControllerProvider.notifier).submit(content: _content.text, emotionId: _emotionId);
  }

  @override
  Widget build(BuildContext context) {
    listenAction<void>(
      ref,
      createJournalEntryControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Desabafo registrado');
        if (context.mounted) context.pop();
      },
    );
    final submitting = ref.watch(createJournalEntryControllerProvider).isLoading;
    final emotions = ref.watch(emotionsProvider);
    final today = DateFormats.dayLongMonth(DateFormats.toBahia(ref.read(clockProvider)()));

    return EavesScaffold(
      title: 'Minha memória',
      scrollable: true,
      bottom: EavesButton(label: 'Desabafar', size: EavesButtonSize.lg, loading: submitting, onPressed: _submit),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: EavesSpacing.lg,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: EavesSpacing.sm,
              children: <Widget>[
                EavesText('Hoje, $today', variant: EavesTextVariant.bodyStrong, tone: EavesTextTone.brand),
                const EavesText(
                  'Esse aqui é o seu espaço seguro',
                  variant: EavesTextVariant.headline,
                  tone: EavesTextTone.inkStrong,
                ),
                const EavesText.caption('Respire fundo. Não há julgamentos aqui, apenas você e seus sentimentos.'),
              ],
            ),
            EavesCard(
              variant: EavesCardVariant.tinted,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: EavesSpacing.sm,
                children: <Widget>[
                  const EavesText(
                    'Como está seu clima interior?',
                    variant: EavesTextVariant.titleSmall,
                    tone: EavesTextTone.inkStrong,
                  ),
                  switch (emotions) {
                    AsyncData(:final value) => Wrap(
                      spacing: EavesSpacing.sm,
                      runSpacing: EavesSpacing.sm,
                      children: <Widget>[
                        for (final emotion in value)
                          EavesChip.choice(
                            label: emotion.name.toUpperCase(),
                            selected: emotion.id == _emotionId,
                            onPressed: () => setState(() {
                              _emotionId = emotion.id;
                              _showEmotionError = false;
                            }),
                          ),
                      ],
                    ),
                    AsyncError(:final error) => EavesEmptyState.error(
                      message: failureMessageOf(error) ?? 'Não foi possível carregar as emoções.',
                      onRetry: () => ref.invalidate(emotionsProvider),
                    ),
                    _ => const EavesLoading(),
                  },
                  if (_showEmotionError)
                    const EavesText(
                      'Uma emoção deve ser escolhida',
                      variant: EavesTextVariant.caption,
                      tone: EavesTextTone.error,
                    ),
                ],
              ),
            ),
            const EavesCard(
              variant: EavesCardVariant.tinted,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: EavesSpacing.sm,
                children: <Widget>[
                  Row(
                    spacing: EavesSpacing.xs,
                    children: <Widget>[
                      EavesIcon(Icons.lightbulb_outline, size: EavesIconSize.sm, tone: EavesTextTone.brand),
                      EavesText('Ponto de Partida', variant: EavesTextVariant.bodyStrong, tone: EavesTextTone.brand),
                    ],
                  ),
                  EavesText(
                    '"O que pesou no seu peito hoje e o que você gostaria de gentilmente deixar ir embora agora?"',
                    tone: EavesTextTone.brand,
                  ),
                ],
              ),
            ),
            EavesTextArea(
              controller: _content,
              autofocus: true,
              semanticLabel: 'Seu desabafo',
              hint:
                  'Escreva sem filtros nem regras. Solte seus pensamentos, conte sobre o seu dia ou '
                  'simplesmente desabafe o que está aí dentro...',
              validator: (value) => value == null || value.trim().isEmpty ? 'Esse campo é obrigatório' : null,
            ),
          ],
        ),
      ),
    );
  }
}
