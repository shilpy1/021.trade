import 'package:flutter_test/flutter_test.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_bloc.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_event.dart';
import 'package:untitled3/features/watchlist/data/sample_watchlist.dart';

void main() {
  group('WatchlistBloc reorder', () {
    test('moves stock upward', () async {
      final WatchlistBloc bloc = WatchlistBloc()
        ..add(FetchWatchList(sampleWatchlist));
      await Future<void>.delayed(Duration.zero);

      bloc.add(
        WatchlistReordered(
          oldIndex: 3,
          newIndex: 1,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.stocks[1].symbol, equals('INFY'));
      await bloc.close();
    });

    test('moves stock downward', () async {
      final WatchlistBloc bloc = WatchlistBloc()
        ..add(FetchWatchList(sampleWatchlist));
      await Future<void>.delayed(Duration.zero);

      bloc.add(
        WatchlistReordered(
          oldIndex: 1,
          newIndex: 4,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.stocks[3].symbol, equals('TCS'));
      await bloc.close();
    });
  });
}
