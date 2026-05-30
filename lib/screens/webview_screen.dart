import 'package:flutter/material.dart';
import '../widgets/webview_widget.dart';

class WebViewScreen extends StatelessWidget {
  final String url;
  final String title;

  const WebViewScreen({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ReusableWebView(
      url: url,
      title: title,
    );
  }
}
