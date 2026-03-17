class BaseLocator {
  BaseLocator._();

  static final BaseLocator _instance = BaseLocator._();
  static BaseLocator get instance => _instance;

  final Map<Type, dynamic> _singletonInstances = {};
  final Map<Type, Function> _factories = {};
  final Map<Type, Function> _paramFactories = {};

  void registerSingleton<T>(T instance) {
    _singletonInstances[T] = instance;
  }

  void registerLazySingleton<T>(T Function() factory) {
    _factories[T] = () {
      if (!_singletonInstances.containsKey(T)) {
        _singletonInstances[T] = factory();
      }
      return _singletonInstances[T];
    };
  }

  void registerFactory<T>(T Function() factory) {
    _factories[T] = factory;
  }

  void registerFactoryParam<T, P1, P2>(T Function(P1, P2) factory) {
    _paramFactories[T] = factory;
  }

  T call<T>({dynamic param1, dynamic param2}) {
    if (_singletonInstances.containsKey(T)) {
      return _singletonInstances[T] as T;
    } else if (_factories.containsKey(T)) {
      return _factories[T]!() as T;
    } else if (_paramFactories.containsKey(T)) {
      return Function.apply(_paramFactories[T]!, [param1, param2]) as T;
    } else {
      throw Exception('Service of type $T is not registered');
    }
  }

  T get<T>() {
    if (_singletonInstances.containsKey(T)) {
      return _singletonInstances[T] as T;
    } else if (_factories.containsKey(T)) {
      return _factories[T]!() as T;
    } else {
      throw Exception('Service of type $T is not registered');
    }
  }

  void reset() {
    _singletonInstances.clear();
    _factories.clear();
    _paramFactories.clear();
  }
}
