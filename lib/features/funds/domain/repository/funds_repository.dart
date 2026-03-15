import 'package:btg_funds_app/features/funds/domain/entities/fund.dart';

abstract class FundsRepository {
  Future<List<Fund>> getFunds();
}
