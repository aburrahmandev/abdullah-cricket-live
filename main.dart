import 'package:flutter/material.dart';

void main() => runApp(const CricketLiveApp());

class CricketLiveApp extends StatelessWidget {
  const CricketLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abdullah Cricket Live Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7952FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF100D1B),
        useMaterial3: true,
      ),
      home: const StudioScreen(),
    );
  }
}

class StudioScreen extends StatefulWidget {
  const StudioScreen({super.key});

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  final List<String> overlays = [
    'Scoreboard',
    'Run Rate',
    'Team Introduction',
    'Sponsor Banner',
  ];
  final List<String> panels = [
    'Match Details',
    'Commentary',
    'Player Stats',
    'Connection Status',
  ];
  final List<String> images = ['Image Slot 1', 'Image Slot 2', 'Image Slot 3', 'Image Slot 4'];
  final List<bool> overlayOn = [false, false, false, false];
  final List<bool> panelOn = [false, false, false, false];
  final List<String> imageNames = ['', '', '', ''];
  bool live = false;
  String quality = '720p';
  String fps = '30 FPS';
  String platform = 'Facebook';
  final server = TextEditingController(text: 'rtmps://live-api-s.facebook.com:443/rtmp/');
  final key = TextEditingController();

  @override
  void dispose() {
    server.dispose();
    key.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title, String subtitle) => Padding(
    padding: const EdgeInsets.only(top: 22, bottom: 10),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: .58), fontSize: 12)),
    ]),
  );

  Widget toggleTile(String title, bool value, ValueChanged<bool> onChanged, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1629),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: value ? const Color(0xFF7952FF) : const Color(0xFF30283F)),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        secondary: Icon(icon, color: value ? const Color(0xFFB69CFF) : Colors.white60),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(value ? 'ON • enabled in studio preview' : 'OFF'),
        activeColor: const Color(0xFF9B7BFF),
      ),
    );
  }

  InputDecoration fieldDecoration(String label, String hint) => InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFF1B1629),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('ABDULLAH CRICKET', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text('LIVE STUDIO', style: TextStyle(fontSize: 11, letterSpacing: 2, color: Colors.white60)),
        ]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Chip(
              avatar: Icon(Icons.circle, size: 9, color: live ? Colors.redAccent : Colors.white38),
              label: Text(live ? 'LIVE' : 'READY'),
              backgroundColor: const Color(0xFF211A31),
            ),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            height: 205,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(colors: [Color(0xFF292044), Color(0xFF151322)]),
              border: Border.all(color: const Color(0xFF443365)),
            ),
            child: Stack(children: [
              const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.sports_cricket, size: 54, color: Color(0xFFB69CFF)),
                SizedBox(height: 8),
                Text('CAMERA PREVIEW', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                SizedBox(height: 5),
                Text('Camera and live encoder will be connected in the next build.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.white60)),
              ])),
              Positioned(left: 12, top: 12, child: _PreviewTag(text: quality)),
              Positioned(right: 12, top: 12, child: _PreviewTag(text: fps)),
              if (overlayOn[0])
                Positioned(left: 12, right: 12, bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(color: Colors.black.withValues(alpha: .78), borderRadius: BorderRadius.circular(8)),
                    child: const Text('TEAM A  0/0  (0.0)  •  TEAM B', textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  )),
            ]),
          ),
          sectionTitle('BROADCAST SETTINGS', 'Choose platform and stream quality'),
          Wrap(spacing: 8, children: ['Facebook', 'YouTube', 'Custom RTMP'].map((p) =>
            ChoiceChip(label: Text(p), selected: platform == p, onSelected: (_) => setState(() => platform = p)).toWidget()
          ).toList()),
          const SizedBox(height: 12),
          TextField(controller: server, decoration: fieldDecoration('RTMP Server URL', 'Enter server URL')),
          const SizedBox(height: 10),
          TextField(controller: key, obscureText: true, decoration: fieldDecoration('Stream Key', 'Paste stream key')),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: DropdownButtonFormField<String>(
              value: quality, decoration: fieldDecoration('Quality', ''),
              items: ['480p', '720p', '1080p'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => quality = v!),
            )),
            const SizedBox(width: 10),
            Expanded(child: DropdownButtonFormField<String>(
              value: fps, decoration: fieldDecoration('Frame rate', ''),
              items: ['24 FPS', '30 FPS', '60 FPS'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => fps = v!),
            )),
          ]),
          sectionTitle('LIVE OVERLAYS (4)', 'Turn each graphic on or off independently'),
          for (int i = 0; i < overlays.length; i++)
            toggleTile(overlays[i], overlayOn[i], (v) => setState(() => overlayOn[i] = v),
              [Icons.scoreboard, Icons.speed, Icons.groups, Icons.campaign][i]),
          sectionTitle('POPUP PANELS (4)', 'Studio panels for match information'),
          for (int i = 0; i < panels.length; i++)
            toggleTile(panels[i], panelOn[i], (v) => setState(() => panelOn[i] = v),
              [Icons.info_outline, Icons.chat_bubble_outline, Icons.bar_chart, Icons.wifi][i]),
          sectionTitle('STATIC IMAGES (4 SLOTS)', 'Image upload and live positioning will be added in the next build'),
          for (int i = 0; i < images.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF1B1629), borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                const Icon(Icons.image_outlined, color: Color(0xFFB69CFF)),
                const SizedBox(width: 10),
                Expanded(child: Text(imageNames[i].isEmpty ? images[i] + ': Empty' : imageNames[i])),
                Text('SLOT ${i + 1}', style: const TextStyle(color: Colors.white54, fontSize: 10)),
              ]),
            ),
          const SizedBox(height: 16),
          SizedBox(height: 54, child: FilledButton.icon(
            onPressed: () {
              if (!live && key.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add your stream key before going live.')));
                return;
              }
              setState(() => live = !live);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(live ? 'Studio demo started. Live streaming is not connected yet.' : 'Studio stopped.')));
            },
            icon: Icon(live ? Icons.stop_circle : Icons.wifi_tethering),
            label: Text(live ? 'STOP STUDIO DEMO' : 'START STUDIO', style: const TextStyle(fontWeight: FontWeight.bold)),
            style: FilledButton.styleFrom(backgroundColor: live ? Colors.redAccent : const Color(0xFF7952FF)),
          )),
          const SizedBox(height: 12),
          const Text('Build 0.1 • Studio UI prototype • Streaming engine not connected',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 10)),
        ],
      ),
    );
  }
}

class _PreviewTag extends StatelessWidget {
  final String text;
  const _PreviewTag({required this.text});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
  );
}

extension on ChoiceChip {
  Widget toWidget() => this;
}
