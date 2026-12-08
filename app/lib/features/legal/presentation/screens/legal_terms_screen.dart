import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:pdfrx/pdfrx.dart';

/// Termo de consentimento (TCLE) em PDF, igual em todas as plataformas.
class LegalTermsScreen extends StatelessWidget {
  /// Cria a tela.
  const LegalTermsScreen({super.key});

  /// Caminho do documento nos assets.
  static const String documentAsset = 'assets/documents/termo_consentimento_tdics.pdf';

  @override
  Widget build(BuildContext context) {
    return EavesScaffold(
      title: 'Termos e Política de Privacidade',
      padded: false,
      scrollable: false,
      body: PdfViewer.asset(
        documentAsset,
        params: PdfViewerParams(
          loadingBannerBuilder: (context, bytesDownloaded, totalBytes) => const EavesLoading(),
          errorBannerBuilder: (context, error, stackTrace, documentRef) =>
              const EavesEmptyState(message: 'Não foi possível abrir o documento.', icon: Icons.error_outline),
        ),
      ),
    );
  }
}
