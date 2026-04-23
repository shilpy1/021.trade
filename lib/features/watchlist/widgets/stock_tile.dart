import 'package:flutter/material.dart';
import 'package:untitled3/features/watchlist/models/stock.dart';

class StockTile extends StatelessWidget {
  const StockTile({
    required this.stock,
    required this.indexLabel,
    super.key,
  });

  final Stock stock;
  final String indexLabel;

  @override
  Widget build(BuildContext context) {
    final Color trendColor =
        stock.isPositive ? const Color(0xFF11C58E) : const Color(0xFFFF6F6F);
    final String signedChange =
        '${stock.isPositive ? '+' : ''}${stock.dayChange.toStringAsFixed(2)}';
    final String signedPercentage =
        '${stock.isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%';

    return Card(
      key: ValueKey<String>(stock.symbol),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: <Widget>[
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFF222A40),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                indexLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFD6DEF4),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    stock.symbol,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    stock.companyName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  'Rs ${stock.lastPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$signedChange ($signedPercentage)',
                  style: TextStyle(
                    color: trendColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            const Icon(Icons.drag_handle_rounded, color: Color(0xFF6E7895)),
          ],
        ),
      ),
    );
  }
}
