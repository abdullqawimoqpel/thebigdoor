import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';

class ProHomeScreen extends StatefulWidget {
  const ProHomeScreen({super.key});

  @override
  State<ProHomeScreen> createState() => _ProHomeScreenState();
}

class _ProHomeScreenState extends State<ProHomeScreen> {
  late WebViewController _controller;
  bool _isOffline = false;
  bool _isError = false;
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  // متغير للتحكم بحالة التحميل
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initWebViewController();
    _initConnectivity();
  }

  void _initWebViewController() {
    _controller = WebViewController()
    // ✅ 1. تفعيل أقصى سرعة
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)

    // ✅ 2. تحسينات الأداء
      ..setUserAgent('Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 Chrome/91.0.4472.120 Mobile Safari/537.36')

    // ✅ 3. إعدادات إضافية للسرعة
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            if (mounted) {
              setState(() {
                _isLoading = true;
                _isError = false;
              });
            }
          },
          onPageFinished: (String url) {
            if (mounted) {
              setState(() {
                _isLoading = false;
                _isError = false;
              });
            }

            // ✅ 4. حقن كود JavaScript لتعطيل التأثيرات غير الضرورية في الموقع
            _controller.runJavaScript('''
              // تعطيل animations
              document.querySelectorAll('*').forEach(el => {
                el.style.animation = 'none';
                el.style.transition = 'none';
              });
              
              // تعطيل الصور الكبيرة مؤقتاً
              document.querySelectorAll('img').forEach(img => {
                if (img.width > 100) {
                  img.loading = 'lazy';
                }
              });
              
              // تسريع التمرير
              document.body.style.scrollBehavior = 'auto';
            ''');
          },
          onWebResourceError: (WebResourceError error) {
            if (error.description.contains('net::ERR_INTERNET_DISCONNECTED') ||
                error.description.contains('NSURLErrorDomain')) {
              if (mounted) {
                setState(() {
                  _isOffline = true;
                  _isLoading = false;
                });
              }
            } else {
              if (mounted) {
                setState(() {
                  _isError = true;
                  _isLoading = false;
                });
              }
            }
          },
        ),
      )

    // ✅ 5. تحميل الرابط مباشرة بدون تأخير
      ..loadRequest(
        Uri.parse('https://thebigdoor2.com/agent/sales'),
        headers: {
          'Cache-Control': 'max-age=3600', // تخزين مؤقت لمدة ساعة
        },
      );
  }

  Future<void> _initConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    _updateConnectionStatus(connectivityResult);

    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(_updateConnectionStatus);
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      if (mounted) setState(() => _isOffline = true);
    } else {
      if (_isOffline && mounted) {
        setState(() => _isOffline = false);
        _controller.reload();
      }
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ✅ WebView دائماً في الخلفية
          if (!_isOffline)
            WebViewWidget(controller: _controller),

          // ✅ شاشة عدم الاتصال
          if (_isOffline)
            _buildOfflineScreen(),

          // ✅ شاشة الخطأ
          if (_isError && !_isOffline)
            _buildErrorScreen(),

          // ✅ Loader بسيط جداً
          if (_isLoading && !_isOffline)
            _buildSimpleLoader(),
        ],
      ),

      // ✅ AppBar بدون أي تأثيرات
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Container(
          color: const Color(0xFF1E88E5),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '2الباب الكبير',
                      style: GoogleFonts.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh, color: Colors.white, size: 22),
                    onPressed: () {
                      setState(() => _isLoading = true);
                      _controller.reload();
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ✅ لا يوجد FloatingActionButton
      floatingActionButton: null,
    );
  }

  // ✅ أسرع Loader ممكن
  Widget _buildSimpleLoader() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E88E5)),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'جاري التحميل',
              style: GoogleFonts.cairo(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ شاشة عدم الاتصال
  Widget _buildOfflineScreen() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.wifi_off,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'لا يوجد اتصال',
              style: GoogleFonts.cairo(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'تحقق من اتصالك بالإنترنت',
              style: GoogleFonts.cairo(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isOffline = false;
                  _isLoading = true;
                });
                _controller.reload();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E88E5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                minimumSize: const Size(160, 40),
              ),
              child: Text(
                'إعادة المحاولة',
                style: GoogleFonts.cairo(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ شاشة الخطأ
  Widget _buildErrorScreen() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'حدث خطأ في التحميل',
              style: GoogleFonts.cairo(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'حاول مرة أخرى لاحقاً',
              style: GoogleFonts.cairo(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isError = false;
                  _isLoading = true;
                });
                _controller.reload();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E88E5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                minimumSize: const Size(160, 40),
              ),
              child: Text(
                'إعادة المحاولة',
                style: GoogleFonts.cairo(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}