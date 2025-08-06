import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatelessWidget {
  final String title;
  final String url;

  WebViewPage({required this.title, required this.url});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Expanded(
          child: WebViewWidget(
            controller: WebViewController()
              ..loadRequest(Uri.parse(url))
              ..setJavaScriptMode(JavaScriptMode.unrestricted),
          ),
        ),
      ],
    );
  }
}
