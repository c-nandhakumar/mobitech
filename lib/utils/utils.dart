sealed class Result<T> {}

class Success<T> extends Result {}

class Failure<T> extends Result {}
