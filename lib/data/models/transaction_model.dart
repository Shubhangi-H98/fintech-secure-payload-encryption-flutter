class TransactionModel {
  final String status;
  final String transactionId;
  final String message;
  final int statusCode;

  const TransactionModel({
    required this.status,
    required this.transactionId,
    required this.message,
    required this.statusCode,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      status: json['status'] as String? ?? 'UNKNOWN',
      transactionId: json['txId'] as String? ?? '',
      message: json['message'] as String? ?? '',
      statusCode: json['statusCode'] as int? ?? 200,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'txId': transactionId,
      'message': message,
      'statusCode': statusCode,
    };
  }
}