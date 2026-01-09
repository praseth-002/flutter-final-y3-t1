// YOUR CODE
import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comments.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CommentView extends StatefulWidget {
  const CommentView({super.key, required this.restaurant});
  final Restaurant restaurant;

  @override
  State<CommentView> createState() => _CommentViewState();
}

class _CommentViewState extends State<CommentView> {

  void addComment(RestaurantComments newComment) {
    setState(() {
      widget.restaurant.comments.add(newComment);
    });
  }
  void onAddClicked() {
    showModalBottomSheet(
      isScrollControlled: false,
      context: context,
      builder: (c) => Center(child: CommentForm(onCreate: addComment)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(icon: Icon(Icons.add), onPressed: onAddClicked)]
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            color: widget.restaurant.type.color,
            child: Column(
              children: [
                Text(widget.restaurant.name),
                SizedBox(width: 10,),
                Text(widget.restaurant.address),
                SizedBox(width: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StarsChip(restaurantStars: widget.restaurant.comments.length),
                    TypeChip(restaurantType: widget.restaurant.type),
                  ],
                ),
              ],
            ),
          ),
          Expanded(child: ListView.builder(
                  itemCount: widget.restaurant.comments.length,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey.shade300,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(widget.restaurant.comments[index].feedback),
                          SizedBox(width: 10,),
                          Text(widget.restaurant.comments[index].stars.toString()),
                        ],
                      ),
                    );
                  },
                ))
        ],
      ),
    );
  }
}