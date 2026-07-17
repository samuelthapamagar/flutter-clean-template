import 'package:injectable/injectable.dart';

abstract class PortfolioRemoteDataSource {}

// Dummy data until the new production endpoints are ready.
@LazySingleton(as: PortfolioRemoteDataSource)
class PortfolioRemoteDataSourceImpl implements PortfolioRemoteDataSource {}
