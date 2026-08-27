import 'package:flutter/material.dart';
import 'utils/my_button.dart';

class MainScreen extends StatelessWidget{
  const MainScreen({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context){
    Size screenSize = MediaQuery.of(context).size;
    Orientation orientation = MediaQuery.of(context).orientation;

   return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: RichText(
          text: const TextSpan(
            text: "Location",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: (){},
            child: Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.only(right: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox.fromSize(
                  child: Image.asset("assets/images/yazid.jpg"),
                ),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints){
          if (constraints.maxWidth <= 600) {
            return MainLaundry();
          } else
          {
            return MainLaundry();
          }
        },
      )
    );
  }
}

class MainLaundry extends StatelessWidget{
  const MainLaundry({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Row(

    );
  }
}