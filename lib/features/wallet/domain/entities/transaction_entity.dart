enum TransactionType { credit, debit }

class TransactionEntity {
  const TransactionEntity({required this.id, required this.reference, required this.date, required this.name, required this.phone, required this.amountKobo, required this.type, this.narration = '', this.destination = ''});
  final String id, reference, name, phone, narration, destination;
  final DateTime date;
  final int amountKobo;
  final TransactionType type;
}
