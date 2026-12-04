import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit(initializerName: 'init')
void configureDependencies() => getIt.init();

@lazySingleton
class CounterService {
  int value = 0;

  int next() => ++value;
}
