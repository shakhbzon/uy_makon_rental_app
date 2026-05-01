import 'package:flutter/material.dart';
import '../models/property.dart';

class PropertyProvider with ChangeNotifier {
    final List<Property> _allProperties = [];
    List<Property> get properties => _allProperties;

    void addProperty(Property property) {
          _allProperties.add(property);
          notifyListeners();
    }
}
