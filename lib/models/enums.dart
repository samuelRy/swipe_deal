import 'package:flutter/material.dart';
import '../theme/brand.dart';

enum SwipeDirection { skip, like, superLike }

enum SavedSortOption {
  recent('Most recent', Icons.schedule),
  lowestPrice('Lowest price', Icons.arrow_downward),
  quality('Quality score', Icons.auto_awesome);

  const SavedSortOption(this.label, this.icon);
  final String label;
  final IconData icon;
}

enum DealCategory {
  all('For you', Icons.auto_awesome),
  saas('SaaS', Icons.grid_view_rounded),
  mobile('Mobile apps', Icons.phone_iphone),
  games('Games', Icons.sports_esports),
  devtools('DevTools', Icons.handyman);

  const DealCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

enum BudgetRange {
  all('Any budget'),
  under5k('Under \$5k'),
  fiveTo20k('\$5k–\$20k'),
  twentyTo100k('\$20k–\$100k'),
  hundredTo1m('\$100k–\$1M'),
  over1m('\$1M+');

  const BudgetRange(this.label);
  final String label;

  bool contains(int price) {
    switch (this) {
      case BudgetRange.all:
        return price >= 0;
      case BudgetRange.under5k:
        return price < 5000;
      case BudgetRange.fiveTo20k:
        return price >= 5000 && price < 20000;
      case BudgetRange.twentyTo100k:
        return price >= 20000 && price < 100000;
      case BudgetRange.hundredTo1m:
        return price >= 100000 && price < 1000000;
      case BudgetRange.over1m:
        return price >= 1000000;
    }
  }
}

enum ListingType {
  saas('SaaS', Icons.grid_view_rounded),
  mobile('Mobile app', Icons.phone_iphone),
  game('Game', Icons.sports_esports),
  software('Software', Icons.desktop_windows),
  startup('Startup', Icons.trending_up);

  const ListingType(this.label, this.icon);
  final String label;
  final IconData icon;
}

enum DealArtStyle {
  ledger(Icons.bar_chart_rounded),
  arcade(Icons.sports_esports),
  flow(Icons.call_split_rounded),
  orbit(Icons.hub_rounded),
  canvas(Icons.brush_rounded);

  const DealArtStyle(this.icon);
  final IconData icon;

  List<Color> get colors {
    switch (this) {
      case DealArtStyle.ledger:
        return [const Color.fromRGBO(38, 41, 89, 1), Brand.indigo];
      case DealArtStyle.arcade:
        return [const Color.fromRGBO(242, 77, 77, 1), Brand.coral];
      case DealArtStyle.flow:
        return [const Color.fromRGBO(8, 115, 120, 1), Brand.mint];
      case DealArtStyle.orbit:
        return [
          const Color.fromRGBO(240, 120, 46, 1),
          const Color.fromRGBO(227, 51, 64, 1)
        ];
      case DealArtStyle.canvas:
        return [
          const Color.fromRGBO(43, 31, 71, 1),
          const Color.fromRGBO(140, 64, 184, 1)
        ];
    }
  }
}
