import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/core/theme/app_theme.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_bloc.dart';
import 'package:untitled3/features/watchlist/bloc/watchlist_event.dart';
import 'package:untitled3/features/watchlist/data/sample_watchlist.dart';
import 'package:untitled3/features/watchlist/view/watchlist_page.dart';

class TradingWatchlistApp extends StatelessWidget {
  const TradingWatchlistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WatchlistBloc>(
      create: (_) => WatchlistBloc()..add(FetchWatchList(sampleWatchlist)),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: '021 Trade Watchlist',
        theme: AppTheme.dark(),
        home: const WatchlistPage(),
      ),
    );
  }
}
