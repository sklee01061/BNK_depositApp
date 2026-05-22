import 'package:flutter/material.dart';

import 'product_list_page.dart';

class HomePage extends StatelessWidget {
  final Uri? lastUri;

  const HomePage({
    super.key,
    required this.lastUri,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BNK 모바일 앱'),
        backgroundColor: const Color(0xffd71920),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xffeeeeee)),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'BNK',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                '모바일 앱 홈',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),

              const Text(
                '웹에서 모바일 상품 QR을 스캔하면\n상품 가입 화면으로 이동합니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const ProductListPage();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffd71920),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    '예금/적금 상품 보기',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xfffff1f1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '현재는 Mock 데이터 기반 시연용 앱입니다.\n추후 Spring REST API로 실제 DB 상품을 조회합니다.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xffd71920),
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
              ),

              if (lastUri != null) ...[
                const SizedBox(height: 16),
                Text(
                  '마지막 링크: $lastUri',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black45,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      backgroundColor: const Color(0xfff5f5f5),
    );
  }
}