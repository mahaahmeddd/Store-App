import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: const Color(0xff3669C9),
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.house),
          activeIcon: Icon(FontAwesomeIcons.house, color: Color(0xff3669C9)),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.cartShopping),
          activeIcon: Icon(
            FontAwesomeIcons.cartShopping,
            color: Color(0xff3669C9),
          ),
          label: "Cart",
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.user),
          activeIcon: Icon(FontAwesomeIcons.user, color: Color(0xff3669C9)),
          label: "Account",
        ),
      ],
    );
  }
}
