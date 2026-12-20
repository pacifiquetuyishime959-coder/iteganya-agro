class IteganyaWeather {
  final String region;
  final String temp;
  final String rainProb;
  final String adviceFr;
  final String adviceRn;

  const IteganyaWeather({
    required this.region,
    required this.temp,
    required this.rainProb,
    required this.adviceFr,
    required this.adviceRn,
  });
}

class IteganyaCrop {
  final String id;
  final String icon;
  final String nameFr;
  final String nameRn;
  final String cycle;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const IteganyaCrop({
    required this.id,
    required this.icon,
    required this.nameFr,
    required this.nameRn,
    required this.cycle,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class IteganyaLesson {
  final String icon;
  final String titleFr;
  final String titleRn;
  final String bodyFr;
  final String bodyRn;

  const IteganyaLesson({
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.bodyFr,
    required this.bodyRn,
  });
}

const List<IteganyaWeather> iteganyaWeatherList = [
  IteganyaWeather(
    region: 'Plaine de l’Imbo (Démo)',
    temp: '24°C - 31°C',
    rainProb: '50 %',
    adviceFr: 'Surveiller le drainage des parcelles basses et éviter de semer dans l’eau stagnante.',
    adviceRn: 'Kurikirana imigende y’amazi mu mirima yo hasi kandi wirinde gutera mu mazi yitsindagiye.',
  ),
  IteganyaWeather(
    region: 'Plateaux Centraux (Démo)',
    temp: '17°C - 25°C',
    rainProb: '60 %',
    adviceFr: 'Pluies modérées attendues. Entretenir les haies anti-érosives et vérifier les feuilles.',
    adviceRn: 'Imvura isanzwe iritezwe. Sibura imigende irwanya inkukura kandi urabe ibibabi.',
  ),
  IteganyaWeather(
    region: 'Nord / Ngozi (Démo)',
    temp: '16°C - 24°C',
    rainProb: '45 %',
    adviceFr: 'Humidité matinale favorable aux maladies fongiques. Surveiller les haricots.',
    adviceRn: 'Ubuhehere mu gitondo burashobora gutera indwara z’ibibabi. Raba neza ibishimbo.',
  ),
];

const List<IteganyaCrop> iteganyaCrops = [
  IteganyaCrop(
    id: 'haricot',
    icon: '🫘',
    nameFr: 'Haricot (Ibishimbo)',
    nameRn: 'Ibishimbo',
    cycle: '75 - 90 jours',
    stepsFr: [
      '1. Préparation du sol et apport de compost bien décomposé.',
      '2. Choix de semences saines et adaptées à la localité.',
      '3. Semis dès l’installation régulière des pluies.',
      '4. Désherbage et surveillance des taches sur les feuilles.',
      '5. Récolte et séchage complet avant stockage.',
    ],
    stepsRn: [
      '1. Gutegura isi no gushiramwo ifumbire iboze neza.',
      '2. Guhitamwo imbuto nziza zihanganira ikirere.',
      '3. Gutera mu gihe imvura imaze gufata neza.',
      '4. Kubagara no kuraba neza amabara ku bibabi.',
      '5. Gusarura no kwanika neza imbere yo kubibika.',
    ],
  ),
  IteganyaCrop(
    id: 'mais',
    icon: '🌽',
    nameFr: 'Maïs (Ibigori)',
    nameRn: 'Ibigori',
    cycle: '110 - 130 jours',
    stepsFr: [
      '1. Labour et mise en place de courbes de niveau si terrain en pente.',
      '2. Semis en lignes avec espacement adapté.',
      '3. Paillage pour conserver l’humidité en cas de pause pluviométrique.',
      '4. Surveillance des ravageurs et signalement rapide si nécessaire.',
      '5. Récolte à maturité complète et stockage au sec.',
    ],
    stepsRn: [
      '1. Kurima no guca imigende irwanya inkukura ku misozi.',
      '2. Gutera ku mirongo hagenwe ikirere.',
      '3. Gusasa ivyatsi kugira isi igume ibitse amazi.',
      '4. Kuraba neza udukoko no kumenyesha umuhinga.',
      '5. Gusarura ibigori bihiye neza no kubibika ahantu humye.',
    ],
  ),
  IteganyaCrop(
    id: 'manioc',
    icon: '🌿',
    nameFr: 'Manioc (Imyumbati)',
    nameRn: 'Imyumbati',
    cycle: '9 - 12 mois',
    stepsFr: [
      '1. Choisir des boutures saines (sans signes de mosaïque).',
      '2. Planter sur des billons pour éviter l’excès d’eau.',
      '3. Désherber régulièrement durant les premiers mois.',
      '4. Surveiller la coloration des feuilles et consulter un agronome si doute.',
    ],
    stepsRn: [
      '1. Guhitamwo imigozi y’imyumbati idafise indwara.',
      '2. Gutera ku mitumba kugira amazi ntatsindagire.',
      '3. Kubagara kenshi mu mezi ya mbere.',
      '4. Kuraba ibara ry’ibibabi no kubaza umuhinga.',
    ],
  ),
];

const List<IteganyaLesson> iteganyaLessons = [
  IteganyaLesson(
    icon: '⛰️',
    titleFr: 'Lutter contre l’érosion',
    titleRn: 'Kurwanya inkukura',
    bodyFr: 'Installer des haies anti-érosives, pratiquer le paillage et éviter de laisser le sol nu sur les pentes.',
    bodyRn: 'Tera ibiti birwanya inkukura, sasa ivyatsi kandi wirinde gusiga isi igaragara ku misozi.',
  ),
  IteganyaLesson(
    icon: '💧',
    titleFr: 'Conserver l’humidité (sécheresse)',
    titleRn: 'Kubika amazi mu mirima',
    bodyFr: 'Le paillage et l’apport de matière organique aident le sol à retenir l’eau plus longtemps.',
    bodyRn: 'Gusasa ivyatsi no gushiramwo ifumbire bituma isi iguma ibitse amazi igihe kirekire.',
  ),
  IteganyaLesson(
    icon: '🔍',
    titleFr: 'Surveiller les maladies',
    titleRn: 'Gukurikirana indwara z’ibiterwa',
    bodyFr: 'Photographier les symptômes et consulter un agronome avant d’appliquer tout traitement.',
    bodyRn: 'Fata ifoto y’ibimenyetso uze uyereke umuhinga imbere yo gukoresha imiti.',
  ),
];
