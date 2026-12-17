import '../entities/transaction_entity.dart';
import '../repositories/wallet_repository.dart';
class SendMoneyUseCase {
  const SendMoneyUseCase(this.repository);
  final WalletRepository repository;
  TransactionEntity call({required String name, required String phone, required int amountKobo, required String narration, required String destination}) {
    if (name.trim().isEmpty) throw const FormatException('Enter the recipient name.');
    if (!RegExp(r'^0[789][01]\d{8}$').hasMatch(phone)) throw const FormatException('Enter a valid 11-digit Nigerian mobile number.');
    if (amountKobo <= 0) throw const FormatException('Enter an amount greater than zero.');
    return repository.sendMoney(name: name.trim(), phone: phone, amountKobo: amountKobo, narration: narration.trim(), destination: destination);
  }
}
