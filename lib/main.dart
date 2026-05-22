import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

import 'screens/home_page.dart';
import 'screens/product_join_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AppLinks _appLinks = AppLinks();

  StreamSubscription<Uri>? _linkSubscription;

  Uri? _lastUri;
  String? _productNo;

  @override
  void initState() {
    super.initState();

    // 앱이 이미 실행 중일 때 딥링크를 받는 부분
    _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
      _handleDeepLink(uri);
    });

    // 앱이 꺼져 있다가 딥링크로 처음 실행될 때 받는 부분
    _checkInitialLink();
  }

  Future<void> _checkInitialLink() async {
    final Uri? uri = await _appLinks.getInitialLink();

    if (uri != null) {
      _handleDeepLink(uri);
    }
  }

  void _handleDeepLink(Uri uri) {
    setState(() {
      _lastUri = uri;
      _productNo = uri.queryParameters['product_no'];
    });
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BNK 모바일 앱',
      debugShowCheckedModeBanner: false,
      home: _productNo == null
          ? HomePage(lastUri: _lastUri)
          : ProductJoinPage(
        productNo: _productNo!,
        lastUri: _lastUri,
        onBackHome: () {
          setState(() {
            _productNo = null;
            _lastUri = null;
          });
        },
      ),
    );
  }
}