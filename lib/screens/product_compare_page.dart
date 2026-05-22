import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductComparePage extends StatelessWidget {
  final List<Product> compareProducts;

  const ProductComparePage({
    super.key,
    required this.compareProducts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text('상품 비교'),
        backgroundColor: const Color(0xffd71920),
        foregroundColor: Colors.white,
      ),
      body: compareProducts.isEmpty
          ? const Center(
        child: Text(
          '비교할 상품이 없습니다.',
          style: TextStyle(
            color: Colors.black54,
            fontSize: 15,
          ),
        ),
      )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeaderCard(compareProducts: compareProducts),
          const SizedBox(height: 16),

          _SelectedProductSummary(compareProducts: compareProducts),
          const SizedBox(height: 14),

          _CompareSection(
            title: '최고금리',
            description: '가장 높은 최고금리 상품을 BEST로 표시합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: '연 ${product.maxInterestRate.toStringAsFixed(1)}%',
                score: product.maxInterestRate,
              );
            }).toList(),
            highlightBest: true,
            higherIsBetter: true,
          ),

          _CompareSection(
            title: '최저금리',
            description: '상품별 기본 금리를 비교합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: '연 ${product.minInterestRate.toStringAsFixed(1)}%',
                score: product.minInterestRate,
              );
            }).toList(),
            highlightBest: true,
            higherIsBetter: true,
          ),

          _CompareSection(
            title: '가입 방법',
            description: '모바일, 인터넷, 영업점 가입 가능 여부를 비교합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: _joinMethodText(product),
              );
            }).toList(),
          ),

          _CompareSection(
            title: '모바일 가입',
            description: '앱에서 바로 가입 가능한 상품인지 확인합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: product.mobileJoinYn == 'Y' ? '가능' : '불가',
                isPositive: product.mobileJoinYn == 'Y',
              );
            }).toList(),
          ),

          _CompareSection(
            title: '상품 구분',
            description: '예금/적금 상품 유형을 비교합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: product.productTypeName,
              );
            }).toList(),
          ),

          _CompareSection(
            title: '상품 설명',
            description: '상품별 핵심 설명을 비교합니다.',
            rows: compareProducts.map((product) {
              return CompareRowData(
                productName: product.productName,
                value: product.description,
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xfffff1f1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xffffd6d8),
              ),
            ),
            child: const Text(
              '※ 본 비교 화면은 모바일 앱 시연용 프로토타입입니다.\n'
                  '※ 실제 상품 가입 조건과 우대금리는 은행 공식 안내를 기준으로 확인해야 합니다.',
              style: TextStyle(
                color: Color(0xffb81218),
                fontSize: 13,
                height: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  static String _joinMethodText(Product product) {
    List<String> methods = [];

    if (product.mobileJoinYn == 'Y') {
      methods.add('모바일');
    }

    if (product.internetJoinYn == 'Y') {
      methods.add('인터넷');
    }

    if (product.branchJoinYn == 'Y') {
      methods.add('영업점');
    }

    if (methods.isEmpty) {
      return '가입 방법 없음';
    }

    return '${methods.join(' / ')} 가능';
  }
}

class _HeaderCard extends StatelessWidget {
  final List<Product> compareProducts;

  const _HeaderCard({
    required this.compareProducts,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff111111),
            Color(0xffd71920),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '선택 상품 비교 결과',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${compareProducts.length}개 상품의 금리와 가입 조건을 비교합니다.',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectedProductSummary extends StatelessWidget {
  final List<Product> compareProducts;

  const _SelectedProductSummary({
    required this.compareProducts,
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
          const Text(
            '선택한 상품',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          ...List.generate(compareProducts.length, (index) {
            final product = compareProducts[index];

            return Container(
              margin: EdgeInsets.only(
                bottom: index == compareProducts.length - 1 ? 0 : 8,
              ),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xfffafafa),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xffeeeeee)),
              ),
              child: Row(
                children: [
                  _NumberBadge(number: index + 1),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      product.productName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xfffff1f1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      product.productTypeName,
                      style: const TextStyle(
                        color: Color(0xffd71920),
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CompareSection extends StatelessWidget {
  final String title;
  final String description;
  final List<CompareRowData> rows;
  final bool highlightBest;
  final bool higherIsBetter;

  const _CompareSection({
    required this.title,
    required this.description,
    required this.rows,
    this.highlightBest = false,
    this.higherIsBetter = true,
  });

  @override
  Widget build(BuildContext context) {
    final double? bestScore = _getBestScore();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
          Row(
            children: [
              const Icon(
                Icons.compare_arrows,
                size: 20,
                color: Color(0xffd71920),
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff111111),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: Colors.black45,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),

          ...List.generate(rows.length, (index) {
            final row = rows[index];

            final bool isBest = highlightBest &&
                row.score != null &&
                bestScore != null &&
                row.score == bestScore;

            return _CompareRow(
              index: index,
              row: row,
              isBest: isBest,
            );
          }),
        ],
      ),
    );
  }

  double? _getBestScore() {
    List<double> scores = rows
        .where((row) => row.score != null)
        .map((row) => row.score!)
        .toList();

    if (scores.isEmpty) {
      return null;
    }

    scores.sort();

    if (higherIsBetter) {
      return scores.last;
    }

    return scores.first;
  }
}

class _CompareRow extends StatelessWidget {
  final int index;
  final CompareRowData row;
  final bool isBest;

  const _CompareRow({
    required this.index,
    required this.row,
    required this.isBest,
  });

  @override
  Widget build(BuildContext context) {
    final bool positive = row.isPositive || isBest;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: isBest ? const Color(0xfffff1f1) : const Color(0xfffafafa),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: isBest ? const Color(0xffd71920) : const Color(0xffeeeeee),
          width: isBest ? 1.3 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NumberBadge(number: index + 1),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.productName,
                  style: const TextStyle(
                    color: Color(0xff111111),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  row.value,
                  style: TextStyle(
                    color: positive ? const Color(0xffd71920) : Colors.black87,
                    fontSize: isBest ? 17 : 14,
                    height: 1.45,
                    fontWeight: positive ? FontWeight.w900 : FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          if (isBest)
            Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: const Color(0xffd71920),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'BEST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NumberBadge extends StatelessWidget {
  final int number;

  const _NumberBadge({
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 27,
      height: 27,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color(0xff111111),
        shape: BoxShape.circle,
      ),
      child: Text(
        '$number',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class CompareRowData {
  final String productName;
  final String value;
  final double? score;
  final bool isPositive;

  const CompareRowData({
    required this.productName,
    required this.value,
    this.score,
    this.isPositive = false,
  });
}