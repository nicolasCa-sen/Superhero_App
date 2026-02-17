import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  Future<SuperheroResponse?>? _SuperheroInfo;
  Repository repository = Repository();

  String data = 'No data';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Superhero Search'), centerTitle: false),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar superhéroe...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _SuperheroInfo = repository.fetchSuperheroinfo(value);
                });
              },
            ),
          ),
          bodyList(),
        ],
      ),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList() {
    return FutureBuilder(
      future: _SuperheroInfo,
      builder: (contex, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
          var superherolist = snapshot.data?.result;
          return Expanded(
            child: ListView.builder(
              itemCount: superherolist?.length ?? 0,
              itemBuilder: (context, index) {
                if (superherolist != null) {
                  return itemSuperhero(superherolist[index]);
                } else {
                  return Text('No data');
                }
              },
            ),
          );
        } else {
          return Text('Sin datos');
        }
      },
    );
  }

  Column itemSuperhero(SuperheroDetailResponse superherolist) => Column(
    children: [
      Image.network(
        superherolist.url,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
        alignment: Alignment(0, -0.5),
      ),
      Text(superherolist.name),
    ],
  );
}
