import 'package:btg_funds_app/features/funds/domain/domain.dart';

class FundsRepositoryImpl implements FundsRepository {
  final FundsDatasource datasource;

  FundsRepositoryImpl({required this.datasource});

  @override
  Future<List<Fund>> getFunds() async {
    return await datasource.getFunds();
  }
}
