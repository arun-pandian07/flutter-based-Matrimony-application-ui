class Profile {
  final String id;
  final String firstName;
  final String lastName;
  final int age;
  final String location;
  final String profession;
  final String bio;
  final String email;
  final String phone;
  final List<String> images;

  Profile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.location,
    required this.profession,
    required this.bio,
    required this.email,
    required this.phone,
    required this.images,
  });

  String get fullName => "$firstName $lastName";

  static List<Profile> dummyProfiles() {
    return [
      Profile(
        id: '1',
        firstName: 'Anita',
        lastName: 'Kapoor',
        age: 28,
        location: 'Mumbai, India',
        profession: 'Software Engineer',
        bio: 'Loves travelling, food and long walks on the beach.',
        email: 'anita.k@example.com',
        phone: '+91 9876543210',
        images: [
          'assets/person1.jpg',
        ],
      ),
      Profile(
        id: '2',
        firstName: 'Rahul',
        lastName: 'Sharma',
        age: 31,
        location: 'Delhi, India',
        profession: 'Chartered Accountant',
        bio: 'Enjoys reading, music and cooking.',
        email: 'rahul.s@example.com',
        phone: '+91 9123456780',
        images: [
          'assets/person2.jpg',
        ],
      ),
      Profile(
        id: '3',
        firstName: 'Priya',
        lastName: 'Verma',
        age: 26,
        location: 'Bengaluru, India',
        profession: 'Designer',
        bio: 'Passionate about art and user experience.',
        email: 'priya.v@example.com',
        phone: '+91 9988776655',
        images: [
          'assets/person3.jpg',
        ],
      ),
    ];
  }
}

