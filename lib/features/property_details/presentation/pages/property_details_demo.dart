import 'package:flutter/material.dart';
import '../../data/models/property_details_model.dart';
import 'property_details_page.dart';

/// Demo page to showcase PropertyDetailsPage
/// You can navigate to this page from anywhere in the app to test the property details
class PropertyDetailsDemoPage extends StatelessWidget {
  const PropertyDetailsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Using dummy data for demonstration
    final property = PropertyDetailsModel.dummy();

    return PropertyDetailsPage(property: property);
  }
}
