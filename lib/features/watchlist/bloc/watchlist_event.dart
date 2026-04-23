import 'package:equatable/equatable.dart';
import 'package:untitled3/features/watchlist/models/stock.dart';

abstract class WatchlistEvent extends Equatable {

  @override
  List<Object> get props => [];
}

 class FetchWatchList extends WatchlistEvent {
   FetchWatchList(this.stocks);

  final List<Stock> stocks;

  @override
  List<Object> get props => <Object>[stocks];
}

 class WatchlistReordered extends WatchlistEvent {
   WatchlistReordered({
    required this.oldIndex,
    required this.newIndex,
  });

  final int oldIndex;
  final int newIndex;

  @override
  List<Object> get props => <Object>[oldIndex, newIndex];
}
