class CardModel {
  final String cardNumber;
  final double balance;
  final List<TransactionModel> history;

  CardModel({
    required this.cardNumber,
    required this.balance,
    required this.history,
  });
}

class TransactionModel {
  final DateTime date;
  final String station;
  final double fare; // Changed from amount to fare as per new mock data

  TransactionModel({
    required this.date,
    required this.station,
    required this.fare,
  });
}
