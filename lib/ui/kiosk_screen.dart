import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../domain/kiosk.dart';
import '../l10n/app_localizations.dart';
import 'links.dart';

/// Shows a page of the kiosk: [onFailed] is called when it cannot be
/// loaded.
typedef KioskPageBuilder = Widget Function(
  Uri address, {
  required VoidCallback onFailed,
});

Widget _webPage(Uri address, {required VoidCallback onFailed}) =>
    _WebPage(address: address, onFailed: onFailed);

/// Replaced in tests, which load nothing.
KioskPageBuilder buildKioskPage = _webPage;

/// The kiosk, shown inside the app.
///
/// This file is the one place where the app reaches the network, and it
/// reaches one site only: the pages of the kiosk, which carry nothing of
/// hers. A provisional exception to rules 1 and 4 of CLAUDE.md, to be
/// removed before the stores (docs/DECISIONS.md, decision 186).
class KioskScreen extends StatefulWidget {
  const KioskScreen({super.key, required this.address});

  final Uri address;

  @override
  State<KioskScreen> createState() => _KioskScreenState();
}

class _KioskScreenState extends State<KioskScreen> {
  bool _failed = false;
  int _attempt = 0;

  void _onFailed() {
    if (mounted) {
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.kioskTitle)),
      body: SafeArea(
        child: _failed
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cloud_off_outlined,
                        size: 40,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.kioskOffline,
                        key: const ValueKey('kiosk-offline'),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        key: const ValueKey('kiosk-retry'),
                        onPressed: () => setState(() {
                          _failed = false;
                          _attempt++;
                        }),
                        child: Text(l10n.openFailedRetry),
                      ),
                    ],
                  ),
                ),
              )
            : KeyedSubtree(
                key: ValueKey(_attempt),
                child: buildKioskPage(widget.address, onFailed: _onFailed),
              ),
      ),
    );
  }
}

/// The web view of the system, held to the kiosk: no script runs, and an
/// article she taps opens in the browser of the phone, never here.
class _WebPage extends StatefulWidget {
  const _WebPage({required this.address, required this.onFailed});

  final Uri address;
  final VoidCallback onFailed;

  @override
  State<_WebPage> createState() => _WebPageState();
}

class _WebPageState extends State<_WebPage> {
  late final WebViewController _controller;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.disabled)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final target = Uri.tryParse(request.url);
            if (target != null && isKioskPage(target)) {
              return NavigationDecision.navigate;
            }
            if (target != null && target.scheme == 'https') {
              openLink(target);
            }
            return NavigationDecision.prevent;
          },
          onPageFinished: (_) {
            if (mounted) {
              setState(() => _loading = false);
            }
          },
          onWebResourceError: (error) {
            // A picture that fails is not the page failing.
            if (error.isForMainFrame ?? true) {
              widget.onFailed();
            }
          },
          onHttpError: (error) {
            if (error.request?.uri == widget.address) {
              widget.onFailed();
            }
          },
        ),
      );
    // Only ever a page of the kiosk, whatever the caller passes.
    if (isKioskPage(widget.address)) {
      _controller.loadRequest(widget.address);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onFailed());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (_loading)
          const PositionedDirectional(
            top: 0,
            start: 0,
            end: 0,
            child: LinearProgressIndicator(),
          ),
      ],
    );
  }
}
