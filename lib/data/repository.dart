import 'dart:convert';

import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository {
  Future<SuperheroResponse?> fetchSuperheroinfo(String name) async {
    final response = await http.get(
      Uri.parse(
        "https://superheroapi.com/api/7206a3a98d25cef0e2edaf223781b235/search/$name",
      ),
    );

    if (response.statusCode == 200) {
      var decodeJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromjson(
        decodeJson,
      );
      return superheroResponse;
    } else {
      return null;
      // throw Exception(
      //   'Ha ocurrido un error al obtener la información del superhéroe',
      // );
    }
  }
}
