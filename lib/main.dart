import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(MasjediApp());
}

class MasjediApp extends StatelessWidget {
  const MasjediApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Masjedi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF2E7D32),
        scaffoldBackgroundColor: Color(0xFFF5F9F5),
        fontFamily: 'Roboto',
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _fadeController;
  // ignore: unused_field
  late Animation<double> _fadeAnimation;
  
  final List<String> duas = [
    "رَبِّ اغْفِرْ لِي وَارْحَمْنِي وَاهْدِنِي",
    "اللَّهُمَّ إِنِّي أَسْأَلُكَ الْهُدَى وَالتُّقَى",
    "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً",
    "لَا إِلَهَ إِلَّا أَنْتَ سُبْحَانَكَ",
    "اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ",
    "رَبِّ زِدْنِي عِلْمًا",
    "حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ",
    "لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ",
    "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ",
    "أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ",
    "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ",
    "اللَّهُ أَكْبَرُ كَبِيرًا",
    "يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ",
    "رَبِّ اشْرَحْ لِي صَدْرِي",
    "اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ خَيْرِ مَا سَأَلَكَ",
    "رَبَّنَا لَا تُزِغْ قُلُوبَنَا",
    "اللَّهُمَّ اهْدِنَا فِيمَنْ هَدَيْتَ",
    "يَا مُقَلِّبَ الْقُلُوبِ ثَبِّتْ قَلْبِي",
    "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ",
    "رَبِّ أَعُوذُ بِكَ مِنْ هَمَزَاتِ الشَّيَاطِينِ",
    "اللَّهُمَّ آتِ نَفْسِي تَقْوَاهَا",
    "رَبَّنَا تَقَبَّلْ مِنَّا",
    "اللَّهُمَّ أَلْهِمْنِي رُشْدِي",
    "يَا ذَا الْجَلَالِ وَالْإِكْرَامِ",
    "اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا",
    "رَبِّ هَبْ لِي حُكْمًا",
    "اللَّهُمَّ اجْعَلْنِي مُقِيمَ الصَّلَاةِ",
    "رَبَّنَا اغْفِرْ لَنَا ذُنُوبَنَا",
    "اللَّهُمَّ طَهِّرْ قَلْبِي مِنَ النِّفَاقِ",
    "يَا أَرْحَمَ الرَّاحِمِينَ",
    "اللَّهُمَّ أَحْسِنْ عَاقِبَتَنَا",
    "رَبِّ لَا تَذَرْنِي فَرْدًا",
    "اللَّهُمَّ اكْفِنِي بِحَلَالِكَ عَنْ حَرَامِكَ",
    "سُبْحَانَ رَبِّيَ الْعَظِيمِ",
    "اللَّهُمَّ نَوِّرْ قَلْبِي",
    "رَبَّنَا أَتْمِمْ لَنَا نُورَنَا",
    "اللَّهُمَّ اجْعَلْ فِي قَلْبِي نُورًا",
    "يَا مُجِيبَ الدَّعَوَاتِ",
    "اللَّهُمَّ ارْزُقْنِي حُبَّكَ",
    "رَبِّ يَسِّرْ وَلَا تُعَسِّرْ"
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        child: _currentIndex == 0
            ? HomeScreen(duas: duas)
            : _currentIndex == 1
                ? MosquesScreen()
                : TrackerScreen(),
      ),
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.15),
              blurRadius: 20,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(Icons.home_rounded, 'Home', 0),
            _buildNavItem(Icons.mosque_rounded, 'Mosques', 1),
            _buildNavItem(Icons.calendar_month_rounded, 'Tracker', 2),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF2E7D32).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFF2E7D32) : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey[600],
                size: 28,
              ),
            ),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Color(0xFF2E7D32) : Colors.grey[600],
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final List<String> duas;
  const HomeScreen({super.key, required this.duas});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late Timer _timer;
  late AnimationController _pulseController;
  DateTime _nextPrayer = DateTime.now();
  String _nextPrayerName = '';
  String _currentDua = "";
  int _duaIndex = 0;
  
  final Map<String, String> _prayerTimes = {
    'Fajr': '05:30',
    'Dhuhr': '12:45',
    'Asr': '16:30',
    'Maghrib': '19:05',
    'Isha': '20:35',
  };

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _currentDua = widget.duas[Random().nextInt(widget.duas.length)];
    _updateNextPrayer();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _updateNextPrayer();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String _getTimeUntilNext() {
    Duration diff = _nextPrayer.difference(DateTime.now());
    if (diff.isNegative) {
      return '00:00:00';
    }
    int hours = diff.inHours;
    int minutes = diff.inMinutes % 60;
    int seconds = diff.inSeconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _updateNextPrayer() {
    DateTime now = DateTime.now();
    DateTime? next;
    String? nextName;
    for (var entry in _prayerTimes.entries) {
      var parts = entry.value.split(':');
      var prayerTime = DateTime(now.year, now.month, now.day, int.parse(parts[0]), int.parse(parts[1]));
      if (prayerTime.isAfter(now)) {
        next = prayerTime;
        nextName = entry.key;
        break;
      }
    }
    if (next == null) {
      // If all today's prayers have passed, set next to tomorrow's Fajr
      var fajr = _prayerTimes['Fajr']!.split(':');
      next = DateTime(now.year, now.month, now.day + 1, int.parse(fajr[0]), int.parse(fajr[1]));
      nextName = 'Fajr';
    }
    _nextPrayer = next;
    _nextPrayerName = nextName!;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.3),
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.white70, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'El Marsa, Algiers',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Masjedi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'وَأَقِيمُوا الصَّلَاةَ',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontFamily: 'Arial',
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 25),
              
              // Next Prayer Countdown
              Container(
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Color(0xFF2E7D32).withOpacity(0.1 + _pulseController.value * 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.access_time,
                                color: Color(0xFF2E7D32),
                                size: 24,
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Next Prayer: $_nextPrayerName',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.2),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        _getTimeUntilNext(),
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 25),
              
              // Prayer Times
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prayer Times',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                    SizedBox(height: 15),
                    ..._prayerTimes.entries.map((entry) => _buildPrayerTimeRow(entry.key, entry.value)),
                  ],
                ),
              ),
              
              SizedBox(height: 25),
              
              // Daily Dua
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.white, Color(0xFFF1F8E9)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Color(0xFF4CAF50).withOpacity(0.3), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF2E7D32).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        "Today's Dua",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      _currentDua,
                      style: TextStyle(
                        fontSize: 22,
                        fontFamily: 'Arial',
                        height: 1.6,
                        color: Colors.grey[800],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                      icon: Icon(Icons.refresh),
                      label: Text('Refresh Dua'),
                      onPressed: () {
                        setState(() {
                          _duaIndex = Random().nextInt(widget.duas.length);
                          _currentDua = widget.duas[_duaIndex];
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerTimeRow(String name, String time) {
    bool isPassed = DateTime.now().hour > int.parse(time.split(':')[0]);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isPassed ? Colors.grey : Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 12),
              Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  color: isPassed ? Colors.grey : Colors.grey[800],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isPassed ? Colors.grey.withOpacity(0.1) : Color(0xFF4CAF50).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              time,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isPassed ? Colors.grey : Color(0xFF2E7D32),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MosquesScreen extends StatelessWidget {
  final List<Map<String, String>> mosques = [
    {'name': 'Masjid Al-Noor', 'distance': '0.5 km', 'phone': '+213 555 0123'},
    {'name': 'Grande Mosquée', 'distance': '1.2 km', 'phone': '+213 555 0456'},
    {'name': 'Masjid Al-Rahma', 'distance': '1.8 km', 'phone': '+213 555 0789'},
    {'name': 'Mosquée El Marsa', 'distance': '2.4 km', 'phone': '+213 555 1011'},
  ];

  MosquesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nearby Mosques',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Find the nearest place to pray',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: mosques.length,
                itemBuilder: (context, index) {
                  return TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: Duration(milliseconds: 400 + (index * 100)),
                    curve: Curves.easeOutBack,
                    builder: (context, double value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Opacity(
                          opacity: value,
                          child: _buildMosqueCard(mosques[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMosqueCard(Map<String, String> mosque) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Color(0xFFF5FAF5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.15),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mosque,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mosque['name']!,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.white70, size: 14),
                          SizedBox(width: 4),
                          Text(
                            mosque['distance']!,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.directions, size: 20),
                    label: Text('Directions'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.phone, size: 20),
                    label: Text('Call'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Color(0xFF2E7D32),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      side: BorderSide(color: Color(0xFF4CAF50), width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  _TrackerScreenState createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  final Map<String, Map<String, String>> _prayerStatus = {
    'Fajr': {'status': ''},
    'Dhuhr': {'status': ''},
    'Asr': {'status': ''},
    'Maghrib': {'status': ''},
    'Isha': {'status': ''},
  };

  int get _completedPrayers {
    return _prayerStatus.values.where((p) => p['status'] == 'masjid' || p['status'] == 'home').length;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prayer Tracker',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Track your daily prayers',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 20),
            
            // Progress Card
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Today\'s Progress',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 15),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 100,
                        width: 100,
                        child: CircularProgressIndicator(
                          value: _completedPrayers / 5,
                          strokeWidth: 8,
                          backgroundColor: Colors.white24,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '$_completedPrayers',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'of 5',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 20),
                      SizedBox(width: 8),
                      Text(
                        _completedPrayers == 5 
                            ? 'Masha\'Allah! All prayers completed!' 
                            : 'Keep going!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 25),
            
            // Calendar Header
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, color: Color(0xFF2E7D32)),
                  SizedBox(width: 10),
                  Text(
                    '${DateTime.now().day} ${_getMonthName(DateTime.now().month)} ${DateTime.now().year}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            
            // Prayer Cards
            ..._prayerStatus.keys.map((prayer) => _buildPrayerCard(prayer)),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  Widget _buildPrayerCard(String prayer) {
    String status = _prayerStatus[prayer]!['status']!;
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: status == 'masjid' 
              ? Color(0xFF2E7D32) 
              : status == 'home' 
                  ? Color(0xFF66BB6A)
                  : status == 'skipped'
                      ? Colors.red.shade300
                      : Colors.grey.shade300,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: status.isNotEmpty 
                ? (status == 'skipped' ? Colors.red : Colors.green).withOpacity(0.1)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: status == 'masjid' 
                        ? Color(0xFF2E7D32).withOpacity(0.1)
                        : status == 'home'
                            ? Color(0xFF66BB6A).withOpacity(0.1)
                            : status == 'skipped'
                                ? Colors.red.withOpacity(0.1)
                                : Colors.grey.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    status == 'masjid' 
                        ? Icons.mosque
                        : status == 'home'
                            ? Icons.home
                            : status == 'skipped'
                                ? Icons.close
                                : Icons.access_time,
                    color: status == 'masjid' 
                        ? Color(0xFF2E7D32)
                        : status == 'home'
                            ? Color(0xFF66BB6A)
                            : status == 'skipped'
                                ? Colors.red
                                : Colors.grey,
                    size: 24,
                  ),
                ),
                SizedBox(width: 15),
                Text(
                  prayer,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                Spacer(),
                if (status.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: status == 'masjid' 
                          ? Color(0xFF2E7D32)
                          : status == 'home'
                              ? Color(0xFF66BB6A)
                              : Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      status == 'masjid' ? 'Masjid' : status == 'home' ? 'Home' : 'Skipped',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildStatusButton(prayer, 'masjid', Icons.mosque, Color(0xFF2E7D32)),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _buildStatusButton(prayer, 'home', Icons.home, Color(0xFF66BB6A)),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _buildStatusButton(prayer, 'skipped', Icons.close, Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusButton(String prayer, String status, IconData icon, Color color) {
    bool isSelected = _prayerStatus[prayer]!['status'] == status;
    return GestureDetector(
      onTap: () {
        setState(() {
          _prayerStatus[prayer]!['status'] = isSelected ? '' : status;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : color.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : color,
            ),
            SizedBox(width: 6),
            Text(
              status == 'masjid' ? 'Masjid' : status == 'home' ? 'Home' : 'Skip',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : color,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 