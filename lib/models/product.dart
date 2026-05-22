class Product {
  final int productNo;
  final String productName;
  final String productType;
  final String productStatus;
  final double minInterestRate;
  final double maxInterestRate;
  final String mobileJoinYn;
  final String internetJoinYn;
  final String branchJoinYn;
  final String description;

  const Product({
    required this.productNo,
    required this.productName,
    required this.productType,
    required this.productStatus,
    required this.minInterestRate,
    required this.maxInterestRate,
    required this.mobileJoinYn,
    required this.internetJoinYn,
    required this.branchJoinYn,
    required this.description,
  });

  String get productTypeName {
    if (productType == 'DEPOSIT') {
      return '예금';
    }

    if (productType == 'SAVINGS') {
      return '적금';
    }

    return productType;
  }

  bool get isMobileJoinAvailable {
    return mobileJoinYn == 'Y';
  }
}