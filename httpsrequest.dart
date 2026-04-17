import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> checkIn() async {
  var url = Uri.parse("http://10.0.2.2:5000/checkin");

  var response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "user": "John"
    }),
  );

  if (response.statusCode == 200) {
    var data = jsonDecode(response.body);
    print(data["message"]);
  } else {
    print("Error");
  }
}