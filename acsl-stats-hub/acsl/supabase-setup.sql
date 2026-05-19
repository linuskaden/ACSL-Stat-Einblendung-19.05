-- ============================================================
--  ACSL Football Stats — Supabase Database Setup
--  Kopiere dieses Script in den Supabase SQL Editor und führe es aus
--  supabase.com → Dein Projekt → SQL Editor → New Query
-- ============================================================

-- TEAMS
CREATE TABLE IF NOT EXISTS teams (
  id TEXT PRIMARY KEY,
  label TEXT NOT NULL,
  short TEXT NOT NULL,
  primary_color TEXT DEFAULT '#ffffff',
  secondary_color TEXT DEFAULT '#000000',
  logo_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- PLAYERS
CREATE TABLE IF NOT EXISTS players (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  team_id TEXT REFERENCES teams(id) ON DELETE CASCADE,
  number TEXT NOT NULL,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  position TEXT NOT NULL,
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- GAMES
CREATE TABLE IF NOT EXISTS games (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  home_team_id TEXT REFERENCES teams(id),
  away_team_id TEXT REFERENCES teams(id),
  game_date DATE NOT NULL,
  season TEXT NOT NULL DEFAULT '2025',
  week INTEGER,
  home_score INTEGER DEFAULT 0,
  away_score INTEGER DEFAULT 0,
  status TEXT DEFAULT 'scheduled', -- scheduled | live | finished
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- PLAYER GAME STATS (offense)
CREATE TABLE IF NOT EXISTS player_game_stats (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  game_id UUID REFERENCES games(id) ON DELETE CASCADE,
  player_id UUID REFERENCES players(id) ON DELETE CASCADE,
  team_id TEXT REFERENCES teams(id),

  -- QB Stats
  pass_att INTEGER DEFAULT 0,
  pass_comp INTEGER DEFAULT 0,
  pass_yds INTEGER DEFAULT 0,
  pass_td INTEGER DEFAULT 0,
  pass_int INTEGER DEFAULT 0,

  -- RB Stats
  rush_att INTEGER DEFAULT 0,
  rush_yds INTEGER DEFAULT 0,
  rush_td INTEGER DEFAULT 0,

  -- Receiving Stats (WR/TE/RB)
  rec_targets INTEGER DEFAULT 0,
  rec_catches INTEGER DEFAULT 0,
  rec_yds INTEGER DEFAULT 0,
  rec_td INTEGER DEFAULT 0,

  -- Defense Stats
  def_tackles INTEGER DEFAULT 0,
  def_sacks NUMERIC(4,1) DEFAULT 0,
  def_int INTEGER DEFAULT 0,
  def_ff INTEGER DEFAULT 0,
  def_fr INTEGER DEFAULT 0,
  def_pd INTEGER DEFAULT 0,
  def_td INTEGER DEFAULT 0,

  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(game_id, player_id)
);

-- CAREER STATS VIEW
CREATE OR REPLACE VIEW career_stats AS
SELECT
  p.id AS player_id,
  p.first_name,
  p.last_name,
  p.number,
  p.position,
  p.team_id,
  t.label AS team_label,
  COUNT(DISTINCT s.game_id) AS games_played,
  SUM(s.pass_att) AS pass_att,
  SUM(s.pass_comp) AS pass_comp,
  SUM(s.pass_yds) AS pass_yds,
  SUM(s.pass_td) AS pass_td,
  SUM(s.pass_int) AS pass_int,
  SUM(s.rush_att) AS rush_att,
  SUM(s.rush_yds) AS rush_yds,
  SUM(s.rush_td) AS rush_td,
  SUM(s.rec_catches) AS rec_catches,
  SUM(s.rec_yds) AS rec_yds,
  SUM(s.rec_td) AS rec_td,
  SUM(s.def_tackles) AS def_tackles,
  SUM(s.def_sacks) AS def_sacks,
  SUM(s.def_int) AS def_int,
  SUM(s.def_ff) AS def_ff,
  SUM(s.def_td) AS def_td
FROM players p
LEFT JOIN player_game_stats s ON s.player_id = p.id
LEFT JOIN teams t ON t.id = p.team_id
GROUP BY p.id, p.first_name, p.last_name, p.number, p.position, p.team_id, t.label;

-- Row Level Security (public read, anon write for simplicity)
ALTER TABLE teams ENABLE ROW LEVEL SECURITY;
ALTER TABLE players ENABLE ROW LEVEL SECURITY;
ALTER TABLE games ENABLE ROW LEVEL SECURITY;
ALTER TABLE player_game_stats ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public read teams" ON teams FOR SELECT USING (true);
CREATE POLICY "Public write teams" ON teams FOR ALL USING (true);
CREATE POLICY "Public read players" ON players FOR SELECT USING (true);
CREATE POLICY "Public write players" ON players FOR ALL USING (true);
CREATE POLICY "Public read games" ON games FOR SELECT USING (true);
CREATE POLICY "Public write games" ON games FOR ALL USING (true);
CREATE POLICY "Public read stats" ON player_game_stats FOR SELECT USING (true);
CREATE POLICY "Public write stats" ON player_game_stats FOR ALL USING (true);

-- INSERT DEFAULT TEAMS
INSERT INTO teams (id, label, short, primary_color, secondary_color) VALUES
  ('meduni', 'MedUni Serpents', 'MED', '#04a550', '#FFC200'),
  ('robots', 'TU Robots', 'TUR', '#722899', '#000000'),
  ('beez', 'BOKU Beez', 'BOK', '#FFC200', '#000000'),
  ('tigers', 'WU Tigers', 'WUT', '#3e00ff', '#ff0c00'),
  ('emperors', 'Uni Wien Emperors', 'UWE', '#4CB9FC', '#c1c1c1'),
  ('astros', 'JKU Astros', 'JKU', '#18162F', '#A287BD')
ON CONFLICT (id) DO NOTHING;
