class Contact {
  final String id;
  final String name;
  final String number;
  final String relationship;

  Contact({
    required this.id,
    required this.name,
    required this.number,
    required this.relationship,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'number': number,
        'relationship': relationship,
      };

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        id: json['id'],
        name: json['name'],
        number: json['number'],
        relationship: json['relationship'],
      );
}
