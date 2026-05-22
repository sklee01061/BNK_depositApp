import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isSelected;
  final VoidCallback onDetailTap;
  final VoidCallback onCompareTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.isSelected,
    required this.onDetailTap,
    required this.onCompareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isSelected ? const Color(0xffd71920) : const Color(0xffeeeeee),
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Badge(text: product.productTypeName, dark: true),
              const SizedBox(width: 8),
              if (product.isMobileJoinAvailable)
                const _Badge(text: '모바일 가입 가능', dark: false),
            ],
          ),
          const SizedBox(height: 14),

          Text(
            product.productName,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              color: Color(0xff111111),
            ),
          ),
          const SizedBox(height: 8),

          Text(
            product.description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _RateBox(
                  label: '최저금리',
                  rate: product.minInterestRate,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _RateBox(
                  label: '최고금리',
                  rate: product.maxInterestRate,
                  highlight: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onDetailTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffd71920),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    '상세보기',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onCompareTap,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xff111111),
                    side: const BorderSide(color: Color(0xff111111)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isSelected ? '비교함 제거' : '비교함 담기',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final bool dark;

  const _Badge({
    required this.text,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: dark ? const Color(0xff111111) : const Color(0xfffff1f1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: dark ? Colors.white : const Color(0xffd71920),
        ),
      ),
    );
  }
}

class _RateBox extends StatelessWidget {
  final String label;
  final double rate;
  final bool highlight;

  const _RateBox({
    required this.label,
    required this.rate,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xfffafafa),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffeeeeee)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black45,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${rate.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: highlight ? const Color(0xffd71920) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}