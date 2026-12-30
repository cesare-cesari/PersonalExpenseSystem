# Sistema di Gestione delle Spese Personali e del Budget

Programma console in C++ con database SQLite per registrare le spese,
organizzarle per categoria e controllare i budget mensili.

## Requisiti
- Compilatore g++ con supporto C++17
- SQLite 3 (programma `sqlite3` e libreria di sviluppo)

Su Ubuntu o WSL:

```
sudo apt install g++ sqlite3 libsqlite3-dev
```

## Librerie utilizzate
- Librerie standard C++ (iostream, string)
- SQLite3

## Istruzioni
Eseguire i comandi dalla cartella principale del progetto.

1. Creare il database (solo la prima volta):
```
sqlite3 spese.db ".read sql/database.sql"
```
2. Compilare:
```
g++ -std=c++17 src/main.cpp -lsqlite3 -o spese
```
3. Avviare:
```
./spese
```
