// ============================================================
//  ACSL CONFIG — trage hier deine Supabase-Zugangsdaten ein
//  Zu finden unter: supabase.com → Dein Projekt → Settings → API
// ============================================================

const SUPABASE_URL = 'https://aquqdmyttcsakxavwjvz.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_6l1Y5roLNB1Dzd7HxLj7DQ_8-RRoE71'; // <-- Settings → API → anon public

// ============================================================
//  TEAMS — Farben & Logos
// ============================================================
const TEAMS = {
  meduni: {
    id: 'meduni',
    label: 'MedUni Serpents',
    short: 'MED',
    logo: 'logos/meduni_serpents.png',
    primary: '#04a550',
    secondary: '#FFC200',
    numberColor: '#04a550',
    labelColor: '#04a550',
  },
  robots: {
    id: 'robots',
    label: 'TU Robots',
    short: 'TUR',
    logo: 'logos/tu_robots.png',
    primary: '#722899',
    secondary: '#000000',
    accent: '#c1c1c1',
    numberColor: '#c1c1c1',
    labelColor: '#c1c1c1',
  },
  beez: {
    id: 'beez',
    label: 'BOKU Beez',
    short: 'BOK',
    logo: 'logos/boku_beez.jpg',
    primary: '#FFC200',
    secondary: '#000000',
    numberColor: '#FFC200',
    labelColor: '#FFC200',
  },
  tigers: {
    id: 'tigers',
    label: 'WU Tigers',
    short: 'WUT',
    logo: 'logos/wu_tigers.png',
    primary: '#3e00ff',
    secondary: '#ff0c00',
    accent: '#3fa8f4',
    numberColor: '#ffffff',
    labelColor: '#3fa8f4',
  },
  emperors: {
    id: 'emperors',
    label: 'Uni Wien Emperors',
    short: 'UWE',
    logo: 'logos/emperors.png',
    primary: '#4CB9FC',
    secondary: '#c1c1c1',
    numberColor: '#4CB9FC',
    labelColor: '#4CB9FC',
  },
  astros: {
    id: 'astros',
    label: 'JKU Astros',
    short: 'JKU',
    logo: 'logos/astros.png',
    primary: '#18162F',
    secondary: '#A287BD',
    accent: '#E54810',
    numberColor: '#A287BD',
    labelColor: '#A287BD',
  },
};

const POSITIONS = ['QB', 'RB', 'WR', 'TE', 'OL', 'DL', 'LB', 'CB', 'S', 'K', 'P'];
const OFFENSE_POSITIONS = ['QB', 'RB', 'WR', 'TE', 'OL'];
const DEFENSE_POSITIONS = ['DL', 'LB', 'CB', 'S'];
