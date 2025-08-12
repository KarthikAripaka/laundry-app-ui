import 'package:flutter/material.dart';
import 'package:laundry/model/offer_model.dart';

class OffersProvider extends ChangeNotifier {
  final List<OfferModel> _offers = defaultOffers;
  OfferModel? _selected;

  List<OfferModel> get offers => List.unmodifiable(_offers);
  OfferModel? get selectedOffer => _selected;

  void selectOffer(OfferModel offer) {
    _selected = offer;
    notifyListeners();
  }

  void clearSelection() {
    _selected = null;
    notifyListeners();
  }
}
