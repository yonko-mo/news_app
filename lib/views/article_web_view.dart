import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleWebView extends StatefulWidget {
  const ArticleWebView({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  State<ArticleWebView> createState() => _ArticleWebViewState();
}

class _ArticleWebViewState extends State<ArticleWebView> {
  WebViewController? _controller;
  bool _isLoading = true;

  bool get _supportsWebView {
    if (kIsWeb) {
      return true;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return true;
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return false;
    }
  }

  @override
  void initState() {
    super.initState();
    if (!_supportsWebView) {
      _isLoading = false;
      return;
    }

    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (_) {
                if (!mounted) {
                  return;
                }
                setState(() {
                  _isLoading = true;
                });
              },
              onPageFinished: (_) {
                if (!mounted) {
                  return;
                }
                setState(() {
                  _isLoading = false;
                });
              },
              onWebResourceError: (_) {
                if (!mounted) {
                  return;
                }
                setState(() {
                  _isLoading = false;
                });
              },
            ),
          )
          ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title, maxLines: 1)),
      body: _supportsWebView
          ? Stack(
              children: [
                WebViewWidget(controller: _controller!),
                if (_isLoading) const Center(child: CircularProgressIndicator()),
              ],
            )
          : const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'In-app WebView is not supported on this platform.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
    );
  }
}
