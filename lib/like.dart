import 'package:flutter/material.dart';
import 'package:routes/second_screen.dart';

class LikeScreen extends StatefulWidget {
  LikeScreen({
    super.key,
  });

  @override
  State<LikeScreen> createState() => _LikeScreenState();
}

class _LikeScreenState extends State<LikeScreen> {
  bool isLiked = false;
  TextEditingController textController = TextEditingController();
  dynamic result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(result.toString())
          // result == true ? Text("Hi") : Text("bye"),
          ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: TextField(
              controller: textController,
            ),
          ),
          Center(
            child: InkWell(
              onTap: () {
                // isLiked = !isLiked;
                print("the value is :$isLiked ");

                if (isLiked == true) {
                  isLiked = false;
                } else {
                  isLiked = true;
                }
                setState(() {});
              },
              child: Icon(
                Icons.favorite_sharp,
                color: isLiked == false ? Colors.grey : Colors.red,
                size: 200,
              ),
            ),
          ),
          ElevatedButton(
              onPressed: () async {
                //الطريقة الاولى
                // Navigator.of(context).push(
                //   MaterialPageRoute<void>(
                //     builder: (context) =>
                //         const SecondScreen(), //هنا نحط اسم الصفحة الثانية
                //   ),
                // );

                //الطريقة الثانية
                result = await Navigator.pushNamed(context, '/second',
                    arguments: textController.text) as dynamic;
              },
              child: Text("التالي"))
        ],
      ),
    );
  }
}
