import 'package:flutter/material.dart';

enum PropertyType { kvartira, hovli, ofis, dacha }

class Review {
    final String userName;
    final String comment;
    final double rating;
    final DateTime date;

    Review({
          required this.userName,
          required this.comment,
          required this.rating,
          required this.date,
    });
}

class Property {
    final String id;
    final String ownerId;
    final String title;
    final String description;
    final String location;
    final double price;
    final List<String> imageUrls;
    final PropertyType type;
    final int rooms;
    final double area;
    final double latitude;
    final double longitude;
    final List<String> amenities;
    final List<Review> reviews;
    final DateTime createdAt;
    bool isFavorite;
    bool isAvailable;
    final String utilitiesInfo;
    final String conditions;

    Property({
          required this.id,
          required this.ownerId,
          required this.title,
          required this.description,
          required this.location,
          required this.price,
          required this.imageUrls,
          required this.type,
          required this.rooms,
          required this.area,
          required this.latitude,
          required this.longitude,
          required this.createdAt,
          this.amenities = const [],
          this.reviews = const [],
          this.isFavorite = false,
          this.isAvailable = true,
          this.utilitiesInfo = "Ijarachi tomonidan (gaz, svet, suv)",
          this.conditions = "Uyda hayvonlar saqlash taqiqlanadi.",
    });

    String get typeString {
          switch (type) {
            case PropertyType.kvartira: return "Kvartira";
            case PropertyType.hovli: return "Hovli";
            case PropertyType.ofis: return "Ofis";
            case PropertyType.dacha: return "Dacha";
          }
    }

    String get imageUrl => imageUrls.isNotEmpty ? imageUrls[0] : "";
    String get formattedPrice => "\$${price.toInt()}";
}
