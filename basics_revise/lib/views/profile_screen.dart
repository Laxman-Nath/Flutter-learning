import 'package:basics_revise/widgets/city_card.dart';
import 'package:basics_revise/widgets/country_card.dart';
import 'package:basics_revise/widgets/discount_card.dart';
import 'package:basics_revise/widgets/stat_card.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // drawer: const Drawer(),
        appBar: AppBar(
          title: const Text('Profile'),
        ),
        body: SingleChildScrollView(
          child: Column(children: [
            // name with country visted section
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.blue,
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Laxman Nath',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const Text(
                    '28 country visited',
                    style: TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),

            // Posts,followings,followers
            Container(
                height: 50,
                color: Colors.white,
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StatCard(title: 'Followings', count: 10),
                    VerticalDivider(),
                    StatCard(title: 'Followers', count: 10),
                    VerticalDivider(),
                    StatCard(
                      title: 'Posts',
                      count: 10,
                    )
                  ],
                )),
            SizedBox(
              height: 10,
            ),
            // About me section
            Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Column(children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFF1E3A5F),
                        child: Icon(Icons.person, color: Colors.white),
                      )
                    ]),
                    SizedBox(
                      width: 12,
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About me'),
                          Text(
                            'Photographer and traveller since 2015',
                            style: TextStyle(fontSize: 10),
                          )
                        ])
                  ],
                )),
            // list of cities

            SizedBox(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    spacing: 20,
                    children: [
                      "India",
                      "Nepal",
                      "Bhutan",
                      "Srilanka",
                      "Maldives"
                    ].map((city) => CityCard(cityName: city)).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            // list of places where i visited
            Wrap(
              children: [
                "Mountains",
                "River",
                "Sea",
                "Ocean",
                "Himalayas",
                "Lakes"
              ]
                  .map((place) => Container(
                        margin: const EdgeInsets.only(
                            right: 20, bottom: 10, left: 0),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black, width: 1),
                            borderRadius: BorderRadius.circular(10)),
                        child: Text(place),
                      ))
                  .toList(),
            ),

            // discount with placse section
            SizedBox(
              child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  spacing: 20,
                  children: [
                    {"Flight": "20%"},
                    {"Hotel": "30%"},
                    {"Car": "10%"},
                    {"Food": ""}
                  ].map((place) => DiscountCard(placeName: place.keys.first, discount: place.values.first)).toList(),
                ),
              )
            )),
            // countries with duration section
           Padding(
             padding: const EdgeInsets.all(8),
             child: Column(
              spacing: 10,
               children: [
                 ['India', 'March 2024', '2 days'],
                 ['Nepal', 'June 2024', '3 days'],
               ].map((country) => CountryCard(countryName: country[0], visitDate: country[1], duration: country[2])).toList(),
             ),
           ),
          ]),
        ));
  }
}
