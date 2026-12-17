import '../../domain/entities/transaction_entity.dart';
/// Data-layer representation; could later add JSON serialization for persistence.
class TransactionModel extends TransactionEntity {
  const TransactionModel({required super.id, required super.reference, required super.date, required super.name, required super.phone, required super.amountKobo, required super.type, super.narration, super.destination});
}
