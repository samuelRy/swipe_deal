import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/deal.dart';
import '../state/app_state.dart';
import '../widgets/sheets/deal_detail_sheet.dart';

void openDealDetail(BuildContext context, Deal deal) {
  final appState = context.read<AppState>();
  DealDetailSheet.show(
    context,
    deal: deal,
    isSaved: appState.isSaved(deal),
    onToggleSave: () => appState.toggleSaved(deal),
    onStartOffer: () => appState.showToast('Offer workspace ready'),
  );
}
