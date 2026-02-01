//basic implementation of any usecase

abstract class UseCase<Type, Params> {
  Future<Type> call({Params params});
}
