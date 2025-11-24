import 'package:flutter/material.dart';
import 'places.dart';

class CountriesPage extends StatefulWidget {
 const CountriesPage({super.key});
  @override
  CountriesPageState createState() => CountriesPageState();
}

class CountriesPageState extends State<CountriesPage> {
  final List<Map<String, dynamic>> allCountries = [
    {'name': 'USA', 'image': 'lib/images/usa.jpg'},
    {'name': 'France', 'image': 'lib/images/france.jpg'},
    {'name': 'Japan', 'image': 'lib/images/japan.jpg'},
    {'name': 'Italy', 'image': 'lib/images/italy.jpg'},
    {'name': 'Spain', 'image': 'lib/images/spain.jpg'},
    {'name': 'Germany', 'image': 'lib/images/germany.jpg'},
    {'name': 'Australia', 'image': 'lib/images/australia.jpg'}, 
    {'name': 'Brazil', 'image': 'lib/images/brazil.jpg'},
    {'name': 'India', 'image': 'lib/images/india.jpg'},
    {'name': 'Canada', 'image': 'lib/images/canada.jpg'},
  ];

  List<Map<String, dynamic>> filteredCountries = [];

  @override
  void initState() {
    super.initState();
    filteredCountries = allCountries; 
  }

  void _filterCountries(String query) {
    setState(() {
      filteredCountries = allCountries
          .where((country) => country['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose a Destination'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _filterCountries,
              decoration: InputDecoration(
                hintText: 'Search countries...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, 
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.8,
                ),
                itemCount: filteredCountries.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlacesPage(country: filteredCountries[index]['name']),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.network(
                                filteredCountries[index]['image'],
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
                                  filteredCountries[index]['name'],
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
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}