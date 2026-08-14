import 'enums.dart';

class Deal {
  final String id;
  final String name;
  final String tagline;
  final DealCategory category;
  final String sector;
  final String price;
  final String mrr;
  final String growth;
  final String multiple;
  final String proofLabel;
  final int qualityScore;
  final String sellerName;
  final String sellerInitials;
  final DealArtStyle artStyle;
  final int viewers;
  final bool isVerified;
  final DateTime dateAdded;

  const Deal({
    required this.id,
    required this.name,
    required this.tagline,
    required this.category,
    required this.sector,
    required this.price,
    required this.mrr,
    required this.growth,
    required this.multiple,
    required this.proofLabel,
    required this.qualityScore,
    required this.sellerName,
    required this.sellerInitials,
    required this.artStyle,
    required this.viewers,
    required this.isVerified,
    required this.dateAdded,
  });

  /// Parses strings like "$48k" / "$1.2M" into a raw integer amount.
  int get priceValue {
    var normalized = price.toLowerCase().replaceAll('\$', '').replaceAll(',', '');
    final hasM = normalized.endsWith('m');
    final hasK = normalized.endsWith('k');
    final numericPart = normalized.replaceAll(RegExp(r'[km]$'), '');
    final amount = double.tryParse(numericPart) ?? 0;
    if (hasM) return (amount * 1000000).round();
    if (hasK) return (amount * 1000).round();
    return amount.round();
  }

  String get shareText {
    final verification = isVerified ? 'Verified Proof Pack' : 'Founder-listed';
    return 'SwipeDeal — $name\n$tagline\nAsking: $price · MRR: $mrr · Growth: $growth\n$verification · Quality Score: $qualityScore';
  }

  static final List<Deal> samples = [
    Deal(
      id: '00000000-0000-0000-0000-000000000001',
      name: 'LedgerLoop',
      tagline: 'The calm finance OS for freelancers.',
      category: DealCategory.saas,
      sector: 'FinTech',
      price: '\$48k',
      mrr: '\$4.2k',
      growth: '+18%',
      multiple: '3.2×',
      proofLabel: 'Stripe verified',
      qualityScore: 92,
      sellerName: 'Alex Martin',
      sellerInitials: 'AM',
      artStyle: DealArtStyle.ledger,
      viewers: 24,
      isVerified: true,
      dateAdded: DateTime.now().subtract(const Duration(days: 12)),
    ),
    Deal(
      id: '00000000-0000-0000-0000-000000000002',
      name: 'Arcade Atlas',
      tagline: 'A cozy discovery engine for indie games.',
      category: DealCategory.games,
      sector: 'Gaming',
      price: '\$72k',
      mrr: '\$6.8k',
      growth: '+31%',
      multiple: '2.9×',
      proofLabel: 'Revenue verified',
      qualityScore: 88,
      sellerName: 'Studio North',
      sellerInitials: 'SN',
      artStyle: DealArtStyle.arcade,
      viewers: 41,
      isVerified: true,
      dateAdded: DateTime.now().subtract(const Duration(days: 4)),
    ),
    Deal(
      id: '00000000-0000-0000-0000-000000000003',
      name: 'Flowdesk',
      tagline: 'Automations that make small teams feel big.',
      category: DealCategory.devtools,
      sector: 'Productivity',
      price: '\$29k',
      mrr: '\$2.7k',
      growth: '+24%',
      multiple: '2.8×',
      proofLabel: 'Proof Pack ready',
      qualityScore: 86,
      sellerName: 'Nina Okafor',
      sellerInitials: 'NO',
      artStyle: DealArtStyle.flow,
      viewers: 17,
      isVerified: true,
      dateAdded: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Deal(
      id: '00000000-0000-0000-0000-000000000004',
      name: 'Orbit CRM',
      tagline: 'A lightweight CRM for high-trust sales teams.',
      category: DealCategory.saas,
      sector: 'MarTech',
      price: '\$95k',
      mrr: '\$8.1k',
      growth: '+12%',
      multiple: '3.8×',
      proofLabel: 'Analytics connected',
      qualityScore: 81,
      sellerName: 'Theo Laurent',
      sellerInitials: 'TL',
      artStyle: DealArtStyle.orbit,
      viewers: 13,
      isVerified: true,
      dateAdded: DateTime.now().subtract(const Duration(days: 8)),
    ),
    Deal(
      id: '00000000-0000-0000-0000-000000000005',
      name: 'CanvasKit',
      tagline: 'A tiny design tool with a devoted niche.',
      category: DealCategory.mobile,
      sector: 'Creator tools',
      price: '\$18k',
      mrr: '\$1.4k',
      growth: '+42%',
      multiple: '2.6×',
      proofLabel: 'Founder verified',
      qualityScore: 77,
      sellerName: 'Priya Shah',
      sellerInitials: 'PS',
      artStyle: DealArtStyle.canvas,
      viewers: 9,
      isVerified: false,
      dateAdded: DateTime.now().subtract(const Duration(days: 16)),
    ),
  ];
}
