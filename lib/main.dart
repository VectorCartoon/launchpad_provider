import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:launchpad_provider/config/theme/app_theme.dart';
import 'package:launchpad_provider/providers/pad_provider.dart';
import 'package:launchpad_provider/providers/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: LaunchPad(),
    ),
  );
}

class LaunchPad extends StatelessWidget {
  const LaunchPad({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Launch Pad',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      home: LaunchPadHome(title: 'Launch Pad'),
    );
  }
}

class LaunchPadHome extends StatelessWidget {
  const LaunchPadHome({super.key, required this.title});

  final String title;

  final List<Color> centerColor = const [
    Color(0xffADCBFC),
    Color(0xffff2525),
    Color(0xffE247FC),
  ];
  final List<Color> outlineColor = const [
    Color(0xff067CCB),
    Color(0xffc40050),
    Color(0xffA23AB7),
  ];
  @override
  Widget build(BuildContext context) {
    final Brightness currentBrightness = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Launch Pad',
          style: GoogleFonts.orbitron(
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme(context);
            },
            icon: Icon(
              currentBrightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: Wrap(
          spacing: 6.0,
          runSpacing: 6.0,
          children: [
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/1.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/2.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/3.mp3',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/4.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/5.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/6.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/7.mp3',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/8.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/9.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/10.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/11.mp3',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/12.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/13.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/14.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/15.mp3',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/16.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/17.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/18.mp3',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/19.mp3',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/20.wav',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/21.mp3',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/22.wav',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/23.wav',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/24.wav',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/25.wav',
            ),
            Pad(
              centerColor: centerColor[1],
              outlineColor: outlineColor[1],
              note: 'audio/26.wav',
            ),
            Pad(
              centerColor: centerColor[0],
              outlineColor: outlineColor[0],
              note: 'audio/27.wav',
            ),
            Pad(
              centerColor: centerColor[2],
              outlineColor: outlineColor[2],
              note: 'audio/28.wav',
            ),
          ],
        ),
      ),
    );
  }
}

class Pad extends StatelessWidget {
  const Pad({
    super.key,
    required this.centerColor,
    required this.outlineColor,
    required this.note,
  });

  final Color centerColor;
  final Color outlineColor;
  final String note;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) => PadProvider(
            initialColorCenter: centerColor,
            initialColorOutline: outlineColor,
            note: note,
          ),
      child: _PadContent(),
    );
  }
}

class _PadContent extends StatelessWidget {
  const _PadContent();

  @override
  Widget build(BuildContext context) {
    final padProvider = context.watch<PadProvider>();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () => padProvider.playNote(),
      child: Container(
        height: height / 8.2,
        width: width / 4.3,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              padProvider.currentColorCenter,
              padProvider.currentColorOutline,
            ],
          ),
          borderRadius: BorderRadius.circular(20.0),
          boxShadow: const [BoxShadow(color: Colors.pink, blurRadius: 5.0)],
        ),
      ),
    );
  }
}
