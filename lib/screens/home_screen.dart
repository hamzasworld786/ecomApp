import 'package:flutter/material.dart';
import '../widgets/banner_card.dart';
import '../widgets/new_arrival_card.dart';
import '../widgets/popular_item_card.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [Icon(Icons.menu), Icon(Icons.search)],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: BannerCard(
                    text: "50% Off",
                    code: "FSCREATION",
                    imageUrl:
                        "https://media.istockphoto.com/id/2170152794/photo/midsection-of-woman-holding-purse-in-city.jpg?s=2048x2048&w=is&k=20&c=TMxPdIZMPCMeupfdxsjzVLkxQlb4sJ-WL_CujC2dLi4=",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: BannerCard(
                    text: "70% Off",
                    code: "FSCREATION",
                    imageUrl:
                        "https://media.istockphoto.com/id/186678866/photo/low-side-view-of-athletes-running-on-a-track.jpg?s=2048x2048&w=is&k=20&c=DtGfzy8k35Kpc_y_kz_bVw3FXd94Sa0GN37GCRc6vzE=",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "New Arrivals",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text("View All", style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(
                  child: NewArrivalCard(
                    title: "The Marc Jacobs",
                    subtitle: "Traveler Tote",
                    price: "\$195.00",
                    imageUrl:
                        "https://cdn.pixabay.com/photo/2015/11/20/03/53/package-1052370_1280.jpg",
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: NewArrivalCard(
                    title: "Axel Arigato",
                    subtitle: "Clean 90 Triple Sneakers",
                    price: "\$245.00",
                    imageUrl:
                        "https://cdn.pixabay.com/photo/2015/07/05/23/28/shoes-832875_1280.jpg",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Popular",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text("View All", style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            const PopularItemCard(
              title: "Gia Borghini",
              subtitle: "RHW Rosie 1 Sandals",
              price: "\$740.00",
              rating: 4.5,
              imageUrl:
                  "https://cdn.pixabay.com/photo/2015/01/03/03/51/sandals-587185_1280.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
