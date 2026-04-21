// class EventModel {
//   final int? id;
//   final String name;
//   final String organizer;
//   final String location;
//   final String time;
//   final String date;
//   final String description;
//
//   EventModel({
//     this.id,
//     required this.name,
//     required this.organizer,
//     required this.location,
//     required this.time,
//     required this.date,
//     required this.description,
//   });
//
//   // تحويل من Map إلى EventModel
//   factory EventModel.fromMap(Map<String, dynamic> map) {
//     return EventModel(
//       id: map['id'],
//       name: map['name'],
//       organizer: map['organizer'],
//       location: map['location'],
//       time: map['time'],
//       date: map['date'],
//       description: map['description'],
//     );
//   }
//
//   // تحويل من EventModel إلى Map
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'organizer': organizer,
//       'location': location,
//       'time': time,
//       'date': date,
//       'description': description,
//     };
//   }
// }
// EventModel.dart
class EventModel {
  final int? id;
  final String name;
  final String organizer;
  final String location;
  final String time;
  final String date;
  final String description;

  EventModel({
    this.id,
    required this.name,
    required this.organizer,
    required this.location,
    required this.time,
    required this.date,
    required this.description,
  });

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      id: map['id'],
      name: map['name'] ?? '',
      organizer: map['organizer'] ?? '',
      location: map['location'] ?? '',
      time: map['time'] ?? '',
      date: map['date'] ?? '',
      description: map['description'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'organizer': organizer,
      'location': location,
      'time': time,
      'date': date,
      'description': description,
    };
  }
}
