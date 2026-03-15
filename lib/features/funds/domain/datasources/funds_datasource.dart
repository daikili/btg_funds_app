import 'package:btg_funds_app/features/funds/domain/entities/fund.dart';

abstract class FundsDatasource {
  Future<List<Fund>> getFunds();
}
