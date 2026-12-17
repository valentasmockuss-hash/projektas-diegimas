# Studentų pažymių apdorojimo programa v3.0

Autorius – Valentas Mockus.

Programa sukurta v1.5 versijos pagrindu. Šioje versijoje
pridėtas programos diegiklis ir dinaminė biblioteka.

## Realizuotas funkcionalumas

| Funkcionalumas | Realizacija |
|---|---|
| Programos diegiklis | Inno Setup |
| Diegimo failas | Setup.exe |
| Administratoriaus teisės | Windows manifestas |
| Darbalaukio nuoroda | Valentas-Mockus |
| Start meniu nuoroda | VU → Valentas-Mockus |
| Dinaminė biblioteka | balai.dll |
| Programavimo kalba | C++17 |

## Diegimo instrukcija

1. GitHub Releases skiltyje pasirinkti v3.0 versiją.
2. Atsisiųsti Setup.exe.
3. Paleisti atsisiųstą failą.
4. Jei prašoma, patvirtinti administratoriaus teises.
5. Paspausti Install ir palaukti diegimo pabaigos.
6. Paspausti Finish.

Programa įdiegiama į:

`C:\Program Files\VU\Valentas-Mockus`

Diegimo metu sukuriamos nuorodos darbalaukyje bei
Start meniu VU aplanke.

## Naudojimosi instrukcija

Programa paleidžiama naudojant darbalaukio nuorodą
Valentas-Mockus arba Start meniu.

| Pasirinkimas | Funkcija |
|---|---|
| 1 | Įvesti studentą |
| 2 | Parodyti rezultatus |
| 3 | Generuoti studento pažymius |
| 4 | Skaityti duomenis iš failo |
| 5 | Išsaugoti rezultatus faile |
| 6 | Generuoti studentų failą |
| 7 | Suskirstyti studentus į grupes |
| 8 | Atlikti spartos tyrimą |
| 0 | Baigti programą |

### Veikimo pavyzdys

1. Pasirinkti 4.
2. Pasirinkti 1 (vector).
3. Įvesti failo pavadinimą strategiju_testas.txt.
4. Pasirinkti 2 rezultatų peržiūrai.
5. Pasirinkti 3 abiem skaičiavimo būdams.
6. Pasirinkti 1 rikiavimui pagal pavardę.

## Dinaminė biblioteka

Sukurta balai.dll biblioteka, kurioje realizuota
skaiciuotiBala funkcija.

Galutinis balas apskaičiuojamas pagal formulę:

Galutinis = 0,4 × ND rezultatas + 0,6 × egzaminas.

Biblioteka prijungiama naudojant CMake.
Diegimo metu ji įrašoma kartu su studentai.exe.

## Administratoriaus teisės

Naudojamas studentai.manifest failas su
requireAdministrator nustatymu, todėl programa
reikalauja administratoriaus teisių.

## Kompiliavimas iš pradinio kodo

Reikalingos CMake, MinGW ir Inno Setup programos.

```powershell
cmake -S . -B build -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 2
```

Diegikliui sukurti naudojamas Inno Setup kompiliatorius
ir setup.iss failas.

Sugeneruotas diegiklis: dist/Setup.exe.

## Programos pašalinimas

Programą galima pašalinti per Windows nustatymų
įdiegtų programų sąrašą pasirinkus Studentai - Valentas Mockus.