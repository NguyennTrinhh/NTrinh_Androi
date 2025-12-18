import 'package:flutter/material.dart';

class ProfileEmilys extends StatelessWidget {
  final Map<String, dynamic> userData;

  const ProfileEmilys({super.key, required this.userData});

  // Mock full user data (in real app, fetch from API)
  Map<String, dynamic> get fullUser => {
    "firstName": userData["firstName"] ?? "Emily",
    "lastName": userData["lastName"] ?? "Johnson",
    "email": userData["email"] ?? "emily.johnson@x.dummyjson.com",
    "image": userData["image"] ?? "https://dummyjson.com/icon/emilys/128",
    "age": 21,
    "gender": userData["gender"] ?? "female",
    "phone": "+81 965-431-3024",
    "bloodGroup": "O-",
    "height": 193.24,
    "weight": 63.16,
    "eyeColor": "Green",
    "hair": {"color": "Brown", "type": "Curly"},
    "address": {
      "address": "77 Nguyen Hue",
      "city": "Hue",
      "country": "Viet Nam"
    },
    "university": "Science University",
    "company": {
      "name": "Tech Solutions",
      "title": "Marketing Manager"
    }
  };

  @override
  Widget build(BuildContext context) {
    final user = fullUser;
    final fullName = "${user['firstName']} ${user['lastName']}";

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("Profile Emilys"),
        backgroundColor: Colors.purple,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          constraints: const BoxConstraints(maxWidth: 900),
          height: 520,
          child: Row(
            children: [
              // LEFT COLUMN (dark)
              Expanded(
                flex: 4,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF33363D),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 55,
                          backgroundImage: NetworkImage(user['image']),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "ABOUT ME",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Marketing manager with 5+ years of experience in digital marketing, ",
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "PERSONAL DETAILS",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _leftInfoLine("Age", "${user['age']}"),
                      _leftInfoLine("Gender", "${user['gender']}"),
                      _leftInfoLine("Blood group", "${user['bloodGroup']}"),
                      _leftInfoLine("Phone", "${user['phone']}"),
                      const SizedBox(height: 24),
                      const Text(
                        "LANGUAGES",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "English: 8.0 IELTS",
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        "Japanese: N3",
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // RIGHT COLUMN (white)
              Expanded(
                flex: 7,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 24,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header name + role
                        Text(
                          fullName.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user['company']['title'],
                          style: const TextStyle(
                            fontSize: 14,
                            letterSpacing: 1.2,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Contact row
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 18),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                "${user['address']['address']}, "
                                "${user['address']['city']}, "
                                "${user['address']['country']}",
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.phone_android, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              user['phone'],
                              style: const TextStyle(fontSize: 13),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.email_outlined, size: 18),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                user['email'],
                                style: const TextStyle(fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Work experience
                        const Text(
                          "WORK EXPERIENCE",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _timelineItem(
                          company: user['company']['name'],
                          location: user['address']['city'],
                          period: "2018 - Present",
                          title: user['company']['title'],
                          description:
                              "Leading sales team, managing key accounts and driving revenue growth.",
                        ),
                        const SizedBox(height: 16),
                        _timelineItem(
                          company: "Previous Company",
                          location: "Tokyo",
                          period: "2015 - 2018",
                          title: "Account Executive",
                          description:
                              "Developed client relationships and supported regional sales campaigns.",
                        ),

                        const SizedBox(height: 24),

                        // Education
                        const Text(
                          "EDUCATION",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _timelineItem(
                          company: user['university'],
                          location: "Wisconsin",
                          period: "2010 - 2014",
                          title: "BBA, Marketing",
                          description:
                              "Focused on marketing strategy, consumer behavior and analytics.",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- helper widgets ---

  Widget _leftInfoLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade300,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineItem({
    required String company,
    required String location,
    required String period,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline dot
        Container(
          width: 12,
          height: 12,
          margin: const EdgeInsets.only(top: 6, right: 12),
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                company,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                "$location • $period",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
