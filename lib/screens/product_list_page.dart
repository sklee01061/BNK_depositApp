import 'package:flutter/material.dart';

import '../data/product_mock_data.dart';
import '../models/product.dart';
import '../widgets/compare_bottom_bar.dart';
import '../widgets/product_card.dart';
import 'product_compare_page.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController _searchController = TextEditingController();

  List<Product> _products = ProductMockData.products;
  final List<Product> _compareProducts = [];

  bool _recommendMode = false;
  bool _headerOpened = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchProducts() {
    final String keyword = _searchController.text;

    setState(() {
      _recommendMode = false;
      _products = ProductMockData.searchProducts(keyword);
    });
  }

  void _showRecommendProducts() {
    setState(() {
      _recommendMode = true;
      _searchController.clear();
      _products = ProductMockData.recommendProducts();
    });
  }

  void _showAllProducts() {
    setState(() {
      _recommendMode = false;
      _searchController.clear();
      _products = ProductMockData.products;
    });
  }

  void _toggleCompare(Product product) {
    final bool exists = _compareProducts.any(
          (item) => item.productNo == product.productNo,
    );

    setState(() {
      if (exists) {
        _compareProducts.removeWhere(
              (item) => item.productNo == product.productNo,
        );
        return;
      }

      if (_compareProducts.length >= 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('상품 비교는 최대 3개까지 가능합니다.'),
          ),
        );
        return;
      }

      _compareProducts.add(product);
    });
  }

  void _goDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ProductDetailPage(
            product: product,
            onCompareTap: () {
              _toggleCompare(product);
            },
            isCompared: _compareProducts.any(
                  (item) => item.productNo == product.productNo,
            ),
          );
        },
      ),
    );
  }

  void _goCompare() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ProductComparePage(
            compareProducts: List.from(_compareProducts),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text('BNK 예금/적금 상품'),
        backgroundColor: const Color(0xffd71920),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _HeaderArea(
            recommendMode: _recommendMode,
            opened: _headerOpened,
            onToggleOpen: () {
              setState(() {
                _headerOpened = !_headerOpened;
              });
            },
            onRecommendTap: _showRecommendProducts,
            onAllTap: _showAllProducts,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      _searchProducts();
                    },
                    decoration: InputDecoration(
                      hintText: '상품명, 예금, 적금 검색',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xffdddddd),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xffdddddd),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xffd71920),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _searchProducts,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff111111),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      '검색',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Row(
              children: [
                Text(
                  _recommendMode ? '맞춤 추천 상품' : '판매중인 상품',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_products.length}개',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: _products.isEmpty
                ? const Center(
              child: Text(
                '조회된 상품이 없습니다.',
                style: TextStyle(color: Colors.black54),
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.fromLTRB(
                16,
                0,
                16,
                _compareProducts.isEmpty ? 16 : 190,
              ),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];

                final bool isSelected = _compareProducts.any(
                      (item) => item.productNo == product.productNo,
                );

                return ProductCard(
                  product: product,
                  isSelected: isSelected,
                  onDetailTap: () {
                    _goDetail(product);
                  },
                  onCompareTap: () {
                    _toggleCompare(product);
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomSheet: CompareBottomBar(
        compareProducts: _compareProducts,
        onCompareTap: _goCompare,
        onClearTap: () {
          setState(() {
            _compareProducts.clear();
          });
        },
        onRemoveTap: (product) {
          setState(() {
            _compareProducts.removeWhere(
                  (item) => item.productNo == product.productNo,
            );
          });
        },
      ),
    );
  }
}

class _HeaderArea extends StatelessWidget {
  final bool recommendMode;
  final bool opened;
  final VoidCallback onToggleOpen;
  final VoidCallback onRecommendTap;
  final VoidCallback onAllTap;

  const _HeaderArea({
    required this.recommendMode,
    required this.opened,
    required this.onToggleOpen,
    required this.onRecommendTap,
    required this.onAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      padding: const EdgeInsets.all(18),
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
          InkWell(
            onTap: onToggleOpen,
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'BNK 예금/적금 상품',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Icon(
                  opened
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.white,
                  size: 28,
                ),
              ],
            ),
          ),

          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                const Text(
                  '비회원도 상품을 조회하고 비교할 수 있습니다.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),

                Row(
                  children: [
                    Expanded(
                      child: _HeaderButton(
                        text: '맞춤 추천',
                        selected: recommendMode,
                        onTap: onRecommendTap,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _HeaderButton(
                        text: '전체 상품',
                        selected: !recommendMode,
                        onTap: onAllTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            crossFadeState:
            opened ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 180),
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _HeaderButton({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (selected) {
      return ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xffd71920),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
      );
    }

    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0x22ffffff),
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}