PRAGMA foreign_keys = ON;

CREATE TABLE categorie (
  id INTEGER PRIMARY KEY,
  nome TEXT NOT NULL UNIQUE COLLATE NOCASE CHECK (length(trim(nome)) > 0)
  );

CREATE TABLE spese(
  id INTEGER PRIMARY KEY,
  data DATE NOT NULL CHECK( data IS date( data, '+0 days')),
  import_cent INTEGER NOT NULL CHECK (import_cent > 0),
  categoriaID INTEGER NOT NULL,
  descrizione VARCHAR(500),
  FOREIGN KEY (categoriaID) REFERENCES categorie(id)
  );

CREATE TABLE budget(
  id INTEGER PRIMARY KEY,
  mese TEXT NOT NULL CHECK (mese IS strftime('%Y-%m', mese || '-01')),
  categoriaID INTEGER NOT NULL,
  import_cent INTEGER NOT NULL CHECK(import_cent > 0),
  UNIQUE (mese, categoriaID),
  FOREIGN KEY (categoriaID) REFERENCES categorie(id)
  );


-- Esempi inserimento dati

INSERT INTO categorie (nome) VALUES ('Alimentari'), ('Trasporti');

INSERT INTO spese (data, import_cent, categoriaID, descrizione) VALUES
  ('2025-01-15', 32000, 1, 'Spesa mensile'),
  ('2025-01-20', 12000, 2, 'Abbonamento');

INSERT INTO budget (mese, categoriaID, import_cent) VALUES
  ('2025-01', 1, 30000),
  ('2025-01', 2, 15000);
