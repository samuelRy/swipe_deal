import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../state/app_state.dart';
import '../theme/brand.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const _shareText =
      'My SwipeDeal signal is 68/100. I\u2019m tracking verified digital assets across SaaS, gaming and creator tools.';

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      backgroundColor: context.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dashboard', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: context.ink)),
                          const SizedBox(height: 6),
                          Text('Your acquisition signal at a glance.', style: TextStyle(fontSize: 14, color: context.ink.withValues(alpha:0.55))),
                        ],
                      ),
                    ),
                    Semantics(
                      label: 'Share your SwipeDeal signal',
                      button: true,
                      child: InkWell(
                        onTap: () => Share.share(_shareText),
                        customBorder: const CircleBorder(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: context.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: context.ink.withValues(alpha:0.08)),
                          ),
                          child: Icon(Icons.ios_share, color: context.ink),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.5,
                  children: const [
                    _MetricCard(title: 'Saved deals', value: '12', footnote: '+3 this week', tint: Brand.coral),
                    _MetricCard(title: 'Active matches', value: '4', footnote: '2 need a reply', tint: Brand.indigo),
                    _MetricCard(title: 'Avg. quality', value: '86', footnote: 'Top 18% of buyers', tint: Brand.mint),
                    _MetricCard(title: 'Thesis signal', value: '68', footnote: 'Strong matchmaker', tint: Brand.indigo),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: context.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: context.ink.withValues(alpha:0.07)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Market pulse', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink)),
                                const SizedBox(height: 4),
                                Text('Your best-fit categories this week', style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.5))),
                              ],
                            ),
                          ),
                          Container(
                            height: 26,
                            padding: const EdgeInsets.symmetric(horizontal: 9),
                            decoration: BoxDecoration(color: Brand.mint.withValues(alpha:0.11), borderRadius: BorderRadius.circular(999)),
                            alignment: Alignment.center,
                            child: const Text('LIVE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1, color: Brand.mint)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const _DashboardBar(label: 'SaaS', value: '72%', progress: 0.72, tint: Brand.indigo),
                      const SizedBox(height: 14),
                      const _DashboardBar(label: 'FinTech', value: '61%', progress: 0.61, tint: Brand.coral),
                      const SizedBox(height: 14),
                      const _DashboardBar(label: 'Creator tools', value: '44%', progress: 0.44, tint: Brand.mint),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: context.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: context.ink.withValues(alpha:0.07)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Recent activity', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink)),
                          const Spacer(),
                          Text('This week', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:0.4))),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const _ActivityRow(icon: Icons.favorite, title: 'Arcade Atlas saved', detail: '4 days ago', tint: Brand.coral),
                      const SizedBox(height: 14),
                      const _ActivityRow(icon: Icons.chat_bubble, title: 'New match with LedgerLoop', detail: '8 min ago', tint: Brand.indigo),
                      const SizedBox(height: 14),
                      const _ActivityRow(icon: Icons.verified_user, title: 'Proof Pack verified', detail: 'Yesterday', tint: Brand.mint),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: context.surface, borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(color: Brand.indigo.withValues(alpha:0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.nightlight_round, size: 18, color: Brand.indigo),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dark mode', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.ink)),
                            const SizedBox(height: 3),
                            Text('A calmer view for late-night deal hunting.', style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.5))),
                          ],
                        ),
                      ),
                      Switch(
                        value: appState.isDarkModeEnabled,
                        activeThumbColor: Brand.indigo,
                        onChanged: (v) => appState.setDarkMode(v),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.title, required this.value, required this.footnote, required this.tint});
  final String title;
  final String value;
  final String footnote;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.ink.withValues(alpha:0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:0.55))),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: tint)),
          const SizedBox(height: 4),
          Text(
            footnote,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:0.42)),
          ),
        ],
      ),
    );
  }
}

class _DashboardBar extends StatelessWidget {
  const _DashboardBar({required this.label, required this.value, required this.progress, required this.tint});
  final String label;
  final String value;
  final double progress;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.ink)),
            const Spacer(),
            Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: tint)),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: tint.withValues(alpha:0.12),
            valueColor: AlwaysStoppedAnimation(tint),
          ),
        ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.icon, required this.title, required this.detail, required this.tint});
  final IconData icon;
  final String title;
  final String detail;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: tint.withValues(alpha:0.11), shape: BoxShape.circle),
          child: Icon(icon, size: 15, color: tint),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.ink)),
              const SizedBox(height: 3),
              Text(detail, style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.45))),
            ],
          ),
        ),
        Icon(Icons.chevron_right, size: 16, color: context.ink.withValues(alpha:0.25)),
      ],
    );
  }
}
