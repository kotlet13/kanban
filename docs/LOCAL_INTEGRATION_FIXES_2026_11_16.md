# Lokalni popravki po skupnem Mac pregledu — 16. november 2026

Uporabnik je po skupnem pregledu naročil »ok odpravi neskladja«. Spodnji
popravki so lokalni; prejšnji izidi in števci ostanejo v
[poročilu 14. novembra](LOCAL_INTEGRATION_MAC_2026_11_14.md).

## Produktna popravka

- Lokalna SQLite schema 12 dovoljuje oba konkretna razloga povezave naslednika:
  `definitive_rejection` in `record_policy_upgrade`. Prej je koda zapisovala drugi
  razlog, tabela schema 11 pa ga je zavračala. Migracija 11 → 12 atomarno prenese
  obstoječe povezave v tabelo z dopolnjeno omejitvijo. Nespremenljivi šifrirani
  zahtevki ostanejo nedotaknjeni; enoličnost povezav in zavračanje drugih razlogov
  ostaneta. Starejše migracije ustvarijo aktualno tabelo. Preverjanje zavrnitve,
  podpisov in pravic v `reauthorizeRejectedPolicyBatch` ni spremenjeno.
- Koordinator polne sinhronizacije zdaj hrani identiteto svojega izvajanja.
  Zahteva novega računa počaka, da se staro delo zaključi, nato preveri še vedno
  veljavno generacijo seje in začne svoje delo. Rezultata starega računa ne
  prevzame in svoje zahteve ne izgubi ob zaključku starega koordinatorja.
  Združevanje zahtev iste identitete in delne notranje sinhronizacije ostaneta.

## Popravki testov

Finančna priprava je imela popolno stanje domene, ni pa imela potrditvenega
posnetka `crypto_domain_checkpoints`, ki ga zahteva resnični payment snapshot.
Dodano je izrecno sintetično dokazilo, vezano na isti head; to ni test overjanja
njegovega podpisa. Prekinitev po atomarnem prehodu kazalcev se zdaj sproži ob
prvem content pull, saj preflight brez čakajočih odvisnosti pravilno preskoči
finančno politiko.

Kontrole menjave računa opazujejo objavljeno novo identiteto, preden sprostijo
zadržano staro delo. Nova prijava namreč čaka na koordinator. Vsi dodani prehodi
imajo sprostitev testne zapore tudi ob napaki. Test ročne sinhronizacije uporablja
referenco prvotnega FakeTransport, namesto da bi njegov koordinirani ovoj
pretvarjal nazaj v FakeTransport.

Dodatne stare kontrole stanja so bile usklajene z razliko med preverjanjem dostopa
in dejanskim prenosom ter z združevanjem sočasnih zahtev. Sprememba pričakovanja
ne ustvari lažnega časa uspeha. Popravljena so tudi tri pričakovanja verzije baze.

## Izvedeni dokazi in meje

- 13 ciljnih podatkovnih kontrol PASS: naslednik zavrnjenega zapisa, dejanska
  datotečna migracija 11 → 12, ohranitev vrstic/enoličnosti/ponovnega odprtja,
  rollback ob neveljavnem podatku in vseh osem kontrol prehoda kazalcev.
- 3 kontrole napak v ozadju in menjave računa PASS.
- 18 kontrol PASS v razširjenem prvem sklopu: šifrirana lokalna vrsta, migracija
  schema 6, krmilnik sinhronizacije in štiri kontrole njenega stanja.
- 2 dodatni kontroli stanja PASS pri ciljni ponovitvi; migracija schema 5 PASS.
- Skupaj doslej 37 različnih PASS; tri dodatne kontrole stanja imajo zadnji
  izvedeni izid FAIL, njihov končni popravek še ni izveden. Ročna sinhronizacija
  je popravljena, a zaradi zgodovinskega STOP3 še ni ponovljena.
- Celotna analiza: 0 napak, 0 opozoril, 650 predhodnih informacij. Izhod analize
  je zaradi informacij še vedno 1.

Pri širšem pregledu sta prvi dve kontroli napačno predpostavljali, da preverjanje
zmožnosti ne vrže napake; ena je čakala na zadržano delo. Timeout po 30 s je
zahteval ustavitev samo preverjenega testnega procesa PID 92640. Drugi kontrolni
tek je razkril pričakovan čas prenosa pred samim prenosom in napačno pričakovano
izjemo starega koordinatorja. Pri tretjem zagonu je pripravljalni Python popravek
odpovedal, ukaz za test pa se je vseeno izvedel. Ta napaka izvajanja je ohranjena
in šteje kot tretji poskus, ne kot nov krog. Popravki so nato dejansko zapisani;
za eno dodatno izvedbo teh treh kontrol in ročne sinhronizacije je zahtevana
izrecna izjema uporabnika po AGENTS.md. Do odgovora jih ne ponavljamo.

Zgodovinski vrtnarski feedback STOP3 ni vključen. Ni novega HTTP scenarija,
namestitve ali zagona aplikacije, posega v native Keychain, iPhone, strežnik,
produkcijo ali trgovino. Gradnja iz 14. novembra ne vsebuje današnjih popravkov.
Ni commita ali pusha. Fizična Mac/iPhone potrditev in pripravljenost za izdajo
še nista potrjeni.

Dokazi: `build/qa/integration-fixes-20261116/` — izvorni manifest pred delom,
`changes.diff`, končne kopije spremenjenih datotek, vsi JSONL dnevniki,
`test-ledger.json`, analiza in zapis ciljne ustavitve testnega procesa.

## 22. november — rezultati štirih dodatnih zagonov

Uporabnik je odobril po en dodaten zagon vsakega od štirih testov. Vseh
11 datotek zadnjega popravka se je ujemalo s shranjenim manifestom. Vsak
Flutterjev proces je izvedel natanko en poimensko izbran test.

| Kaj je preveril test | Izid |
| --- | --- |
| Neuspešno prvo preverjanje in delna sinhronizacija ohranita prazen čas zadnjega uspešnega prenosa. | PASS |
| Ob menjavi računa, ponovnem odprtju in odjavi pripada zgodovina sinhronizacije trenutni seji. | PASS |
| Pozni zaključek prejšnjega računa ne obnovi njegovih časov v novem računu. | PASS |
| Ročna sinhronizacija in prikaz napake po simuliranem izpadu omrežja. | FAIL |

Pri četrtem testu je prvi uspešen ročni prenos počistil prejšnjo napako.
Naslednji prenos je po simuliranem izpadu zabeležil `network`. Na vrstici
183 je test pričakoval, da bo dodatni podatek krmilnika o napaki prazen.
Dejansko je vseboval `network`. Krmilnik po zaključku celotnega prenosa
objavi napako iste seje. Sorodna kontrola v
`collaboration_sync_controller_test.dart` za tak zaključek prav tako
pričakuje `network`. Prikaz na napravi v teh štirih zagonih ni bil merjen.

Skupaj s 37 različnimi uspešnimi kontrolami s 16. novembra je zadnji
izid tega sklopa 40 PASS in 1 FAIL. Vsi štirje ukazi, dnevniki in posamezni
izidi so v `build/qa/integration-followup-20261122/`.

Za ročni preizkus sta pripravljeni dve kopiji aktualnega izvora za Mac.
Vsaka ima svoj identifikator aplikacije in skupino Keychain. Testna povezava
je omejena na lokalni strežnik `127.0.0.1:57881`. Načrt in popis
662 vhodnih datotek na kopijo sta v `build/qa/mac-pair-20261122/`.
Priklopljeni iPhone 11 ima nameščeno Jivie 1.11.18 (50). Za prihodnjo meritev
je v `build/qa/iphone-opening-20261122/` pripravljen aktualen posnetek
679 vhodnih datotek z vključeno diagnostiko. To je priprava izvora. Gradnja
in namestitev kandidatov ter ročni scenarij še čakajo.

Pozneje istega dne je uporabnik za fizični preizkus izbral obstoječi Mac
testni račun in iPhone v prostoru `test_gosp`. Na iPhone je bila nameščena
aktualna podpisana diagnostična gradnja. Sistemsko obvestilo je prispelo,
prvo odpiranje pravega opravila v zvončku je trajalo 58,657 ms.
[Fizična meritev](TASK_REMINDER_RECIPIENTS_2026_11_05.md#22-november--fizično-odpiranje-opravila-iz-zvončka).

### Popravljeni test ročne sinhronizacije

Po uporabnikovi odobritvi je bil enkrat zagnan samo četrti test. Uspešna ročna
sinhronizacija je počistila prejšnjo napako. Ob poznejšem simuliranem izpadu
sta repozitorij in krmilnik javila `network`. Test je uspel. S tem ima vseh
41 različnih kontrol tega sklopa zadnji izid PASS. Predhodni izid je ohranjen
v prvotnem dnevniku, novi pa v
`build/qa/integration-followup-20261122/manual-network-corrected.jsonl`.

## 23. november · Zagon šifrirane baze na iPhonu po prehodu na shemo 12

Na fizičnem iPhonu 11 je bila odprta Jivie 1.11.18 (50). Že pred Planerjem je
prikazala »Obnova celotne namestitve«. Po enem kliku na »Poskusi znova« je
sporočilo ostalo. Lokalni dnevnik namestitve je imel fazo `complete`, baza je
bila prisotna. Fizični zaslon in filtrirani sistemski zapis nista prikazala
kode izjeme. Različice baze na telefonu nismo neposredno prebrali.

Na šifrirani testni bazi je izvor prav te gradnje reproduciral napako. Drift
je bazo uspešno nadgradil z 11 na 12. Naslednji zagon je v
`LocalVaultSnapshot.check` vrnil `vault_schema_unsupported`, ker je preverjanje
še vedno dovoljevalo največ 11. Po popravku Drift in preverjanje šifrirane
baze uporabljata isto konstanto. Preizkus ponovnega zagona je prebral stare
podatke in nov zapis sheme 12 z istim ključem, tudi ob eni preostali datoteki
v začasni mapi iOS. Ločen preizkus sheme 13 je ohranil zavrnitev in enake
bajte baze. Uspela sta tudi odprtje starejše sheme 10 in preverjanje odziva na
poškodovan arhiv. Dnevniki so v `build/qa/iphone-vault-cold-start-20261123/`.

### Namestitev in dva zagona na fizičnem iPhonu

23. novembra je iPhone 11 prejel eno podpisano nadgradnjo običajne aplikacije
Jivie 1.11.18 (50). Gradnja izhaja iz istega izvora kot namestitev 22. novembra
in vključuje samo popravek preverjanja sheme. Vseh šest datotek v mapah
Documents in Preferences se je pred prvim zagonom bajtno ujemalo z varnostno
kopijo. Po namestitvi je Jivie odprla Utrip in nato z dotikom zavihek Planer.
Po zaustavitvi procesa in drugem hladnem zagonu je Planer znova prikazal
Opravila. V obeh primerih je prikazal »Dostop je preklican«, kar ustreza
predhodnemu odvzemu članstva v testnem prostoru. Dokaz je v
`build/qa/iphone-vault-install-20261123/physical-outcome.json`.
