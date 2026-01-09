// YOUR CODE
import 'package:final_exam/models/restaurant_comments.dart';
import 'package:flutter/material.dart';

class CommentForm extends StatefulWidget {
  const CommentForm({super.key, required this.onCreate});
  final void Function(RestaurantComments comment) onCreate;

  @override
  State<CommentForm> createState() => _CommentFormState();
}

class _CommentFormState extends State<CommentForm> {
  String feedback = '';
  int stars = 0;
  final feedbackController = TextEditingController();
  List<int> starRating = [0, 1, 2, 3, 4, 5];
  // void onTitleChanged(String newValue) {
  //   setState(() {
  //     titleValue = _titleController.text;
  //     amountValue = double.tryParse(_amountController.text) ?? 0;
  //   });
  // }

  void onTitleChanged(String newValue) {
    setState(() {
      feedback = feedbackController.text;
    });
  }

  void onCreate() {
    final newComment = RestaurantComments(feedback: feedback, stars: stars);

    widget.onCreate(newComment);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            onChanged: onTitleChanged,
            controller: feedbackController,
            decoration: InputDecoration(label: Text("Feedback")),
            maxLength: 50,
          ),

          DropdownButton<int>(
            value: stars,
            items: starRating
                .map(
                  (c) => DropdownMenuItem(value: c, child: Text(c.toString())),
                )
                .toList(),
            onChanged: (value) {
              setState(() => stars = value!);
            },
          ),
          ElevatedButton(onPressed: onCreate, child: Text("Create")),
        ],
      ),
    );
  }
}
