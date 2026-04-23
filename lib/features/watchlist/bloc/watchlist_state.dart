import 'package:equatable/equatable.dart';
import 'package:untitled3/features/watchlist/models/stock.dart';

final class WatchlistState extends Equatable {
  const WatchlistState({
    this.stocks = const <Stock>[],
  });

  final List<Stock> stocks;

  WatchlistState copyWith({
    List<Stock>? stocks,
  }) {
    return WatchlistState(
      stocks: stocks ?? this.stocks,
    );
  }

  @override
  List<Object> get props => <Object>[stocks];
}
