import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/profile/presentation/providers/profile_providers.dart';
import 'package:eaves/features/profile/presentation/widgets/profile_menu_section.dart';
import 'package:eaves/features/profile/presentation/widgets/profile_summary_card.dart';

/// "Dados do perfil": resumo da conta e menu de opções.
class ProfileMenuScreen extends ConsumerWidget {
  /// Cria a tela.
  const ProfileMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    listenAction<void>(ref, signOutControllerProvider, context);
    final profile = ref.watch(profileProvider);
    final signingOut = ref.watch(signOutControllerProvider).isLoading;

    return EavesScaffold(
      title: 'Dados do perfil',
      scrollable: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: EavesSpacing.xl,
        children: <Widget>[
          switch (profile) {
            AsyncData(:final value) => ProfileSummaryCard(profile: value),
            AsyncError(:final error) => EavesEmptyState.error(
              message: failureMessageOf(error) ?? 'Não foi possível carregar o perfil.',
              onRetry: () => ref.invalidate(profileProvider),
            ),
            _ => const EavesLoading(),
          },
          ProfileMenuSection(
            title: 'Minha conta',
            items: <Widget>[
              EavesListTile(
                icon: Icons.perm_identity,
                title: 'Dados pessoais',
                subtitle: 'Nome, telefone e documento',
                onPressed: () => context.push(AppRoutes.profileEdit),
              ),
              EavesListTile(
                icon: Icons.lock_reset,
                title: 'Segurança e Senha',
                subtitle: 'Alteração de senha',
                onPressed: () => context.push(AppRoutes.profileChangePassword),
              ),
            ],
          ),
          const ProfileMenuSection(
            title: 'Preferências do App',
            items: <Widget>[
              EavesListTile(
                icon: Icons.notifications_active_outlined,
                title: 'Notificações Push',
                subtitle: 'Em breve: lembretes e novas funcionalidades',
                onPressed: null,
              ),
            ],
          ),
          ProfileMenuSection(
            title: 'Suporte & Sobre',
            items: <Widget>[
              const EavesListTile(
                icon: Icons.contact_support_outlined,
                title: 'Central de Ajuda & FAQ',
                subtitle: 'Em breve',
                onPressed: null,
              ),
              EavesListTile(
                icon: Icons.policy_outlined,
                title: 'Termos & Política de Privacidade',
                onPressed: () => context.push(AppRoutes.legalTerms),
              ),
            ],
          ),
          EavesButton(
            label: 'Sair do App',
            variant: EavesButtonVariant.danger,
            leadingIcon: Icons.exit_to_app,
            loading: signingOut,
            onPressed: () => ref.read(signOutControllerProvider.notifier).signOut(),
          ),
        ],
      ),
    );
  }
}
