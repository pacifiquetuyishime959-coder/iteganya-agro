import 'package:flutter/material.dart';
import 'data/iteganya_data.dart';

void main() {
  runApp(const IteganyaApp());
}

class IteganyaPlotNote {
  final String plotName;
  final String crop;
  final String note;

  const IteganyaPlotNote({
    required this.plotName,
    required this.crop,
    required this.note,
  });
}

class IteganyaApp extends StatefulWidget {
  const IteganyaApp({super.key});

  @override
  State<IteganyaApp> createState() => _IteganyaAppState();
}

class _IteganyaAppState extends State<IteganyaApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<IteganyaPlotNote> _notes = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Iteganya Agro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF0277BD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F2),
      ),
      home: !_entered
          ? IteganyaWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IteganyaMainShell(
              isKirundi: _isKirundi,
              notes: _notes,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddNote: (plotName, crop, note) {
                setState(() {
                  _notes.insert(
                    0,
                    IteganyaPlotNote(
                      plotName: plotName,
                      crop: crop,
                      note: note,
                    ),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IteganyaWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IteganyaWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF558B2F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ITEGANYA AGRO',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Gutegura ibihe, gukingira ibiterwa, kurwiza umwimbu. »'
                        : '« Anticiper les saisons, protéger les cultures, améliorer les récoltes. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Ikirere c’uburimyi, integuro y’ibiterwa n’ubuhinga bwo gukingira imirima.'
                        : 'Météo agricole, calendrier de culture, suivi des parcelles et académie hors-ligne.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.agriculture),
                label: Text(
                  rn ? 'TANGURA ITEGANYA AGRO' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IteganyaMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<IteganyaPlotNote> notes;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String plotName, String crop, String note) onAddNote;
  final VoidCallback onBackHome;

  const IteganyaMainShell({
    super.key,
    required this.isKirundi,
    required this.notes,
    required this.onLanguageChanged,
    required this.onAddNote,
    required this.onBackHome,
  });

  @override
  State<IteganyaMainShell> createState() => _IteganyaMainShellState();
}

class _IteganyaMainShellState extends State<IteganyaMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IteganyaWeatherScreen(isKirundi: rn),
      IteganyaCalendarScreen(isKirundi: rn),
      IteganyaPlotScreen(
        isKirundi: rn,
        notes: widget.notes,
        onAddNote: widget.onAddNote,
      ),
      IteganyaAcademyScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: const Text('Iteganya Agro', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.cloud_outlined),
            selectedIcon: const Icon(Icons.cloud),
            label: rn ? 'Ikirere' : 'Météo',
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month),
            label: rn ? 'Ibihe' : 'Calendrier',
          ),
          NavigationDestination(
            icon: const Icon(Icons.grass_outlined),
            selectedIcon: const Icon(Icons.grass),
            label: rn ? 'Umurima' : 'Mon champ',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Inyigisho' : 'Académie',
          ),
        ],
      ),
    );
  }
}

class IteganyaWeatherScreen extends StatelessWidget {
  final bool isKirundi;
  const IteganyaWeatherScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Amakuru yo kwimenyereza (hors-ligne). Raba amakuru y’abajejwe ikirere imbere yo gutera.'
                  : 'Données démo hors-ligne. Consultez toujours les bulletins officiels avant de semer.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF0D47A1), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...iteganyaWeatherList.map((w) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(w.region, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                        const Spacer(),
                        Chip(
                          label: Text(w.temp, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${rn ? 'Amahirwe y’imvura' : 'Probabilité de pluie'} : ${w.rainProb}',
                      style: const TextStyle(color: Color(0xFF0277BD), fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text(rn ? w.adviceRn : w.adviceFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

class IteganyaCalendarScreen extends StatelessWidget {
  final bool isKirundi;
  const IteganyaCalendarScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: iteganyaCrops.length,
      itemBuilder: (context, i) {
        final c = iteganyaCrops[i];
        final steps = rn ? c.stepsRn : c.stepsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(c.icon, style: const TextStyle(fontSize: 28)),
            title: Text(rn ? c.nameRn : c.nameFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
            subtitle: Text('${rn ? 'Ikiringo' : 'Cycle'} : ${c.cycle}', style: const TextStyle(fontSize: 12)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: steps
                      .map((s) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(s, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class IteganyaPlotScreen extends StatefulWidget {
  final bool isKirundi;
  final List<IteganyaPlotNote> notes;
  final void Function(String plotName, String crop, String note) onAddNote;

  const IteganyaPlotScreen({
    super.key,
    required this.isKirundi,
    required this.notes,
    required this.onAddNote,
  });

  @override
  State<IteganyaPlotScreen> createState() => _IteganyaPlotScreenState();
}

class _IteganyaPlotScreenState extends State<IteganyaPlotScreen> {
  final _plotCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  int _cropIdx = 0;

  @override
  void dispose() {
    _plotCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final crop = iteganyaCrops[_cropIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'ANDIKA IBIKORWA VYO MU MURIMA' : 'MON CHAMP NUMÉRIQUE (JOURNAL)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _plotCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Izina ry’umurima (urugero: Umurima 01)' : 'Nom de la parcelle (ex: Champ 01)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _cropIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            iteganyaCrops.length,
            (i) => DropdownMenuItem(
              value: i,
              child: Text('${iteganyaCrops[i].icon} ${rn ? iteganyaCrops[i].nameRn : iteganyaCrops[i].nameFr}'),
            ),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _cropIdx = v);
          },
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Igikorwa canke icokwegerwa' : 'Activité ou observation (semis, taches, pluie...)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.save_outlined),
          label: Text(rn ? 'BIKA MU MURIMA' : 'ENREGISTRER DANS LE JOURNAL'),
          onPressed: () {
            final plot = _plotCtrl.text.trim();
            final note = _noteCtrl.text.trim();
            if (note.isEmpty) return;
            widget.onAddNote(
              plot.isEmpty ? (rn ? 'Umurima 01' : 'Champ 01') : plot,
              rn ? crop.nameRn : crop.nameFr,
              note,
            );
            _noteCtrl.clear();
          },
        ),
        const SizedBox(height: 16),
        if (widget.notes.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn ? 'Nta gikorwa kirabikwa.' : 'Aucune note enregistrée pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...widget.notes.map((n) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.grass, color: Color(0xFF2E7D32)),
                  title: Text('${n.plotName} · ${n.crop}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text(n.note),
                ),
              )),
      ],
    );
  }
}

class IteganyaAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const IteganyaAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'INYIGISHO Z’UBURIMYI' : 'ACADÉMIE AGRICOLE (HORS-LIGNE)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 10),
        ...iteganyaLessons.map((l) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Text(l.icon, style: const TextStyle(fontSize: 28)),
                title: Text(rn ? l.titleRn : l.titleFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(rn ? l.bodyRn : l.bodyFr),
              ),
            )),
      ],
    );
  }
}
