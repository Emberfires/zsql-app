import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ReusableWebView extends StatefulWidget {
  final String url;
  final String? title;
  final TDNavBar? appBar;
  final bool showAppBar;
  final bool showLoading;
  final TDLoadingSize loadingSize;
  final JavaScriptMode javaScriptMode;
  final NavigationDelegate? navigationDelegate;
  final VoidCallback? onBack;
  final bool showMoreButton;

  const ReusableWebView({
    super.key,
    required this.url,
    this.title,
    this.appBar,
    this.showAppBar = true,
    this.showLoading = true,
    this.loadingSize = TDLoadingSize.large,
    this.javaScriptMode = JavaScriptMode.unrestricted,
    this.navigationDelegate,
    this.onBack,
    this.showMoreButton = true,
  });

  @override
  State<ReusableWebView> createState() => _ReusableWebViewState();
}

class _ReusableWebViewState extends State<ReusableWebView> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _isLocalAssetHtml = false;
  String _currentUrl = '';

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.url;
    _controller = WebViewController()
      ..setJavaScriptMode(widget.javaScriptMode)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        widget.navigationDelegate ??
            NavigationDelegate(
              onPageStarted: (String url) {
                if (widget.showLoading) {
                  setState(() {
                    _isLoading = true;
                    _currentUrl = url;
                  });
                }
              },
              onPageFinished: (String url) {
                if (widget.showLoading) {
                  setState(() {
                    _isLoading = false;
                    _currentUrl = url;
                  });
                }
              },
              onWebResourceError: (WebResourceError error) {
                if (widget.showLoading) {
                  setState(() {
                    _isLoading = false;
                  });
                }
                // 处理缓存错误，尝试重新加载
                if (error.errorCode == -400 || // ERR_CACHE_MISS
                    error.errorCode == -1) {
                  // ERROR_UNKNOWN
                  _controller.reload();
                }
              },
              onNavigationRequest: (NavigationRequest request) {
                setState(() {
                  _currentUrl = request.url;
                });
                return NavigationDecision.navigate;
              },
            ),
      );
    _loadUrl();
  }

  Future<void> _loadUrl() async {
    _isLocalAssetHtml =
        widget.url.startsWith('file://') && widget.url.endsWith('.html');
    try {
      if (_isLocalAssetHtml) {
        final String assetPath = widget.url.replaceFirst(
          'file:///android_asset/flutter_assets/',
          '',
        );
        final String htmlContent = await rootBundle.loadString(assetPath);
        await _controller.loadHtmlString(htmlContent, baseUrl: 'about:blank');
      } else {
        await _controller.loadRequest(Uri.parse(widget.url));
      }
    } catch (e) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        if (_isLocalAssetHtml) {
          try {
            final String assetPath = widget.url.replaceFirst(
              'file:///android_asset/flutter_assets/',
              '',
            );
            final String htmlContent = await rootBundle.loadString(assetPath);
            await _controller.loadHtmlString(
              htmlContent,
              baseUrl: 'about:blank',
            );
          } catch (_) {
            await _controller.loadRequest(Uri.parse(widget.url));
          }
        } else {
          await _controller.loadRequest(Uri.parse(widget.url));
        }
      }
    }
  }

  WebViewController get controller => _controller;

  String _getDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host;
    } catch (e) {
      return url;
    }
  }

  void _showMoreMenu() {
    final domain = _getDomain(_currentUrl);
    final providerText = _isLocalAssetHtml ? '智拾清澜App' : domain;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(top: 12, bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Text(
                    '此页面由 $providerText 提供',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // 刷新网页
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                          await _controller.reload();
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.refresh,
                                size: 24,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '刷新',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // 复制链接
                      if (!_isLocalAssetHtml)
                        InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            await Clipboard.setData(
                              ClipboardData(text: _currentUrl),
                            );
                            if (context.mounted) {
                              TDToast.showText('链接已复制', context: context);
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.link,
                                  size: 24,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                '复制链接',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      // 浏览器打开
                      if (!_isLocalAssetHtml)
                        InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            final uri = Uri.parse(_currentUrl);
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(
                                uri,
                                mode: LaunchMode.externalApplication,
                              );
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.open_in_browser,
                                  size: 24,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                '浏览器打开',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (widget.showLoading && _isLoading)
          Center(child: TDLoading(size: widget.loadingSize)),
      ],
    );

    if (widget.showAppBar) {
      return Scaffold(
        appBar:
            widget.appBar ??
            TDNavBar(
              title: widget.title ?? '',
              centerTitle: true,
              onBack: widget.onBack ?? () => Navigator.of(context).pop(),
              rightBarItems: widget.showMoreButton
                  ? [
                      TDNavBarItem(
                        iconWidget: const Icon(
                          Icons.more_horiz,
                          color: Colors.black87,
                          size: 24,
                        ),
                        action: _showMoreMenu,
                      ),
                    ]
                  : null,
            ),
        body: content,
      );
    }

    return content;
  }
}
