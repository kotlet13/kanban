# Skupno lokalno preverjanje na Macu — 14. november 2026

Dopolnitev 16. novembra: [lokalni popravki in nove ciljne kontrole](LOCAL_INTEGRATION_FIXES_2026_11_16.md).
Spodnji izidi ostanejo zgodovinski zapis prvotnega skupnega pregleda.

Uporabnik je naročil skupno preverjanje zadnjih sprememb in lokalne teste na
Macu. iPhone ostane za pozneje. **Prvi integracijski pregled je izveden, skupno
stanje pa ni brez odprtih napak in ni potrjeno za izdajo.**

## Obseg in izidi

Zamrznjenih je 2.270 sledljivih in nesledljivih izvornih/dokumentacijskih datotek
trenutnega delovnega drevesa. Preverjanje vključuje finance, vrt, dostop,
sinhronizacijo, obvestila, opomnike in povezane namizne zaslone. To je izbran
skupni sklop 49 Flutter testnih datotek, ne celotna testna zbirka repozitorija.

| Preverjanje | Končni izid |
| --- | --- |
| 449 različnih izbranih Flutter kontrol | 438 PASS, 8 FAIL, 1 BLOCKED, 2 SKIP |
| Celotna analiza delovnega drevesa | 0 napak, 0 opozoril, 650 informacij |
| Skupni prevodi in zaklenjene odvisnosti | Generiranje PASS, bajti prevodov in lockfiles nespremenjeni |
| PHP besedila obvestil | 522 kontrol PASS |
| PHP besedila opomnikov | 128 kontrol PASS |
| Nov lokalni HTTP tok z dvema računoma | PASS po odpravi manjkajoče testne nastavitve; zgodovina ohranjena |
| Native macOS release prevajanje | PASS, nepodpisano, brez namestitve/zagona |

`flutter analyze` zaradi informacij še vedno vrne neničelni izhod; to ni
»No issues found« za celoten projekt. Ozka analiza novega HTTP pripomočka je
brez ugotovitev. Dva preskočena testa sta opt-in finančna slikovna zajema.
Zgodovinski vrtnarski feedback/capture STOP3 je izrecno izločen iz tega kroga;
ni postal PASS in ni v zgornjih 449 kontrolah.

## Kaj je bilo popravljeno pri preverjanju

Produktna koda, strežniška koda, platformne identitete in odvisnosti niso
spremenjene. Spremenjenih je 13 testnih oziroma diagnostičnih datotek:

- Pet nadomestnih `VerifiedScopeHead` implementacij ima manjkajoči getter;
  testni `refreshLocal` sprejme in posreduje `scopeIds`.
- Diagnostična predloga uporablja veljavne paketne uvoze tudi iz mape `tools`;
  odstranjen je en neuporabljen testni uvoz. S tem je odpravljenih prvotnih
  17 analiznih napak in dve opozorili.
- Testi izrecno pripravijo neodvisni imenik članov, sintetično povezovalno mejo,
  osebni katalog in lokalni gospodinjski UI. Projektni test uporablja dejanski
  meni urejanja. Test ponovnega fokusa ne čaka na ukinjeno nepotrebno objavo
  lokalnega stanja ter preveri dejanski 30-sekundni rok.

Prvi skupni tek: 428 PASS / 19 FAIL / 2 SKIP. Poznejši teki so omejeni na
neuspešne kontrole s konkretno popravljeno nastavitvijo. Uspehov se ne sešteva
čez ponovitve; končna razpredelnica uporablja identiteto datoteke in testa.

## Potrjena napaka in odprte kontrole

1. **Potrjena produktna napaka pri obnovi zavrnjenega šifriranega zapisa.**
   `crypto_sync_repository.dart` pri `reauthorizeRejectedPolicyBatch` uporablja
   `reconciliationReason: 'record_policy_upgrade'`, medtem ko
   `crypto_sync_schema.dart` tabela `crypto_outbox_reconciliations` dovoljuje
   samo `CHECK(reason='definitive_rejection')`. Pravi SQLite zato zavrne zapis,
   še preden test doseže načrtovano preverjanje povrnitve transakcije. Oba dela
   sta že v HEAD pred tem pregledom. Napaka ni popravljena ali pripisana
   novembrski prenovi vrtov/financ. Nadaljevanje mora upoštevati tudi že
   obstoječe lokalne baze, ohranitev revizij/dokazov in atomarnost.
2. **Pet testov prehoda projekcijskih kazalcev ostaja FAIL.** Po popravku
   prevajanja in izrecni testni povezovalni meji še vedno dobijo
   `crypto_reconciliation_required` oziroma ne dosežejo pričakovanega koraka
   spremembe kazalcev. Točen vzrok še ni ugotovljen; ni dokaz napake dejanskih
   uporabniških podatkov in ni uspešno preverjena migracija.
3. **Ena kontrola pozne napake ob menjavi računa ostaja FAIL zaradi časovne
   omejitve.** Pri drugem teku se je tudi čiščenje zataknilo na neodprti testni
   zapori. Končan je bil samo preverjeni `flutter_tester` tega posnetka.
   Sorodna kontrola poznega uspeha je BLOCKED, ker njen testni del po tem ni
   bil izveden. Prvotni neuspehi ostajajo v dnevniku.
4. **Samostojno izvedena kontrola ročne sinhronizacije ostaja FAIL.** Po
   popravku začetne testne meje doseže zastareli cast
   `repository.transport as FakeTransport`; dejanski ovoj je
   `CoordinatedCollaborationTransport`. Tretji priklic je ohranjen; četrtega ni.

Pri namiznem projektu je drugi poskus razkril dva menija istega projekta
(kartica in podrobnosti); tretji cilja podrobnosti in je PASS. Drugi poskus
vrtnarske navigacije se je ustavil pri manjkajočem testnem uvozu; tretji po
popravku potrdi obe višini 640/720. Vsi ti neuspehi so ohranjeni.

## Dejanski lokalni HTTP

Uporabljena je nova izolirana kopija ohranjenih dveh sintetičnih računov,
njunih baz in ključev. Prijava, registracija, deljenje, obnova FILE ter stari
opomniki niso ponovno izvedeni. Prvotnih sedem kopiranih datotek ostaja
SHA-256 enakih. PHP strežnik posluša samo na `127.0.0.1:57881`; FCM je v kopiji
izključen in noben dostavni worker ni zagnan.

Prvi tek je potrdil navadno uskladitev obeh računov, shranjevanje in razšifriranje
vrta formata 4 s položajem vrste pri drugem računu ter finančni vnos in mesečni
izračun: začetnih 100,00 EUR − 12,34 EUR = 87,66 EUR. SQL, HTTP, podpisi,
šifriranje in produkcijski repozitorij so pravi; samo native secure-storage
method channel uporablja zasebno testno datoteko.

Odprtje že shranjenega obvestila v prvem teku ni bilo uspešno: stara testna
konfiguracija nima ključa za podpis kazalca in zato oglašuje
`accountChangeVersions=[]`. Ta odjemalec pravilno ohrani omrežno pot za starejši
strežnik. V zasebni testni kopiji je dodan sintetični 32-bajtni ključ, brez
spremembe odjemalca ali oglaševanja lažne zmožnosti. Drugi tek znova preveri
uskladitev po spremembi konfiguracije in potrdi odprtje `available` z **0 HTTP
zahtevami**. Uspešna zapisa vrta in financ iz prvega teka nista ponovljena.

To ni FCM/APNs, native Keychain, fizični klik ali meritev iPhone hitrosti.
Vsebnik `jivie-joint-integration-20261114` je ustavljen; kopija ostaja zunaj Git
v `/Users/anzenovsak/JivieTestAccounts/20261114-local-integration/`.

## Mac gradnja, videz in meje

Prvi `flutter build macos --release` se je ustavil, ker release Keychain
entitlements zahtevajo razvojni podpis. Drugi, izrecno nepodpisani
`xcodebuild` je uspešen. Isti produktni Dart izvor, isti lockfiles, bundle
`com.example.kanban`, 1.11.18 (50); AOT SHA-256
`c31b24fe4e0ffbc0cddc2e183443601b649a6da32a7949de514825d5a4bb74b4`.
Artefakt ni nameščen ali zagnan in ni potrjen za uporabo z native Keychainom.

Pregledana sta nova Flutter testna izrisa zbirnih financ pri širini 1280 in
vrta pri širini 390. Glavni elementi so vidni brez očitnega prekrivanja.
To sta sintetična widget izrisa, ne zajema nameščene Mac/iPhone aplikacije;
native emoji in dejanski občutek gest ostajata nepreverjena.

iPhone, nameščena Mac aplikacija, produkcija, trgovine in obstoječi zasebni
računi niso spremenjeni. Ni commita/pusha. Naslednji korak pred fizičnim
preverjanjem je odprava potrjene SQLite napake ter razjasnitev preostalih
migracijskih in računskih kontrol, nato podpisana Mac uporabniška preveritev.

Dokazi: `build/qa/integration-mac-20261114/outcome.json`, `test-ledger.json`,
izvorni manifesti, vsi neprepisani dnevniki, HTTP pripomoček in gradnja.
