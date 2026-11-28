import 'package:flutter/material.dart';
import 'package:flutter_application_10/DetailsScreen.dart';
import 'package:flutter_application_10/Movie.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => ProviderModel(), child: MyApp()),
  );
}

class ProviderModel extends ChangeNotifier {
  List<Movie> movies = [
    Movie(
      title: "Game of thrones",
      imageUrl: "assets/got.jpg",
      description: "description",
    ),
    Movie(
      title: "Breaking bad",
      imageUrl: "assets/bbad.jpg",
      description: "description",
    ),
    Movie(
      title: "Stranger Things ",
      imageUrl: "assets/st.jpg",
      description: "description",
    ),
  ];
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TvSeriesScreen(),
    );
  }
}

class TvSeriesScreen extends StatelessWidget {
  const TvSeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<ProviderModel>().movies;
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Popular Tv Series "),
        backgroundColor: Colors.grey,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Detailsscreen(mv: items[index]),
                ),
              );
            },
            child: CustomSerie(mv: items[index]),
          );
        },
      ),
    );
  }
}

class CustomSerie extends StatelessWidget {
  Movie mv;
  CustomSerie({super.key, required this.mv});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      margin: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: Image.asset(mv.imageUrl, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              mv.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
