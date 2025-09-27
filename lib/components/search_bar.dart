
import 'package:flutter/material.dart';

class SearchBarApp extends StatelessWidget implements PreferredSizeWidget{
  const SearchBarApp({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Container(
      width: double.infinity,
      color: Colors.grey,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(border: Border.all(
                color: Colors.black,
                width: 2
              ), borderRadius: BorderRadius.all(Radius.circular(8))
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.search),
                  SizedBox(width: 3,),
                  Text("Tempat wisata tujuanmu...")
                ],
              ),
            ),
          ),
          SizedBox(width: 10,),
          Icon(Icons.filter_alt, )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}