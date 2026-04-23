import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_bloc.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_event.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_state.dart';
import 'package:untitled3/features/watchlist/models/stock.dart';
import 'package:untitled3/features/watchlist/widgets/stock_tile.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('021 Trade - Watchlist'),
      ),
      body: _watchListView(context: context),
    );
  }

  Widget _watchListView({required BuildContext context}) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Hold and drag to reorder your stocks',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            _watchListWidget(context: context),
          ],
        ),
      ),
    );
  }

  Widget _watchListWidget({required BuildContext context}) {
    return Expanded(
      child: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (BuildContext context, WatchlistState state) {
          return ReorderableListView.builder(
            itemCount: state.stocks.length,
            scrollDirection: Axis.vertical,
            buildDefaultDragHandles: false,
            proxyDecorator: (
              Widget child,
              int index,
              Animation<double> animation,
            ) {
              return Material(
                color: Colors.transparent,
                child: AnimatedBuilder(
                  animation: animation,
                  builder: (BuildContext context, Widget? child) {
                    final double scale = Tween<double>(
                      begin: 1,
                      end: 1.02,
                    ).animate(animation).value;
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: child,
                ),
              );
            },
            itemBuilder: (BuildContext context, int index) {
              final Stock stock = state.stocks[index];
              return _stockWidget(
                context: context,
                stock: stock,
                index: index,
              );
            },
            onReorder: (int oldIndex, int newIndex) {
              context.read<WatchlistBloc>().add(
                    WatchlistReordered(
                      oldIndex: oldIndex,
                      newIndex: newIndex,
                    ),
                  );
            },
          );
        },
      ),
    );
  }

  Widget _stockWidget({
    required BuildContext context,
    required Stock stock,
    required int index,
  }) {
    return ReorderableDelayedDragStartListener(
      key: ValueKey<String>(stock.symbol),
      index: index,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: StockTile(
          stock: stock,
          indexLabel: '${index + 1}',
        ),
      ),
    );
  }
}
