import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_event.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_state.dart';
import 'package:untitled3/features/watchlist/models/stock.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistState()) {
    on<FetchWatchList>(_onFetchWatchList);
    on<WatchlistReordered>(_onReordered);
  }

  void _onFetchWatchList(
    FetchWatchList event,
    Emitter<WatchlistState> emit,
  ) {
    emit(state.copyWith(stocks: List<Stock>.of(event.stocks)));
  }

  void _onReordered(
    WatchlistReordered event,
    Emitter<WatchlistState> emit,
  ) {
    if (event.oldIndex < 0 || event.oldIndex >= state.stocks.length) {
      return;
    }

    final List<Stock> updated = List<Stock>.of(
      state.stocks,
      growable: true,
    );
    var targetIndex = event.newIndex;
    if (event.oldIndex < targetIndex) {
      targetIndex -= 1;
    }
    if (targetIndex < 0 || targetIndex > updated.length) {
      return;
    }

    final Stock movedStock = updated.removeAt(event.oldIndex);
    updated.insert(targetIndex, movedStock);

    emit(state.copyWith(stocks: List<Stock>.of(updated)));
  }
}
