import 'package:flutter/material.dart';

class BookingProvider extends ChangeNotifier {
  DateTime? date;
  TimeOfDay? time;
  String address = '';
  String city = '';
  String state = '';
  String pincode = '';
  String locationType = 'Home';
  String contact = '';
  String note = '';

  void setDate(DateTime d) {
    date = d;
    notifyListeners();
  }

  void setTime(TimeOfDay t) {
    time = t;
    notifyListeners();
  }

  void setAddress(String v) {
    address = v;
    notifyListeners();
  }

  void setCity(String v) {
    city = v;
    notifyListeners();
  }

  void setStateVal(String v) {
    state = v;
    notifyListeners();
  }

  void setPin(String v) {
    pincode = v;
    notifyListeners();
  }

  void setLocationType(String v) {
    locationType = v;
    notifyListeners();
  }

  void setContact(String v) {
    contact = v;
    notifyListeners();
  }

  void setNote(String v) {
    note = v;
    notifyListeners();
  }

  void reset() {
    date = null;
    time = null;
    address = '';
    city = '';
    state = '';
    pincode = '';
    locationType = 'Home';
    contact = '';
    note = '';
    notifyListeners();
  }

  bool validateAll() {
    return date != null && time != null && address.isNotEmpty;
  }
}
