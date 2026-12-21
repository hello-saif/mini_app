import 'package:rxdart/rxdart.dart';

abstract class RxResponseInt<T> {
  RxResponseInt({required this.empty, required this.dataFetcher});

  T empty;
  BehaviorSubject<T> dataFetcher;

  ValueStream<T> get stream => dataFetcher.stream;

  T handleSuccessWithReturn(T data) {
    dataFetcher.sink.add(data);
    return data;
  }

  dynamic handleErrorWithReturn(dynamic error);

  void dispose() => dataFetcher.close();
}
