import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_join_page.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  final bool isCompared;
  final VoidCallback onCompareTap;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.isCompared,
    required this.onCompareTap,
  });

  String get joinButtonText {
    if (product.mobileJoinYn == 'Y') {
      return '모바일로 가입하기';
    }

    if (product.internetJoinYn == 'Y') {
      return 'PC/인터넷 가입 안내';
    }

    if (product.branchJoinYn == 'Y') {
      return '영업점 가입 안내';
    }

    return '가입 불가';
  }

  String get joinGuideText {
    if (product.mobileJoinYn == 'Y') {
      return '이 상품은 모바일 앱에서 가입할 수 있습니다.\n'
          '웹 QR을 통해 앱으로 이동한 것과 같은 흐름으로 가입 화면을 확인할 수 있습니다.';
    }

    if (product.internetJoinYn == 'Y') {
      return '이 상품은 모바일 앱 가입이 지원되지 않습니다.\n'
          'PC 웹 또는 인터넷뱅킹에서 가입해 주세요.';
    }

    if (product.branchJoinYn == 'Y') {
      return '이 상품은 영업점에서 가입 가능한 상품입니다.\n'
          '가까운 영업점 방문을 통해 가입을 진행해 주세요.';
    }

    return '현재 이 상품은 가입 가능한 채널이 없습니다.';
  }

  void handleJoinButton(BuildContext context) {
    if (product.mobileJoinYn == 'Y') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return ProductJoinPage(
              productNo: product.productNo.toString(),
              lastUri: Uri.parse(
                'bnkapp://product/join?product_no=${product.productNo}',
              ),
              onBackHome: () {
                Navigator.pop(context);
              },
            );
          },
        ),
      );
      return;
    }

    if (product.internetJoinYn == 'Y') {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('PC/인터넷 가입 안내'),
            content: Text(
              '${product.productName}\n\n'
                  '이 상품은 모바일 앱 가입이 지원되지 않습니다.\n'
                  'PC 웹 또는 인터넷뱅킹에서 가입해 주세요.',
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
      return;
    }

    if (product.branchJoinYn == 'Y') {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('영업점 가입 안내'),
            content: Text(
              '${product.productName}\n\n'
                  '이 상품은 영업점에서 가입 가능한 상품입니다.\n'
                  '가까운 영업점 방문을 통해 가입을 진행해 주세요.',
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
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('가입 불가'),
          content: Text(
            '${product.productName}\n\n'
                '현재 이 상품은 가입 가능한 채널이 없습니다.',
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
  }

  Color get guideBoxColor {
    if (product.mobileJoinYn == 'Y') {
      return const Color(0xfffff1f1);
    }

    return const Color(0xfffffbeb);
  }

  Color get guideBorderColor {
    if (product.mobileJoinYn == 'Y') {
      return const Color(0xffffd6d8);
    }

    return const Color(0xffffe8a3);
  }

  Color get guideTextColor {
    if (product.mobileJoinYn == 'Y') {
      return const Color(0xffb81218);
    }

    return const Color(0xff8a5a00);
  }

  @override
  Widget build(BuildContext context) {
    final bool joinAvailable = product.mobileJoinYn == 'Y' ||
        product.internetJoinYn == 'Y' ||
        product.branchJoinYn == 'Y';

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text('상품 상세'),
        backgroundColor: const Color(0xffd71920),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _TopCard(product: product),
          const SizedBox(height: 14),

          _InfoCard(
            title: '상품 기본 정보',
            children: [
              _InfoRow(label: '상품명', value: product.productName),
              _InfoRow(label: '상품구분', value: product.productTypeName),
              _InfoRow(
                label: '최저금리',
                value: '연 ${product.minInterestRate.toStringAsFixed(1)}%',
              ),
              _InfoRow(
                label: '최고금리',
                value: '연 ${product.maxInterestRate.toStringAsFixed(1)}%',
                highlight: true,
              ),
              _InfoRow(
                label: '판매상태',
                value: product.productStatus == 'SALE'
                    ? '판매중'
                    : product.productStatus,
              ),
            ],
          ),
          const SizedBox(height: 14),

          _InfoCard(
            title: '가입 방법',
            children: [
              _InfoRow(
                label: '영업점',
                value: product.branchJoinYn == 'Y' ? '가능' : '불가',
              ),
              _InfoRow(
                label: '인터넷',
                value: product.internetJoinYn == 'Y' ? '가능' : '불가',
              ),
              _InfoRow(
                label: '모바일',
                value: product.mobileJoinYn == 'Y' ? '가능' : '불가',
                highlight: product.mobileJoinYn == 'Y',
              ),
            ],
          ),
          const SizedBox(height: 14),

          _InfoCard(
            title: '상품 설명',
            children: [
              Text(
                product.description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.7,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: guideBoxColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: guideBorderColor),
            ),
            child: Text(
              joinGuideText,
              style: TextStyle(
                color: guideTextColor,
                fontSize: 13,
                height: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 22),

          SafeArea(
            top: false,
            minimum: const EdgeInsets.only(bottom: 18),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCompareTap,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xff111111),
                      side: BorderSide(
                        color: isCompared
                            ? const Color(0xffd71920)
                            : const Color(0xff111111),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(
                      isCompared ? '비교함 제거' : '비교함 담기',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    onPressed: joinAvailable
                        ? () {
                      handleJoinButton(context);
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffd71920),
                      disabledBackgroundColor: const Color(0xffaaaaaa),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(
                      joinButtonText,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopCard extends StatelessWidget {
  final Product product;

  const _TopCard({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff111111),
            Color(0xffd71920),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22d71920),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Badge(text: product.productTypeName),
              const SizedBox(width: 8),
              if (product.isMobileJoinAvailable)
                const _Badge(text: '모바일 가입 가능'),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            product.productName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            product.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;

  const _Badge({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white54),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InfoCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffeeeeee)),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _InfoRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: highlight ? const Color(0xffd71920) : Colors.black87,
                fontSize: 14,
                fontWeight: highlight ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}