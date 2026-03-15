import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:btg_funds_app/features/funds/domain/domain.dart';
import '../data.dart';

class FundsDatasourceImpl implements FundsDatasource {
  @override
  Future<List<Fund>> getFunds() async {
    try {
      final response = await rootBundle.loadString(FundsApi.getFunds);

      final List data = jsonDecode(response);

      return data.map((json) => FundMapper.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Error loading funds');
    }
  }
}
