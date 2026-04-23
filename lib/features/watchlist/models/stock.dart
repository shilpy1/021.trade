import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  const Stock({
    required this.symbol,
    required this.companyName,
    required this.lastPrice,
    required this.dayChange,
    required this.changePercent,
  });

  final String symbol;
  final String companyName;
  final double lastPrice;
  final double dayChange;
  final double changePercent;

  bool get isPositive => dayChange >= 0;

  @override
  List<Object> get props => <Object>[
        symbol,
        companyName,
        lastPrice,
        dayChange,
        changePercent,
      ];
}
