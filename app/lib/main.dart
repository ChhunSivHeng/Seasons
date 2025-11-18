import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: CountriesView()),
  );
}

const List<String> seasonList = ['Winter', 'Spring', 'Summer', 'Autumn'];

const Map<String, String> seasonPics = {
  'Winter': 'assets/winter.jpg',
  'Spring': 'assets/spring.jpg',
  'Summer': 'assets/summer.jpg',
  'Autumn': 'assets/autumn.jpg',
};

class CountriesView extends StatelessWidget {
  const CountriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "SEASONS",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SeasonCard(country: "FRANCE"),
                SizedBox(width: 32),
                SeasonCard(country: "CAMBODIA"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatefulWidget {
  final String country;
  const SeasonCard({super.key, required this.country});

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int pos = 0;

  void updateSeason() {
    setState(() => pos = (pos + 1) % seasonList.length);
  }

  @override
  Widget build(BuildContext context) {
    final seasonName = seasonList[pos];
    final seasonImg = seasonPics[seasonName]!;

    return Material(
      elevation: 10,
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: updateSeason,
        splashColor: const Color.fromARGB(255, 255, 0, 0).withOpacity(0.2),
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  seasonImg,
                  height: 600,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                seasonName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                widget.country,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
