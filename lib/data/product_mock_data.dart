import '../models/product.dart';

class ProductMockData {
  static const List<Product> products = [
    Product(
      productNo: 1,
      productName: 'BNK 마이비밀 파킹통장',
      productType: 'DEPOSIT',
      productStatus: 'SALE',
      minInterestRate: 2.0,
      maxInterestRate: 3.5,
      mobileJoinYn: 'N',
      internetJoinYn: 'Y',
      branchJoinYn: 'Y',
      description: '입출금이 자유로운 모바일 전용 파킹통장입니다.',
    ),
    Product(
      productNo: 2,
      productName: 'BNK 청년도약 복리적금',
      productType: 'SAVINGS',
      productStatus: 'SALE',
      minInterestRate: 4.5,
      maxInterestRate: 6.0,
      mobileJoinYn: 'Y',
      internetJoinYn: 'Y',
      branchJoinYn: 'Y',
      description: '청년 고객을 위한 고금리 복리 적금 상품입니다.',
    ),
    Product(
      productNo: 3,
      productName: 'BNK 주거래 우대 정기예금',
      productType: 'DEPOSIT',
      productStatus: 'SALE',
      minInterestRate: 3.2,
      maxInterestRate: 3.8,
      mobileJoinYn: 'Y',
      internetJoinYn: 'Y',
      branchJoinYn: 'Y',
      description: '주거래 고객에게 우대금리를 제공하는 정기예금 상품입니다.',
    ),
    Product(
      productNo: 4,
      productName: 'Only One 주거래 법인적금',
      productType: 'SAVINGS',
      productStatus: 'SALE',
      minInterestRate: 2.0,
      maxInterestRate: 4.2,
      mobileJoinYn: 'Y',
      internetJoinYn: 'Y',
      branchJoinYn: 'Y',
      description: '주거래 고객을 위한 적금 상품입니다.',
    ),
    Product(
      productNo: 5,
      productName: '저탄소 실천 적금',
      productType: 'SAVINGS',
      productStatus: 'SALE',
      minInterestRate: 2.1,
      maxInterestRate: 2.6,
      mobileJoinYn: 'Y',
      internetJoinYn: 'Y',
      branchJoinYn: 'Y',
      description: '친환경 생활 실천 고객에게 적합한 적금 상품입니다.',
    ),
    Product(
      productNo: 6,
      productName: '더(The) 특판 정기예금',
      productType: 'DEPOSIT',
      productStatus: 'SALE',
      minInterestRate: 2.2,
      maxInterestRate: 3.2,
      mobileJoinYn: 'Y',
      internetJoinYn: 'Y',
      branchJoinYn: 'N',
      description: '특판 조건으로 가입 가능한 정기예금 상품입니다.',
    ),
  ];

  static Product? findByProductNo(String productNo) {
    final int? no = int.tryParse(productNo);

    if (no == null) {
      return null;
    }

    for (Product product in products) {
      if (product.productNo == no) {
        return product;
      }
    }

    return null;
  }

  static String getProductName(String productNo) {
    Product? product = findByProductNo(productNo);

    if (product == null) {
      return 'BNK 예적금 상품';
    }

    return product.productName;
  }

  static List<Product> searchProducts(String keyword) {
    if (keyword.trim().isEmpty) {
      return products;
    }

    return products.where((product) {
      return product.productName.contains(keyword) ||
          product.productTypeName.contains(keyword) ||
          product.description.contains(keyword);
    }).toList();
  }

  static List<Product> recommendProducts() {
    List<Product> copiedProducts = List.from(products);

    copiedProducts.sort((a, b) {
      int scoreA = _getRecommendScore(a);
      int scoreB = _getRecommendScore(b);

      return scoreB - scoreA;
    });

    return copiedProducts;
  }

  static int _getRecommendScore(Product product) {
    int score = 0;

    // 시연용 추천 조건
    // 20대 개인 고객이 모바일 상품과 청년/우대 상품을 선호한다고 가정
    if (product.productName.contains('청년')) {
      score += 50;
    }

    if (product.productName.contains('우대')) {
      score += 30;
    }

    if (product.productName.contains('주거래')) {
      score += 20;
    }

    if (product.mobileJoinYn == 'Y') {
      score += 15;
    }

    if (product.maxInterestRate >= 4.0) {
      score += 20;
    }

    return score;
  }
}