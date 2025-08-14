class PaymentAndBranchModel {
  final List<PayMethod> payMethod;
  final List<PayBranch> branch;

  PaymentAndBranchModel({
    required this.payMethod,
    required this.branch,
  });

  factory PaymentAndBranchModel.fromJson(Map<String, dynamic> json) {
    return PaymentAndBranchModel(
      payMethod: (json['payMethod'] as List).map((item) => PayMethod.fromJson(item)).toList(),
      branch: (json['branch'] as List).map((item) => PayBranch.fromJson(item)).toList(),
    );
  }
}

class PayMethod {
  final int id;
  final String name;

  PayMethod({
    required this.id,
    required this.name,
  });

  factory PayMethod.fromJson(Map<String, dynamic> json) {
    return PayMethod(
      id: json['id'],
      name: json['name'] ?? '_',
    );
  }
}

class PayBranch {
  final int id;
  final String? name;

  PayBranch({
    required this.id,
    this.name,
  });

  factory PayBranch.fromJson(Map<String, dynamic> json) {
    return PayBranch(
      id: json['id'],
      name: json['name'],
    );
  }
}
