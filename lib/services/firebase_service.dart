import 'package:firebase_database/firebase_database.dart';
import '../models/support_point.dart';

class FirebaseService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  Future<List<SupportPoint>> getSupportPoints() async {
    List<SupportPoint> points = [];

    DataSnapshot snapshot = await _database.child('support_points').get();
    if (snapshot.exists) {
      Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;
      data.forEach((key, value) {
        points.add(SupportPoint.fromMap(value));
      });
    }
    return points;
  }
}
