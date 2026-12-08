# War at Sea – spelling review (2026-12-08)

**Status:** the clear typos below were fixed on branch `fix/spelling`. Still
open: items marked "Check", the
`PRU_Freikoprs_...` brigade ID, portrait file names (`Unit_GBR_Bentick`,
`Unit_PRU_Mecklemburg`, `Unit_RUS_Gudivich`), `location = "Trapzon"`, and the
comment-only typos in section 5.

`file:line` is the first place each word appears.
"Confident" means a clear typo; "Check" means it looks wrong but may be a
deliberate historical or foreign spelling.

## 1. Breaks something in-game

| Where | Problem |
| --- | --- |
| `history/oob/POR_1805.txt:33` | `leader = "Manuel Baccelar"`, but the leader is defined as `"Manuel Pinto de Morais Bacelar"` (`common/leaders/POR.txt:27`). The army starts with no leader. |
| `common/countries/France.txt:65` | `"Quatorze JuilletArgonaute"`: a missing `" "` merges two ship names into one. Should be `"Quatorze Juillet" "Argonaute"`. |

Other OOB leader names that don't match any leader (a name mismatch, not a typo,
but the leader still won't be assigned). **Fixed:** the other five were renamed
to the defined names, and leaders were added for Cervellon, Hadzi-Mustafa and
Mehmet Pasha (`SPA.txt` 55202, `TUR.txt` 63055-63056):
`NDS_1805:10 "Conde de Damas"` (defined as "Conde Roger de Damas"),
`SPA_1805:27 "Conde de Cartaojal"`, `SPA_1805:104 "Marques de Camposagrado"`,
`SPA_1805:593 "Don Federico Gravina"`, `SPA_1805:1013 "Conde de Cervellon"`,
`TUR_1805:140 "Hadzi-Mustafa"`, `TUR_1805:158 "Mehmet Pasha"`, `TUR_1805:561 "Bekir"` (defined as "Bekir Bey").

## 2. Localisation (`localisation/WaS.csv`)

| Text | Fix | Notes |
| --- | --- | --- |
| `Quartresième Rang` (every `*_Fourth_Rank_SOL_1805` row, French column) | `Quatrième Rang` | Confident, 45 rows |
| `PORTUGESE` (header) | — | Also misspelled in Paradox's own files; leave it |

## 3. Names shown in-game (armies, fleets, units, leaders)

| Text | Fix | Where |
| --- | --- | --- |
| Gangeblov **rigade** | Brigade | `history/oob/RUS_1805.txt:876` |
| **Divison** (4×) | Division | `history/oob/GBR_1805.txt:649` |
| **Regimet** (3×) | Regiment | `history/oob/FRA_1805.txt:1503` |
| **Freikoprs** | Freikorps | `common/brigades/Prussia.txt:39` |
| **Nachstub** | Nachschub | `history/oob/AUS_1805.txt:236` |
| **Reintende** | Reitende | `history/oob/AUS_1805.txt:88` |
| **Wallachishe** / Wallachisch / Walachische | pick one (Walachische) | `history/oob/AUS_1805.txt:839, 852, 879` |
| **Gronoble** | Grenoble | `history/oob/FRA_1805.txt:1601` |
| **Novogorod** | Novgorod | `history/oob/RUS_1805.txt:1533` |
| **Zeuta** | Ceuta | `history/oob/SPA_1805.txt:371` |
| **Mallorcal** | Mallorca | `history/oob/SPA_1805.txt:1099` |
| **Bolgaria** | Bulgaria | `history/oob/TUR_1805.txt:174` |
| **Trapzon** | Trabzon | `history/oob/TUR_1805.txt:383` |
| **Morrocan** / **Marrocan** | Moroccan | `history/oob/MAR_1805.txt:78, 120` |
| **Tuniz** / **Tunizian** | Tunis / Tunisian | `history/oob/TUN_1805.txt:10, 70` |
| **Korteneaer** | Kortenaer | `history/oob/NED_1805.txt:71` |
| **Aldercreutz** | Adlercreutz | `history/oob/SWE_1805.txt:145` |
| **Gavisini** vs Gavasini | make consistent | `history/oob/AUS_1805.txt:627` vs `common/leaders/AUS.txt:585` |
| **Duisberg** | Duisburg | oob |
| **Walkeren** | Walcheren | oob |
| **Pommeranian** | Pomeranian | oob |
| **Bentick's** | Bentinck's | `history/oob/GBR_1805.txt` |
| **Reuterfkiold's** | Reuterskiöld's | `history/oob/SWE_1805.txt` |
| **Phelomena** / **Phillipa** | Philomena / Philippa | oob |
| **Friedriech** | Friedrich | `common/leaders/MEK.txt:4` |
| **Whilhelm** | Wilhelm | `common/leaders/HES.txt:3` |
| **ohan** Henrik Nauckhoff | Johan | `common/leaders/SWE.txt:318` |
| **Mecklemburg** | Mecklenburg | `common/leaders/PRU.txt:170` |
| **Gudivich** | Gudovich | `common/leaders/RUS.txt:177` |
| **Mustifa** | Mustafa | `common/leaders/TRI.txt:61` |

Check: Fertch (`RUS_1805:882`, Kertch?), Langeon (`FRA_1805:1058`, Langeron?), Swizzere, Civilianos.

## 4. Ship names (`common/countries/*.txt`)

### Britain
| Text | Fix | Line |
| --- | --- | --- |
| Conqeror | Conqueror | 83 |
| Dreadnough | Dreadnought | 49 |
| Norhumberland | Northumberland | 50 |
| Penbrocke | Pembroke | 55 |
| Mommouth | Monmouth | 56 |
| Viligant | Vigilant | 56 |
| Cescent | Crescent | 72 |
| Ephrates | Euphrates | 65 |
| Alcemene | Alcmene | 70 |
| Andomache | Andromache | 73 |
| Agamenon | Agamemnon | 83 |
| Raisonable | Raisonnable | 83 |
| Wexmouth | Weymouth | 83 |
| Cambrion | Cambrian | 83 |
| Undauted | Undaunted | 61 |
| Scamonder | Scamander | 66 |
| Caernavon | Caernarvon | 81 |
| Euroras | Eurotas | 65 |
| Haslarr | Haslar | 75 |
| Livinia | Lavinia | 59 |
| Chiffone | Chiffonne | 71 |
| Oriflam | Oriflamme | 80 |
| Wolsely | Wolseley | 83 |

Check: Circes (71), Pearlen / Nayaden (61), Catwalk / Ballinock (83), Halmark (79).

### France
Invicible → Invincible (78), Switfsure → Swiftsure (78), Fougeux → Fougueux (78),
Dugay → Duguay (78), Cannonière → Canonnière (78), Muirion → Muiron (72).
Check: Hébée / Niobée / Circée / Floré (Hébé, Niobé, Circé, Flore).

### Spain (line 60 unless noted)
San fellipe → San Felipe, Vencelor → Vencedor, Dichroso → Dichoso,
Trionfante → Triunfante, Hermangildo → Hermenegildo, Gaillardo → Gallardo,
Santelmo → San Telmo, Solidad → Soledad (62), Nepocumo → Nepomuceno (64).
Check: Asencion (62), Andalousia (62), Velosa, Nautze, Silicea, Montans.

### Holland (line 52 unless noted)
Barnevedlt → Barneveldt, Haarlam → Haarlem, Henkhuisen → Enkhuizen,
Monikendam → Monnickendam, Vervachting → Verwachting, Iriene → Irene,
Schickverwekker → Schrikverwekker, Korkenaar → Kortenaer (51), Wilhem → Wilhelm (50).

### Denmark
Konprinds → Kronprins (45), Aveprinds → Arveprins (45), Trekoner → Trekroner (46),
Wilhemina → Wilhelmina (48), Danebrogge → Dannebroge (49),
Infodstretten → Indfødsretten (49), Ebentzer → Ebenezer (49),
Nordsjerna → Nordstjernen (44), Seijeren → Sejeren (49).
Check: Frederickwaern / Frederickswaern (Fredriksværn), Ditmarschen / Ditmarsken.

### Sweden
Jarammas → Jarramas (38), Rättuisan → Rättvisan (37),
Riksenstander → Riksens Ständer (37), Snaresvend → Snarensvend (39).

### Russia
Autroil → Avtroil (59), Ryodor → Fyodor (52), Cafael → Rafael (62),
Stralitat → Stratilat (56), Svyastoslav → Svyatoslav (51),
Twerday → Tverdyi (62), Tickvinskaya → Tikhvinskaya (56).
Check: Vomislav, Ytoslav, Spyesttunyi, Ispapedsik, Varachael, Altsinoe.

### Portugal
Tritao → Tritão (53).

## 5. Comments only (not visible in-game)

Indpendent → Independent (`Britain.txt:10`, 5×), Amseterdam, Athense, Scilies
(also in `history/oob/NAP_1805.txt` header), Cardif, Brugges, Brusselles,
Mediterenean (`Bavaria.txt:24`), Batlic (`Prussia.txt:34`), "Saint Petersbru",
Sevastapol, Limeric, Bayone, Cario, Kronstad, Termesvar (Temesvár),
Silstra (Silistra), Vasalage (Vassalage), Algeries, Morroco (also the filename
`common/brigades/Morroco.txt`).

Not checked: Turkish, Egyptian and Persian names; I can't judge their spelling.
