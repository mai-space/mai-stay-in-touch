import 'dart:async';

/// Wechselt bei jedem neuen Wert von [source] auf den Stream aus [build]
/// (wie `switchMap`, ohne zusätzliches Paket).
Stream<R> switchMap<T, R>(Stream<T> source, Stream<R> Function(T) build) {
  StreamSubscription<T>? outer;
  StreamSubscription<R>? inner;
  late final StreamController<R> out;
  out = StreamController<R>(
    onListen: () {
      outer = source.listen(
        (v) {
          inner?.cancel();
          inner = build(v).listen(out.add, onError: out.addError);
        },
        onError: out.addError,
      );
    },
    onCancel: () async {
      await inner?.cancel();
      await outer?.cancel();
    },
  );
  return out.stream;
}
