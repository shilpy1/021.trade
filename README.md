# 021 Trade Watchlist Assignment (Flutter + BLoC)

This app shows a stock watchlist.
You can drag items up or down to change their position.

The app is built with Flutter and BLoC.

## What I Built

- Watchlist screen with stock cards
- Vertical drag-and-drop reorder
- Sample stock data
- BLoC for state management
- Clean project structure

## How It Works (Simple Flow)

1. App loads sample stock list.
2. UI shows list using `BlocBuilder`.
3. User drags a stock item.
4. UI sends `WatchlistReordered(oldIndex, newIndex)` event.
5. `WatchlistBloc` updates list order.
6. UI rebuilds with new order.

## Project Structure

```text
lib/
  app.dart
  main.dart
  core/theme/app_theme.dart
  features/watchlist/
    bloc/
      watchlist_bloc.dart
      watchlist_event.dart
      watchlist_state.dart
    data/sample_watchlist.dart
    models/stock.dart
    view/watchlist_page.dart
    widgets/stock_tile.dart
test/
  widget_test.dart
```

## BLoC Parts

### Events

- `FetchWatchList` -> loads initial data
- `WatchlistReordered` -> changes item position

### State

- `WatchlistState` has one main value:
  - `List<Stock> stocks`

### Bloc

`WatchlistBloc`:
- handles fetch event
- handles reorder event
- checks index safety
- emits updated list

## Reorder Logic

When an item is moved down, Flutter gives a shifted index.
So I adjust it with:

- if `oldIndex < newIndex`, then `newIndex = newIndex - 1`

Then:
- remove from old index
- insert at new index

This supports drag in both directions (up and down).

## UI Notes

- Dark theme
- Each tile shows:
  - symbol
  - company name
  - price
  - day change
  - drag icon
- Smooth drag animation while moving item

## Setup

### Requirements

- Flutter SDK

### Install

```bash
flutter pub get
```

### Run

```bash
flutter run
```

### Check code

```bash
flutter analyze
```

### Run tests

```bash
flutter test
```

## Future Improvements

- Save watchlist order locally
- Connect real API/repository
- Add search and sort
- Add more UI tests
