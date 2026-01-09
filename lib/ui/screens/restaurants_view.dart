import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  List<Restaurant> khmerRes = [];

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value!;
                  });
                },
              ),
              Text("Show only Khmer Restaurants"),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurants.length,
              itemBuilder: (context, index) {
                return RestaurantTiles(restaurant: widget.restaurants[index]);
              },
            ),
          ),
        ],
      ), // YOUR CODE
    );
  }
}

class RestaurantTiles extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantTiles({super.key, required this.restaurant});

  // @override
  // Widget build(BuildContext context) {
  //   return 
  //       Container(
  //         padding: EdgeInsets.all(10),
  //         margin: EdgeInsets.all(10),
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(10),
  //           color: Colors.grey.shade200,
  //         ),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(restaurant.name),
  //             SizedBox(height: 10),
  //             Row(
  //               children: [
  //                 StarsChip(restaurantStars: restaurant.comments.length),
  //                 SizedBox(width: 10),
  //                 TypeChip(restaurantType: restaurant.type),
  //               ],
  //             ),
  //           ],
  //         ),
  //       );
  //     }
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: (){
        Navigator.push(context,
      MaterialPageRoute(builder: (context) =>  CommentView(restaurant: restaurant))
      );
      },
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(restaurant.name),
                SizedBox(height: 20,),
                Row(
                  children: [
                    StarsChip(restaurantStars: restaurant.comments.length),
                  SizedBox(width: 10),
                  TypeChip(restaurantType: restaurant.type),
                  ],
                )
              ],
            ),
          ),
          ),
      ),
    );
  }
    
  
}
