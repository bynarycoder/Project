import 'package:flutter_test/flutter_test.dart';
import 'package:naira_demo/core/utils/currency_formatter.dart';
import 'package:naira_demo/features/wallet/data/datasources/wallet_local_datasource.dart';
import 'package:naira_demo/features/wallet/data/repositories/wallet_repository_impl.dart';
import 'package:naira_demo/features/wallet/domain/usecases/send_money_usecase.dart';

void main() {
  test('money parser accepts two decimals and rejects invalid inputs', () {
    expect(parseNairaToKobo('1,234.50'), 123450);
    expect(parseNairaToKobo('0.01'), 1);
    expect(parseNairaToKobo('-5'), isNull);
    expect(parseNairaToKobo('10.999'), isNull);
  });
  test('debit changes balance once and records transaction', () {
    final source = WalletLocalDataSource();
    final repo = WalletRepositoryImpl(source);
    final before = repo.getWallet();
    final tx = SendMoneyUseCase(repo)(name: 'Ada', phone: '08012345678', amountKobo: 50000, narration: '', destination: 'To Bank');
    expect(repo.getWallet().balanceKobo, before.balanceKobo - 50000);
    expect(repo.getWallet().transactions.first.reference, tx.reference);
    expect(before.transactions.length, 2); // snapshot is immutable
  });
  test('invalid phone and insufficient balance do not debit', () {
    final repo = WalletRepositoryImpl(WalletLocalDataSource());
    final send = SendMoneyUseCase(repo);
    final initial = repo.getWallet().balanceKobo;
    expect(() => send(name: 'Ada', phone: '123', amountKobo: 100, narration: '', destination: 'To Bank'), throwsFormatException);
    expect(() => send(name: 'Ada', phone: '08012345678', amountKobo: initial + 1, narration: '', destination: 'To Bank'), throwsStateError);
    expect(repo.getWallet().balanceKobo, initial);
  });
}
