import 'restaurant_type.dart';
import 'restaurant_comments.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  List<RestaurantComments> comments = [];
 
  Restaurant({required this.name, required this.address, required this.type, });
}
