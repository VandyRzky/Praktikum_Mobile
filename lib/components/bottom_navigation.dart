

import 'package:flutter/material.dart';

class ChildNavigation extends StatelessWidget{
  final IconData icon;
  final String label;

  const ChildNavigation({
    Key? key,
    required this.icon,
    required this.label
}) : super (key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
          children: [
            Icon(icon),
            Text(label, style:
              TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500
              ),)
          ],
        ),
      );
  }
}

class BottomNavigation extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ChildNavigation(icon: Icons.home_filled, label: "Beranda"),
          ChildNavigation(icon: Icons.account_balance_wallet, label: "Pesanan"),
          ChildNavigation(icon: Icons.manage_accounts, label: "Akun")
        ],
      ),
    );
  }


}