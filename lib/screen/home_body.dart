
import 'package:flutter/material.dart';

class HomeFavoriteMenu extends StatelessWidget{
  final String label;

  const HomeFavoriteMenu({
    Key? key,
    required this.label
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(8)),
        ),
        Positioned(
          top: 5,
          left: 5,
            child:Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black38
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(color: Colors.white),
              ),
            ),
          )
        )
      ],
    );
  }
}


class HomeBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(10)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Text("Wisata Favorit", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
              HomeFavoriteMenu(label: "#1"),
              HomeFavoriteMenu(label: "#2"),
              HomeFavoriteMenu(label: "#3"),
            ],
          ),
        ),
        SizedBox(height: 10,),
        Text("Disarankan untuk anda...", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
        SizedBox(height: 5,),
        GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: List.generate(6, (index) {
            return Container(
              decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(8)),

            );
          }),
        ),
      ],
    );
  }
}
