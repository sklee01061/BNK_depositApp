import 'package:flutter/material.dart';

import '../data/product_mock_data.dart';

class ProductJoinPage extends StatelessWidget {
  final String productNo;
  final Uri? lastUri;
  final VoidCallback onBackHome;

  const ProductJoinPage({
    super.key,
    required this.productNo,
    required this.lastUri,
    required this.onBackHome,
  });

  @override
  Widget build(BuildContext context) {
    final String productName = ProductMockData.getProductName(productNo);

    return Scaffold(
      appBar: AppBar(
        title: const Text('모바일 상품 가입'),
        backgroundColor: const Color(0xffd71920),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 360,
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
              const CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xffd71920),
                child: Icon(
                  Icons.qr_code_2,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                '상품 가입 화면으로 이동했습니다',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),

              Text(
                productName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xff111111),
                ),
              ),
              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xfffafafa),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xffeeeeee)),
                ),
                child: Column(
                  children: [
                    const Text(
                      '전달받은 상품 번호',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      productNo,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Color(0xffd71920),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                '이 상품은 모바일 앱에서 가입을 진행할 수 있습니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.black54,
                ),
              ),

              if (lastUri != null) ...[
                const SizedBox(height: 18),
                Text(
                  '받은 링크\n$lastUri',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black45,
                    height: 1.5,
                  ),
                ),
              ],

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('가입 신청'),
                          content: Text(
                            '$productName\n\n가입 신청 기능은 추후 구현 예정입니다.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('확인'),
                            ),
                          ],
                        );
                      },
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
                    '가입 진행하기',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: onBackHome,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xff111111),
                    side: const BorderSide(
                      color: Color(0xff111111),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    '홈으로 돌아가기',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: const Color(0xfff5f5f5),
    );
  }
}