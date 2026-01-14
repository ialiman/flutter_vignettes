import 'package:flutter/material.dart';

import 'package:shared/ui/placeholder/placeholder_card_tall.dart';

class ProductInfoContent extends StatelessWidget {
  @override
  Widget build(context) {
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20),
      child: ListView.builder(
        itemCount: 20,
        itemBuilder: (content, index) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: PlaceholderCardTall(height: 160, color: Color(0xFFFFCC80), backgroundColor: Color(0xFFFFE0B2)),
          );
        },
      ),
    );
  }
}
