import 'package:flutter/material.dart';
import 'details.dart';

class PlacesPage extends StatelessWidget {
  final String country;

  PlacesPage({super.key, required this.country});

  final Map<String, List<Map<String, String>>> places = {
    'USA': [
      {
        'name': 'New York',
        'image': 'lib/images/new york.jpg',
        'description': 'The city that never sleeps, known for its skyscrapers and vibrant culture.'
      },
      {
        'name': 'Los Angeles',
        'image': 'lib/images/Los Angelos.jpg',
        'description': 'Home to Hollywood and beautiful beaches.'
      },
      {
        'name': 'Miami',
        'image': 'lib/images/miami.jpg',
        'description': 'A tropical paradise with stunning waterfronts.'
      },
      {
        'name': 'Chicago',
        'image': 'lib/images/chicago.jpg',
        'description': 'Famous for its architecture and deep-dish pizza.'
      },
    ],
    'France': [
      {
        'name': 'Paris',
        'image': 'lib/images/paris.jpg',
        'description': 'The City of Light, with iconic landmarks like the Eiffel Tower.'
      },
      {
        'name': 'Nice',
        'image': 'lib/images/nice.jpg',
        'description': 'A coastal gem with beautiful beaches and old town charm.'
      },
      {
        'name': 'Lyon',
        'image': 'lib/images/lyon.jpg',
        'description': 'Known for its gastronomy and historic sites.'
      },
      {
        'name': 'Bordeaux',
        'image': 'lib/images/Bordeaux, France.jpg',
        'description': 'Famous for its wine and stunning architecture.'
      },
    ],
    'Japan': [
      {
        'name': 'Tokyo',
        'image': 'lib/images/tokyo.jpg',
        'description': 'A bustling metropolis blending tradition and modernity.'
      },
      {
        'name': 'Kyoto',
        'image': 'lib/images/kyoto.jpg',
        'description': 'Home to ancient temples and serene gardens.'
      },
      {
        'name': 'Osaka',
        'image': 'lib/images/Osaka.jpg',
        'description': 'Known for its food scene and vibrant nightlife.'
      },
    ],
    'Italy': [
      {
        'name': 'Rome',
        'image': 'lib/images/rome.jpg',
        'description': 'The Eternal City, rich in history and art.'
      },
      {
        'name': 'Venice',
        'image': 'lib/images/Venice.jpg',
        'description': 'Famous for its canals and romantic gondola rides.'
      },
      {
        'name': 'Florence',
        'image': 'lib/images/florence.jpg',
        'description': 'The cradle of the Renaissance.'
      },
      {
        'name': 'Milan',
        'image': 'lib/images/milan.jpg',
        'description': 'A fashion capital with stunning cathedrals.'
      },
    ],
    'Spain': [
      {
        'name': 'Madrid',
        'image': 'lib/images/madrid.jpg',
        'description': 'The vibrant capital with world-class museums.'
      },
      {
        'name': 'Barcelona',
        'image': 'lib/images/barcelona.jpg',
        'description': 'Known for Gaudí\'s architecture and beaches.'
      },
      {
        'name': 'Seville',
        'image': 'lib/images/seville.jpg',
        'description': 'A city of flamenco and historic charm.'
      },
      {
        'name': 'Valencia',
        'image': 'lib/images/valencia.jpg',
        'description': 'Famous for its beaches and modern architecture.'
      },
    ],
    'Germany': [
      {
        'name': 'Berlin',
        'image': 'lib/images/berlin.jpg',
        'description': 'A city of history, art, and vibrant nightlife.'
      },
      {
        'name': 'Munich',
        'image': 'lib/images/Munich.jpg',
        'description': 'Known for its beer gardens and Oktoberfest.'
      },
      {
        'name': 'Hamburg',
        'image': 'lib/images/hamburg.jpg',
        'description': 'A port city with canals and maritime history.'
      },
      {
        'name': 'Cologne',
        'image': 'lib/images/cologne.jpg',
        'description': 'Famous for its cathedral and Rhine River views.'
      },
    ],
    'Australia': [
      {
        'name': 'Sydney',
        'image': 'lib/images/sydney.jpg',
        'description': 'Iconic harbor and Opera House.'
      },
      {
        'name': 'Melbourne',
        'image': 'lib/images/melbourne.jpg',
        'description': 'A cultural hub with diverse neighborhoods.'
      },
      {
        'name': 'Brisbane',
        'image': 'lib/images/brisbane.jpg',
        'description': 'Tropical city with rivers and parks.'
      },
    ],
    'Brazil': [
      {
        'name': 'Rio de Janeiro',
        'image': 'lib/images/rio.jpg',
        'description': 'Famous for Carnival and Christ the Redeemer.'
      },
      {
        'name': 'São Paulo',
        'image': 'lib/images/saopaulo.jpg',
        'description': 'A bustling metropolis with diverse culture.'
      },
      {
        'name': 'Salvador',
        'image': 'lib/images/salvador.jpg',
        'description': 'Known for its Afro-Brazilian heritage.'
      },
      {
        'name': 'Brasília',
        'image': 'lib/images/brazilia.jpg',
        'description': 'The planned capital with modern architecture.'
      },
    ],
    'India': [
      {
        'name': 'Delhi',
        'image': 'lib/images/delhi.jpg',
        'description': 'A historic city blending old and new.'
      },
      {
        'name': 'Mumbai',
        'image': 'lib/images/mumbai.jpg',
        'description': 'The Bollywood capital and financial hub.'
      },
      {
        'name': 'Jaipur',
        'image': 'lib/images/jaipur.jpg',
        'description': 'The Pink City with palaces and forts.'
      },
      {
        'name': 'Goa',
        'image': 'lib/images/goa.jpg',
        'description': 'A tropical paradise with beaches.'
      },
    ],
        'Canada': [
      {
        'name': 'Toronto',
        'image': 'lib/images/toronto.jpg',
        'description': 'A multicultural city with skyscrapers.'
      },
      {
        'name': 'Vancouver',
        'image': 'lib/images/vancouver.jpg',
        'description': 'Surrounded by mountains and ocean.'
      },
      {
        'name': 'Montreal',
        'image': 'lib/images/montreal.jpg',
        'description': 'Known for its festivals and French culture.'
      },
      {
        'name': 'Calgary',
        'image': 'lib/images/calgary.jpg',
        'description': 'Home to the Calgary Stampede.'
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> countryPlaces = places[country] ?? [];

    if (countryPlaces.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Places in $country'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Text('No places available for $country.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Places in $country'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10.0,
            mainAxisSpacing: 10.0,
            childAspectRatio: 0.8,
          ),
          itemCount: countryPlaces.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                      child: Image.asset(
                        countryPlaces[index]['image']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          countryPlaces[index]['name']!,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (starIndex) => Icon(
                            Icons.star,
                            color: Colors.yellow,
                            size: 16,
                          )),
                        ),
                        SizedBox(height: 5),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PlaceDetailsPage(
                                  placeName: countryPlaces[index]['name']!,
                                  placeImage: countryPlaces[index]['image']!,
                                  placeDescription: countryPlaces[index]['description']!,
                                ),
                              ),
                            );
                          },
                          child: Text('See More'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}