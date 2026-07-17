import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/features/home/data/datasources/portfolio_remote_data_source.dart';
import 'package:flutter_clean_template/features/home/domain/repositories/portfolio_repository.dart';

@LazySingleton(as: PortfolioRepository)
class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioRemoteDataSource remoteDataSource;

  PortfolioRepositoryImpl({required this.remoteDataSource});
}
