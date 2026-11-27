# Opomnik za ustvarjalca opomnika in zadolžene — 5. november 2026

Po potrjenem popravku starega prostora na iPhonu je uporabnik naročil naslednji
korak: ročni opomnik pri opravilu, dodeljenem drugemu računu, naj prejmeta
nastavljalec opomnika in zadolžena oseba. Implementacija je lokalna; trenutni
produkcijski strežnik in nameščeni aplikaciji te nove funkcije še nimajo.

## Vedenje

Pri novem opomniku za opravilo na podprtem strežniku urejevalnik privzeto
izbere **»Ti in zadolženi ob času opomnika«**. Možna je tudi izbira **»Samo ti«**.
Oba načina časa (konkreten datum/ura in glede na rok) uporabljata isto pravilo
prejemnikov. Opomniki dogodkov in financ ostajajo osebni.

Prejemnike ob zapadlosti sestavljajo nastavljalec ter takrat zadolženi iz
trenutnih podpisanih metapodatkov opravila. Isti račun je v naboru samo enkrat;
nedodeljeno opravilo še vedno opomni nastavljalca. Vsak prejemnik mora imeti
trenutni dostop in obdrži svoje nastavitve posameznih dostavnih kanalov.

Urejanje starega osebnega opomnika ohrani osebno izbiro, dokler je uporabnik
izrecno ne spremeni. Stare čakajoče zahteve in podpisani opomniki se ne
razširijo ob nadgradnji. Opomnik še naprej ureja ali prekliče njegov lastnik;
zadolženi prejme obvestilo, ne novega dovoljenja za urejanje tuje nastavitve.

## Pogodba in varovala

- Nova zmožnost je `features.taskReminderRecipients`. Starejši strežnik
  ponudi osebni opomnik. Izguba zmožnosti ne prepiše že čakajoče nove namere.
- Neobvezno polje `recipientPolicy: schedulerAndTaskAssignees` se ob
  shranitvi zapiše v isti transakciji z lokalnim opomnikom in vrsto ukazov,
  nato v nespremenljivo podpisano zahtevo. Odsotno polje pomeni osebno
  vedenje. Prosti seznam poljubnih prejemnikov ni podprt.
- Odgovor se primerja s politiko v prvotni podpisani zahtevi; strežniški
  odgovor ne sme dodati ali odstraniti prejemnikov iz prikazane namere.
- Razširjena dostava zahteva obstoječo pravico urejanja konkretnega
  opravila. Poznejša izguba te pravice zadrži dostavo drugim; veljaven osebni
  opomnik nastavljalca ostane dovoljen.
- Strežnik ohrani eno lastniško vrstico opomnika. Nova politika se bere iz
  že shranjene podpisane zahteve, brez migracije sheme. Stari identifikatorji
  dogodkov ostajajo enaki; novi povezani dogodki uporabljajo omejen ključ
  `r2a:<reminder UUID>:<revision>` za ponovno preverjanje pred dostavo.
- Zaključek opravila, preklic, nova revizija opomnika, izguba dostopa ali
  sprememba zadolženega se ponovno preverijo pred push/e-pošto in odprtjem.
  Spremembe zadolženega in arhiviranje projekta sprožijo obstoječi mehanizem
  ponovne uskladitve že prenesenih obvestil. Novo skupno preklicevanje se
  uskladi z dostavnim delavcem prek istega zaklepa prostora.

## Povezana napaka prikaza

Prejemnik nima lastniške vrstice tujega opomnika. Njegov samodejni lokalni
opomnik ob roku opravila je zato lahko še v prihodnosti. Stara projekcija je
zaradi tega skrila že dostavljeni ročni opomnik. Dostavljeni opomnik drugega
uporabnika je zdaj neodvisen od prihodnjega roka in lastnih osebnih nastavitev
istega opravila. Nastavljalec je v novem inbox dogodku naveden kot avtor.

Izrecni dremež na napravi še naprej odloži prikaz. Za razlikovanje od
samodejnega roka ima izpeljani `ReminderPlan` prehodno zastavico `isSnoozed`,
ki jo nastavi samo uspešno preverjeni obstoječi SQL dremež. Ta zastavica ni
nova strežniška ali trajna shema.

Ločen samodejni lokalni opomnik ob roku ostaja ločen tok. Preprečevanje
podvajanja tu pomeni isti strežniški opomnik/revizijo istemu računu, ne
zagotovila, da se ne more časovno ujemati z neodvisnim lokalnim opomnikom.

## Lokalna preverjanja

- 8 novih widget primerov: mobilna in namizna širina, nova privzeta izbira,
  izrecno osebni način, urejanje starih in novih opomnikov, stari strežnik,
  izbira glede na rok ter izguba zmožnosti med odprtim urejevalnikom — PASS.
- 5 novih projekcijskih/SQL dremež kontrol — PASS; en prizadeti obstoječi
  test dremeža prilagojen označeni izrecni odložitvi in preverjen enkrat.
- 11 novih odjemalčevih podatkovnih kontrol — PASS: modeli, ohranitev
  čakalne vrste, izguba zmožnosti, neustrezen ACK in lastniški preklic;
  pet primerov uporablja prave podpisane dokaze.
- 74 novih PHP kontrol — PASS: oba prejemnika, podvajanje, lastništvo,
  osebna združljivost, nastavitve, spremembe dodelitve, zaključek, preklic,
  izguba pravic, veljavna relativna consent pot, vezava povezave in projekt.
- Ciljna analiza 20 Dart vhodov: 0 napak in 0 opozoril, 2 stari informativni
  pripombi v kontrolerju zunaj spremembe. `flutter gen-l10n` izveden.

Prvi skupni root tek je imel napako manjkajočega importa v novem
projekcijskem testu; vseh 8 UI primerov je v istem izhodu posamično uspelo in
se niso ponovili. Samo projekcija je po popravku uspela v drugem teku.
Odjemalčev prvi podatkovni tek je imel napačno tipizirane testne capabilities;
drugi je razkril manjkajoči izrecni sintetični metadata router v fixture.
Pet primerov je uspelo prvič, eden drugič, štirje tretjič. Produktnih varoval
zaradi teh napak nismo spremenili. PHP prvi tek je obstal pri strogi primerjavi
vrstnega reda testnega polja pred prvo kontrolo; po popravku 50 PASS, nato
ločeno 17 novih dodatnih kontrol in 7 novih kontrol zaklepa pri preklicu. Uspešnih primerov nismo ponavljali.

Enote uporabljajo prave modele, SQL, podpisovanje in produkcijska varovala;
nekateri transportni in sprejemni robovi so sintetični. Celotni lokalni HTTP
preizkus z dvema ohranjenima računoma je opisan po zaključku spodaj.

Dokazi: `build/qa/task-reminder-recipients-20261105/` in
`build/qa/reminder-recipients-http-20261105/`. Zasebne kopije, ključi in seje
so ignorirani in niso del repozitorijskih dokumentov.

## Meje

Predhodno odkrita začetna manjkajoča consent generacija pri nekaterih novih
relativnih opomnikih ostaja ločena napaka; to delo ne spreminja podpisane
zgodovine zaradi njenega obhoda. Naravni HTTP scenarij uporablja uporabnikov
konkretni datum in uro. Obstoječa veljavna relativna pot ima novo lokalno PHP
kontrolo.

Google Play, App Store, produkcijski strežnik in fizična nova dostava te
funkcije niso spremenjeni ali potrjeni s temi lokalnimi rezultati. iPhone je
bil na uporabnikovo zahtevo zaklenjen prek Device Hub → Controls → Lock;
poznejši posnetek je potrdil črn zaslon. Pri tem je nameščeni prejšnji popravek
starega prostora še vedno prikazoval uspešno sinhronizacijo.


## Končni pregled in HTTP meja

Neodvisni pregled je našel še ozko neskladje med trenutnim podpisanim PUT
in starejšim `putAuthorization` pri branju seznama. Dodana je primerjava
njune politike prejemnikov; nov negativni test z dvema dejansko veljavnima
podpisoma različnih politik je **PASS1**. Prejšnjih 10 uspešnih podatkovnih
primerov se ni ponovilo. Končna analiza tega vira in testa je brez pripomb.
Drugi pregled je potrdil strežnik in projekcijo brez odprte blokade v kodi;
sočasni preklic uporablja nov zaklep prostora in ponovno preveri lastnika
ter revizijo. Sedem novih kontrol preverja ta vrstni red in escape poti.
To niso dokazi dejanske vzporednosti na MariaDB.

Celotni HTTP scenarij **NI PASS**. Uporabljena je nova izolirana kopija
ohranjene namestitve z dvema obstoječima računoma; originalni preklicani
owner device ni uporabljen, temveč že obstoječi veljavni recovered-owner in
drugi račun. Prijava, registracija, deljenje in FILE obnova se niso ponovili.
Exact originalni lokalni URL je ohranjen zaradi vezave particije; znana
ovojnica varne shrambe je prilagojena samo za branje istega materiala.

| Poskus priprave | Izid | Dosežena meja |
| --- | --- | --- |
| 1 | FAIL_SETUP | V novem ogrodju manjka inicializiran Flutter messenger; 0 API zahtev. |
| 2 | FAIL_SETUP | Flutter testni binding prestreže HTTP in vrne sintetični 400; 0 zahtev do PHP. |
| 3 | FAIL_SETUP | Docker internal omrežje ni vzpostavilo zahtevanih objavljenih vrat; povezava odpove pred API odgovorom. |

Po izrecnem pravilu največ treh poskusov iz `AGENTS.md` je preizkus ustavljen.
Ni bilo četrtega teka, ponastavitve ali novega računa/fixture za obhod meje.
Zapisane zahteve za objavo vrat v Docker konfiguraciji ne pomenijo dejansko
povezanih vrat; njegov `NetworkSettings.Ports` je bil prazen. Prejšnje delujoče
lokalno okolje je uporabljalo bridge. Ta okoljska razlika je diagnoza za
nadaljevanje, ne že izveden popravek ali potrjena HTTP povezava.

**BLOCKED/NEIZVEDENO:** ustvaritev novega opravila in opomnika skozi ta HTTP
scenarij, naravna zapadlost, zajem provider ovojev, odprtje obeh push referenc
in projekcija po pravi HTTP poti. Posledično ni potrjena nova fizična
dostava iPhone/Android ali odsotnost sync napake po takem kliku. Strežniški
unit/komponentni worker testi so ločen dokaz in tega ne nadomestijo.

Namenski lokalni vsebnik je ustavljen in ohranjen. Vse tri datoteke dnevnikov
in števec, SQL kopiji, ključi ter FILE ostanejo shranjeni. Vsi izvorni hashi,
obe kopirani obnovitveni datoteki in kopirana varna shramba so nespremenjeni.
0 scenarijskih API zahtev je doseglo PHP; Dockerjeva privzeta lokalna
healthcheck GET branja so ločena in niso scenarijski HTTP preizkus.

Končni rezultat priprave je `build/qa/task-reminder-recipients-20261105/implementation-result.json`
in `build/qa/reminder-recipients-http-20261105/http-outcome.json`. Za pregled
je pripravljen `server-source-review.zip` z natanko dvema PHP datotekama ter
manifestom hash vrednosti. Paket ni nameščen. App različica, shema in
odvisnosti niso zvišane. Potreben je zaključek ohranjenega HTTP scenarija
pred živo nadgradnjo in novim fizičnim preverjanjem.

## 6. november – ista lokalna namestitev in tri dodatne izvedbe

Uporabnik je odobril tri nove teste. Lokalna namestitev uporablja kopiji
starejših sintetičnih računov. Produkcijski prostor `test_gosp` je bil
uporabljen posebej za opazovanje ročnega preverjanja na iPhonu.

| Izvedba | Izid |
| --- | --- |
| R4, priprava | Docker je na `127.0.0.1:57881` pravilno objavil vrata. Prvi anonimni klic je uspel. Prvi overjeni klic je zaustavila razlika med zapisom lokalnega naslova brez končne poševnice in normaliziranim naslovom. |
| R5, priprava na isti kopiji | Testni adapter je uporabil kanonični omrežni naslov in ohranil izvorno lokalno particijo obeh računov. Običajni podpisani pregled je preveril oba obstoječa zapisa in obnovil zaščito istega prostora za ista člana. Opravilo je nastalo. Od skupno 634 zahtev obeh odjemalcev v približno 15,4 s je zadnja dobila odgovor HTTP 429. Opomnik v tej izvedbi še ni bil ustvarjen. |
| R6, nadaljevanje od obstoječega opravila | Oba odjemalca sta preverila isto opravilo. Strežnik je sprejel en absolutni opomnik. Ob naravnem roku je worker ustvaril dve obvestili, vsako za svoj račun. Zajeti sta bili dve sporočili za potisno obvestilo, po eno na račun. |

V R6 je preizkus nato padel pri svoji prvi pretvorbi sporočila za
odpiranje. Androidovo sporočilo različice 2 vsebuje devet polj. Test je
vseh devet poslal metodi `RemotePushReference.parse`, ki pričakuje štiri.
Dejanska Firebase pot v aplikaciji najprej izbere štiri referenčna polja
s `SystemPushMessage.referenceData`. Izjema je nastala v testu **pred**
`openRemotePushReference`. Odprtje opravila in stanje sinhronizacije po njem
sta za oba računa še nepreverjena. Zajeti sporočili, inbox vnosa in že
dostavljeni opomnik so ohranjeni za ciljno nadaljevanje.

Zunanjih zahtev za pošiljanje v Firebase je bilo nič. Obe dejanski napravi
in nova Android gradnja za ta opomnik še potrebujejo fizični preizkus.
Ločena meritev gumba na produkcijskem iPhonu je v
[zapisniku iPhona](REMINDER_PHYSICAL_SETUP_2026_11_05.md).

### Ločeni preizkus odpiranja dveh dostavljenih obvestil

Po dodatni izrecni odobritvi je bil izveden **en** preizkus samo za
odpiranje (R7). Test je z dejansko funkcijo `SystemPushMessage.tryParse`
iz vsakega ohranjenega sporočila za Android pridobil referenco ter zanjo
poklical običajno pot `openRemotePushReference`. Vsak račun je uporabil
svojo sejo in referenco svojega inbox vnosa.

| Račun | Rezultat odpiranja in preverjanja | Čas celotnega koraka v lokalnem preizkusu |
| --- | --- | ---: |
| Nastavljalec | Pravo opravilo in njegov inbox vnos, `available`, vidno obvestilo, brez sync napak ali čakajočega dela | 3,61 s |
| Zadolženi | Isto opravilo in njegov lastni inbox vnos, `available`, vidno obvestilo, brez sync napak ali čakajočega dela | 2,78 s |

Za ta klik ni bilo novega opomnika, opravila, pošiljanja ali zagona
dostavnega workerja. Ob odpiranju je rok opravila že potekel. Pokritost
prikaza pred prihodnjim rokom v tem HTTP preizkusu zato ostaja odprta.
Zabeležen je rezultat lokalne aplikacijske poti s prestreženimi potisnimi
sporočili. Pred javno izdajo ostaja preizkus pravega sistemskega prejema in
dotika na Androidu s kandidatno gradnjo in podprto različico strežnika.

Dokazi so v `build/qa/reminder-recipients-http-20261105/`, vključno z
`open_both_push_references-renewal-20261106-r7.log`. Zgodovinski
`http-outcome.json` še vedno opisuje prvotno ustavitev po tretjem poskusu.

## 7. november – produkcijski strežniški popravek nameščen

Po izrecnem naročilu uporabnika je bila ob 21:02:51 UTC (22:02:51 lokalno)
izvedena ena namestitev dveh PHP datotek iz commita `9c265b6` na
`jivie.triparna.si`. Prejšnji hashi obeh datotek in konfiguracije so se
ujemali s pričakovanimi. Preneseni ZIP SHA-256:
`5ee56bbedd982c1963af456e19c7fc5f2d8b9445ca8f2e36e26ea5e710bd54f9`.
Strežniški helper je potrdil PHP 8.4 lint, varnostno kopijo, zamenjavi in
končna hasha; NativeService s capability je zamenjan zadnji.
Kopija je v `/home/tripar13/private/jivie-production/reminder-recipients-20261107/before`.
Ni migracije sheme, neposrednega dostopa do baze ali spremembe konfiguracije,
poverilnic, ključev oziroma cron nastavitev.

Javni HTTPS capabilities po namestitvi: HTTP 200, ista identiteta strežnika,
`features.taskReminderRecipients=true`; edina sprememba v features je ta
nova zmožnost. To potrjuje namestitev in oglaševanje funkcije, ne fizične
push dostave. Pravi prejem in klik na Androidu z 1.11.18 (50) ostajata za
preizkus. Ločena težava relativnih opomnikov ostaja odprta.
Dokazi: `build/qa/reminder-server-deploy-20261107/verified-outcome.json`,
manifest ter capabilities-before/after.json. Uspešnih lokalnih testov nismo
ponavljali, novih opomnikov ali pošiljanj nismo ustvarili.

## 8. november – uporabnikovo opažanje po posodobitvi

Po commitu in pushu `dff686e` zabeleženo uporabnikovo poročilo:

- V posodobljeni aplikaciji Jivie je videl obvestilo o prejetem opravilu iz
  prostora `test_gosp`; sistemski push ni prispel.
- Klik na obvestilo v aplikaciji je potreboval **vsaj 10 sekund**, da je odprl
  opravilo. To je uporabnikova ocena, ne izmerjen HTTP ali UI čas.
- Uporabnik dopušča možnost, da manjkajoči push izvira iz stare različice;
  vzrok ni potrjen. Točna različica, čas dogodka, identiteta obvestila ter
  stanje sinhronizacije ob kliku še niso preverjeni.

Prednost naslednje diagnoze je dolgotrajno odpiranje prejetega opravila iz
inboxa. To poročilo ni fizični PASS novega opomnika za oba ali klika na push.
Zapis sam ne pomeni izvedene diagnoze ali popravka. Shranjen je lokalno po
zahtevanem commitu/pushu; v tem koraku ni novih testov ali posegov v produkcijo.


## 8. november – fizični iPhone: dodelitev in odprtje inboxa

Po izrecnem uporabnikovem naročilu je bil izveden en nov fizični preizkus.
Obstoječi Mac testni račun je v produkcijskem `test_gosp` ustvaril eno opravilo
`TEST ODPIRANJE 08-11 Mac v iPhone`, zadolžil samo obstoječi iPhone testni račun
in naravno sinhroniziral spremembo. Brez datuma, časovnega opomnika ali ročnega
pošiljanja. iPhone je bil v ozadju; pravi sistemski push je bil opažen ob 08:42.

Jivie je bil odprt prek ikone, nato inbox prek zvončka, ne prek pusha. Ni bilo
namenskega čakanja na sinhronizacijo ali klika »Uskladi zdaj«. Orodje je od
klika ikone do klika zvončka porabilo 5,086 s, do klika nove vrstice pa 17,644 s.
Prvi posnetek inboxa je kazal stare vnose, naslednji tudi novo dodelitev.
Zato **ni dokazano**, da je ob kliku vrstice začetna sinhronizacija še tekla.

Po enem kliku nove dodelitve je bil ob vzorcu 1,094 s še prikazan inbox z
indikatorjem nalaganja in onemogočenimi kontrolami. Ob naslednjem vzorcu
6,531 s je bil odprt pravi dialog z naslovom, opisom, zadolženim in avtorjem.
Med vzorcema ni posnetkov: to je interval opažanja, **ne natančno 6,531 s
trajanje**. V tem poskusu 10-sekundnega odpiranja nismo reproducirali. Monotoni
časi v `frames` so meritev; UTC pri `exact_task_visible` je bil zapisan pozneje
ob shranjevanju in ni čas zajema tega posnetka.

Preizkušena je nameščena običajna iOS aplikacija **1.11.17 (49)** s popravkom
starega izbrisanega prostora z dne 5. novembra. To ni Android 1.11.18 (50).
Končno stanje: Usklajeno, zadnja uspešna uskladitev 08:43, preverjanje 08:45,
0 čakajočih, 0 spornih, 0 zadržanih sprememb. Telefon zaklenjen, črn zaslon
potrjen. Brez nadgradnje, ponovnega testa, novega popravka ali objave.

### Kaj potrjuje koda in česa meritev ne pokaže

Pregledana je tudi zamrznjena izvorna koda dejansko nameščene gradnje v
`build/qa/ios-retained-deletion-fix-20261105/source/`:

1. `inbox_page.dart` v `_run` vklopi busy in indikator ter počaka na odpiranje.
2. `showNotificationTarget` počaka na `openNotificationTarget` pred prikazom.
3. Pot z inbox ID kliče `inbox.open`; odgovor preveri identiteto in dostop.
4. `crypto_business_notifications.dart` v `_target` počaka na `pullVerified`
   domene vsebine prostora, šele nato prebere lokalno projekcijo opravila.
5. `crypto_business_router.dart` pri dejanskem pull preverja ključe/dostop,
   prenese in preveri spremembe ter opravi preverjanje oziroma objavo checkpointa
   in opažanja. Veljaven rezultat se lahko pod strogimi pogoji ponovno uporabi.
6. Pot se zaključi z lokalno projekcijo/osvežitvijo in prikazom dialoga.

To pojasni, zakaj odpiranje ni samo lokalni prikaz in ni nujno omejeno na eno
zahtevo. Ni pa dokaz, kateri od teh korakov je porabil čas tega fizičnega testa.
Zajem `idevicesyslog` za Runner je vrnil samo povezavo/odklop, brez dogodkov ali
HTTP časov aplikacije. Ni podatkov za razdelitev časa na omrežje, preverjanje
podpisov, bazo ali čakanje na vzporedno sinhronizacijo. Natančna diagnoza zato
ostaja odprta; naslednja meritev potrebuje časovne oznake teh korakov, brez
beleženja vsebine, ključev ali žetonov.

Sanitiziran rezultat: `build/qa/iphone-inbox-timing-20261108/outcome.json`.
Izvirni posnetki, časovnica in dnevnik so zunaj Git v
`/Users/anzenovsak/JivieTestAccounts/20261108-inbox-timing/` (0700/0600).


## 8. november – priprava meritev, test odložen do vrnitve uporabnika

Uporabnik je naročil pripravo kode in okolja ter izrecno odložil test.
Dodana je izključno opt-in diagnostika `JIVIE_NOTIFICATION_TIMING=true`.
Običajna gradnja ima stikalo izključeno. Brez spreminjanja pravic, pravil
preverjanja, podatkovnih zahtev, politike ponavljanja ali časovnih omejitev.

Diagnostika meri čas z monotono uro istega procesa. Za vsako odprtje zabeleži
lokalno zaporedno številko, stanje `isSyncing` ob kliku in ob prvem Flutter
frame z dejanskim ciljnim opravilom. Časovne faze: aktivacija prostora, celotno
razreševanje tarče, `inbox.open`, preverjena vsebina, ključi, prenos zapisov,
checkpoint, opažanje prostora, lokalna projekcija in osvežitev. Transport ima
ločeni meritvi celotnega klica (vključuje morebitno čakanje na scheduler) in
posameznega HTTP poskusa ter eksplicitne rate-limit pavze. HTTP poskus vključuje
prenos in razčlenitev JSON; to ni meritev izključno strežniškega CPU.
Kontekst HTTP poskusa je vezan na odprtje tudi ob poznejšem zagonu v drugi
schedulerjevi coni. Sočasne nepovezane zahteve imajo drugo oziroma ničelno
številko odprtja. Vgnezdenih faz ne seštevaj kot neodvisne čase.

Zapis vsebuje samo statične oznake faz, dovoljene oznake operacij, lokalne
zaporedne številke, mikrosekunde in logične vrednosti. Ne beleži naslovov,
identifikatorjev računa/prostora/opravila, zahtev/odgovorov, besedila napak,
ključev ali žetonov. Neznana operacija se zapiše kot `other`. Obroč ima največ
4096 dogodkov; števec izpuščenih dogodkov ostane v poročilu. V sandbox se
shrani samo zadnje poročilo, z atomarno zamenjavo in največ enim čakajočim
posnetkom. Zapis nastane ob kliku, med čakanjem največ enkrat na 2 s do 60 s,
ob prvem frame ter ob koncu odpiranja/zaprtju dialoga. Napaka zapisovanja ne
spremeni izida aplikacije. Če datoteke ni, zajem NI potrjen.

Datoteka na iPhonu: `Library/Application Support/notification-timing/latest.json`.
Prvi frame je programski mejnik Flutter, ne trenutek fizičnega osveževanja
zaslona ali konca animacije. Faza `open` se konča ob zaprtju dialoga; za
latenco uporabi razliko `tap` → `taskFrame`. Manjkajoči frame ali izpuščeni
dogodki pomenijo nepopoln dokaz. Vzrok prejšnjega zamika ostaja nepotrjen.

Pripravljeno, **še ne izvedeno**: en kontrolni test z izključeno diagnostiko
in pet z vključeno diagnostiko v
`test/organizer/data/notification_open_timing_test.dart`. Pokrivajo ohranitev
rezultata/napake, pripis zakasnjenega HTTP poskusa, prekrivanje odprtij,
enkraten frame, izločitev skrivnosti ter omejitev obroča.

Ukaza sta samo za nadaljevanje po uporabnikovi vrnitvi:

```sh
flutter test --no-pub test/organizer/data/notification_open_timing_test.dart
flutter test --no-pub --dart-define=JIVIE_NOTIFICATION_TIMING=true test/organizer/data/notification_open_timing_test.dart
```

Fizični scenarij prav tako čaka: najprej kontrolni testi, sveža varnostna kopija
iste namestitve in preverjanje identitete/podpisa, nato nadgradnja z ohranitvijo
podatkov. Brez odjave, ponastavitve ali novega računa. Za preizkus uporabiti
isti Mac/iPhone/test_gosp in eno novo dodelitev po potrditvi nadaljevanja.
Po prejemu push odpreti ikono → inbox → novo opravilo; ne čakati na sync.
Iz poročila mora biti razvidno, ali je `syncActiveAtTap` res true. Če ni,
rezultat ne potrjuje scenarija s prekrivanjem začetne sinhronizacije.

Po enem preizkusu izvoziti samo diagnostično datoteko (ne cele baze/Keychaina)
v zasebno mapo zunaj Git in jo obdelati s
`tools/diagnostics/notification_timing_report.py INPUT --output OUTPUT`.
Orodje nima dostopa do naprave ali omrežja in zavrne prepis obstoječega izhoda.
Po koncu zakleniti iPhone. Uspešnih starejših testov ne ponavljati.

Pripravljena izolirana gradnja temelji na trenutni 1.11.18 (50), ne na stari
nameščeni iOS 49. Vhodi/ukazi/dnevniki so v
`build/qa/notification-timing-preparation-20261108/`. Noben ukaz priprave ne
namešča ali zažene aplikacije. Telefona in strežnika v tem koraku ne upravljamo.


Priprava zaključena: ena izolirana iOS release archive gradnja je uspela.
668 produktnih vhodov je byte-exact s trenutnim delovnim drevesom; odvisnostni
zaklepi so nespremenjeni. Podpis, provisioning profile in entitlements se
ujemajo z nameščeno iOS 49; APNs ostaja development, isti bundle/Firebase,
ciljni telefon je v veljavnem profilu. Merilno stikalo je potrjeno v generiranih
nastavitvah, merilne oznake pa v AOT artefaktu. Nova gradnja ima 148 datotek,
41.884.655 bajtov; AOT SHA-256
`cd474500b2819d82e2f781ec8ba0bb3b2bd9cd0f2467b418f8d6a5d0653549ee`.
Dokaz: `build/qa/notification-timing-preparation-20261108/verified-preparation.json`.

Končna ciljna analiza: 0 napak, 0 opozoril, 11 podedovanih slogovnih info v
crypto routerju. Novi kontrolni test ima 0 ugotovitev; Python poročevalnik je
sintaktično preverjen. Prva analiza je odkrila manjkajoči async in nullable
inference v merilnih ovojih; odpravljeno pred končno analizo/gradnjo.
**0 izvedenih testov, 0 namestitev, 0 zagonov, 0 novih opravil/opomnikov,
0 strežniških posegov, 0 commit/push.** Gradnja ni dokaz delovanja meritev;
kontrolni testi, fizični zajem datoteke in diagnoza počasnega odpiranja čakajo.


## 8. november ob 17:02 – instrumentirana fizična meritev

Uporabnik se je vrnil, odklenil Mac/iPhone in dopolnil svojo prvotno oceno:
lahko je bilo bližje **6 sekundam**, ne nujno 10. Izvedeni samo novi pripravljeni
kontrolni testi: 1 z izključeno in 5 z vključeno diagnostiko, vsak prvič PASS.
Ni ponavljanja starejših uspešnih scenarijev.

Pred nadgradnjo je bil proces običajne Jivie identificiran s svežim seznamom
aplikacij/procesov, zaključen in njegova odsotnost potrjena. Hladna kopija
Documents/Preferences: 6 datotek, 2.127.763 bajtov zunaj Git. Ena namestitev
pripravljenega podpisanega artefakta 1.11.18 (50); vseh šest datotek je pred
prvim zagonom byte-exact s kopijo pred nadgradnjo. Brez izvoza Keychaina,
odjave, ponastavitve ali obnove. Isti testni račun in prostor ostaneta dostopna.

Mac je ob 17:00 ustvaril natanko eno novo opravilo
`TEST MERITEV 08-11 Dodelitev iPhone`, zadolžen samo Anze Test; Mac nato Synced
in 0/0/0. Brez roka ali opomnika. Pravi push opažen ob 17:01. Aplikacija je
odprta prek ikone (ne prek pusha), nato neposredno zvonček. Najprej vidne stare
vrstice, ob naslednjem posnetku nova dodelitev 17:00, kliknjena enkrat. Pravilen
naslov, opis, zadolženi in avtor vidni v odprtem opravilu.

**Dejanski čas tap → prvi Flutter frame z opravili: 5.772,019 ms (5,77 s).**
V poročilu je eno odprtje, 324 dogodkov, nič izpuščenih dogodkov. Izvoz zadnje
lokalne diagnostične datoteke in obdelava sta uspela v prvem poskusu.

| Merjeni del | Čas |
| --- | ---: |
| Celotno razreševanje tarče | 5.743,369 ms |
| `inbox.open` vključno s preverjeno vsebino | 5.730,312 ms |
| Preverjena vsebina prostora | 5.660,148 ms |
| Preverjanje ključev/dostopa (del zgornjega) | 1.112,712 ms |
| Prenos zapisov (del zgornjega) | 221,239 ms |
| Checkpoint (del zgornjega) | 1.196,697 ms |
| Opažanje prostora (del zgornjega) | 2.278,706 ms |
| Branje lokalne projekcije ciljnega opravila | 0,286 ms |
| Osvežitev lokalnega prikaza | 10,282 ms |

Faze so vgnezdene in se NE seštevajo. Vmesni čas v preverjanju vsebine ni ves
zajet z notranjimi fazami; poročilo ima tudi posamezne HTTP poskuse.

Odpiranje je izvedlo **18 zaporednih HTTP poskusov**, vsi z uspešnim izidom,
skupaj **4.780,506 ms**. Od tega pet zahtev `crypto2.authority.snapshot`
porabi **4.077,968 ms**, približno 71 % celotnega časa odpiranja. Posamično:
704,383 / 694,761 / 798,659 / 872,627 / 1.007,538 ms. Sam začetni
`crypto2.inbox.open` traja 62,719 ms. Ni bilo zajete rate-limit pavze ali
prekrivanja z drugimi HTTP poskusi med tap in frame.

`syncActiveAtTap=false`, `syncActiveAtTaskFrame=false`; od ikone do klika
zvončka je bilo 4,826 s, do klika nove vrstice 13,540 s zaradi UI korakov in
čakanja, da se nova vrstica pojavi. To **ne potrjuje prekrivanja z začetno
sinhronizacijo**. Potrjuje pa večsekundno odpiranje tudi brez tega prekrivanja.
Meritev je programski Flutter frame, ne strojni zaslonski mejnik. Preostalega
časa ne pripisujemo samo kriptografiji ali bazi; za to ni ločenih meritev.

Koda utemeljuje mesto čakanja: `_target` pred lokalno projekcijo kliče
`pullVerified`; ta vključuje checkpoint in `CryptoScopeObservations.observe`.
Checkpoint po zapisovanju zahteva novo mejo preverjanja, observe ponovno
preverja trenutno glavo in potrdila vsebinske/finančne domene. Meritev potrdi
pet HTTP pregledov pooblastil v tej poti, ne pa da je vseh pet varno odstraniti.
Naslednji predlog: pregledati ponovno uporabo preverjanj znotraj ene operacije
in potrebo po čakanju na vzdrževalno potrjevanje pred prikazom, ob nespremenjenih
varnostnih pogojih. Optimizacija v tem koraku ni izvedena.

Po odprtju je UI kazal **Uskladitev še ni potrjena**, zadnja uspešna uskladitev
08:43, zadnji poskus in preverjanje 17:02; 0 čakajočih, 0 spornih, 0 zadržanih.
Brez prikazane konkretne sync napake. V zajetih fazah ni failed dogodkov, vendar
to ne dokazuje uspešne celotne uskladitve. Vzrok tega ločenega stanja ostaja
odprt; ročnega sync ali ponovnega odpiranja nismo izvedli. iPhone zaklenjen in
črn zaslon potrjen. Diagnostična gradnja ostaja nameščena.

Dokazi: `build/qa/notification-timing-physical-20261108/{outcome,timing-r1,summary-r1}.json`;
zasebne kopije, UI časovnica in slike:
`/Users/anzenovsak/JivieTestAccounts/20261108-instrumented-opening/` (0700/0600).
Brez nove gradnje, produkcijske namestitve strežnika, javne objave ali commit/push.


## 8. november – omejena ponovna uporaba preverjanj in izbrisani prostor

Uporabnik je naročil optimizacijo odpiranja ob nespremenjeni zaščiti in diagnozo
napisa »Uskladitev še ni potrjena«. Dva lokalna produktna popravka:

- `CryptoBusinessSession._pullVerified` po checkpointu združi `readContext`,
  preverjanje uporabnosti checkpointa in `CryptoScopeObservations.observe`
  v eno `access.withVerifiedOperation`. Objavljeni checkpoint še vedno razveljavi
  predhodno operacijo in se sveže preveri. Nova omejena podoperacija prepreči,
  da bi njeni zaporedni bralci vsak zase pridobivali enako stanje pooblastil.
  Podpisi, koordinate, vsebinska/finančna potrdila in vključitev opažanja se še
  vedno preverijo; časovna meja pet sekund, izvirna ura, sejne/ključne/lifecycle
  meje in razveljavitev ob zapisovanju ostanejo nespremenjene. Ni prikaza pred
  končanimi obstoječimi zaščitnimi koraki ali globalnega predpomnilnika.
- Pregled dostopa je za manjkajoči prostor vedno ustvaril `missing`, tudi ko
  ga je preverjeni router namenoma izpustil kot že potrjeno izbrisanega.
  Zdaj pri odsotnem prostoru zahteva oba **izrecna shranjena** terminalna flag-a
  `deleted=true` in `revoked=true` ter odsotnost novega `pendingCryptoScopeIds`.
  Odstrani samo stari `missing`. Drugih zadržkov ne briše; aktivna odsotnost,
  samo preklic, nepopolni terminalni podatki in novi pending dokazi ostanejo
  zadržani. Ne spreminja pravic, podatkov prostora, vrst ali dokazov izbrisa.

Sveža kopija iPhonovih Documents je bila prebrana samo lokalno, read-only SQL,
query_only, isti obstoječi FILE za lokalni ključ brez njegovega uvoza in brez
Keychain dostopa. AEAD probe/vault binding, quick_check in byte-exact kontrola
vhodnih datotek PASS v prvem poskusu. Gre za živo kopijo, ne atomski zajem.
Kopija pokaže natanko en `scope_reconciliation` z vrednostjo `missing`, vezan
na stari `testno gospodinjstvo`, ki ima oba terminalna flag-a. `test_gosp`
ima finance_complete=1, obe crypto domeni complete=1. To je konkreten lokalni
zadržek za skupni status, tudi ko pending/conflict/blocked števci kažejo nič.
Napaka se ujema z vejo v pregledu dostopa; nova koda je ne skriva s prisilnim
statusom Usklajeno. Drugih trenutno pomnilniških pogojev iz offline kopije ni
mogoče dokazati, končni status na posodobljenem telefonu še ni preverjen.

**14 novih ciljnih kontrol PASS:** šest pregleda dostopa (terminalni, aktivni,
samo preklicani, samo deleted flag, novi pending in druga vrsta zadržka) ter
osem zaključka pull (skupna operacija, mutacija, potek petih sekund, lifecycle,
izguba identitete, zavrnitev novega dostopa, spremenjene koordinate in pokvarjen
podpis). Preizkus uporablja dejanski publisher, podpisano checkpoint potrdilo,
SQLite, observation preverjanje koordinat ter produkcijske operacije/memo;
sprejeti scope/key in končna lifecycle meja sta testna šiva, transport sintetičen.
Zaključek je namerno ustavljen pred objavo opažanja: ni celoten E2E ali dokaz
nove fizične hitrosti. V skupnem primeru tri zaporedna zaključna branja delijo
isti snapshot; po objavi se začetni snapshot ne uporabi znova.

Access R1: pet PASS, `deletedOnly` razkrije, da SharedScope iz deleted izpelje
revoked; produktni pogoj popravljen na oba surova flag-a, ciljni R2 PASS.
Terminalna pozitivna kontrola nato ponovljena samo zaradi spremembe tega pogoja,
PASS. Completion R1: pet PASS, identity ustavljen že z močnejšim
CryptoDirectoryException(directory_stale_identity), pričakovani tip popravljen;
R2 samo identity + dve novi negativni kontroli PASS. Uspešnih nespremenjenih
starih scenarijev nismo ponavljali. Končna analiza novih testov in access review
0 ugotovitev; router 0 napak/opozoril in 11 že obstoječih slogovnih info.

Dokazi: `build/qa/notification-opening-optimization-20261108/` (logi, outcome).
Zasebna kopija in offline probe:
`/Users/anzenovsak/JivieTestAccounts/20261108-opening-optimization/` (0700/0600).
**Ni nove gradnje, namestitve, opravila/opomnika, ročne sinhronizacije,
strežniškega posega, objave ali commit/push.** Predhodna diagnostična 50 na
telefonu teh popravkov še nima. Novi čas odpiranja in končni fizični status
sta še neizmerjena; 5,772 s ostaja izključno meritev pred optimizacijo.


## 8. november – oba popravka nameščena na iPhone

Po izrecnem »Namesti ga na iphone« je pripravljena ena nova izolirana iOS
release gradnja z obema popravkoma. Vseh 668 izvornih datotek se ujema z delovno
kodo; od prej nameščene diagnostične gradnje sta spremenjena izključno
`collaboration_access_review.dart` in `crypto_business_router.dart`.
Verzija ostaja 1.11.18 (50), običajni bundle si.triparna.jivie, isti podpisni
certifikat, profil, entitlements, razvojni APNs, Firebase in odvisnostni zaklepi.
Merilno stikalo ostaja vključeno za prihodnji primerjalni zajem.
148 datotek, 41.879.407 bajtov; AOT SHA-256
`7443366e7685cff4e26d039250db08c7a469c4d94bdf90dafd94dea7c9423a90`.
Verifier R1 je ustavil napačno sintakso neobveznega codesign argumenta za izvoz
javnega certifikata; popravljeni verifier R2 je potrdil isti artefakt, brez
ponovne gradnje.

Pred posegom je svež seznam aplikacij povezal PID z običajno Jivie. Proces je
zaključen, odsotnost potrjena pred kopijo in še pred namestitvijo. Hladna kopija
Documents/Preferences zunaj Git vsebuje šest datotek, 2.242.451 bajtov.
Ena namestitev ob 16:25:29.904590 UTC; ponovno branje seznama aplikacij potrdi
isti bundle in verzijo. Pred prvim zagonom vseh šest kopiranih podatkovnih in
nastavitvenih datotek ostaja byte-exact enakih predhodni kopiji.
Ni odjave, ponastavitve, obnove ali izvoza Keychaina.

Aplikacija po namestitvi ni bila zagnana; nova meritev odpiranja in potrditev
končnega sync statusa ostajata ločena, še neizvedena koraka. Ni novega opravila,
opomnika, ročne sinhronizacije, ponovitve starih testov, strežniške/trgovinske
objave ali commit/push.
Dokazi: `build/qa/iphone-opening-fix-20261108/` (manifest, gradnja, verifier,
install-result); zasebna kopija
`/Users/anzenovsak/JivieTestAccounts/20261108-opening-fix-install/`.


## 8. november ob 17:29 – fizična primerjava po popravku

Uporabnik je izrecno naročil še test nameščene gradnje. Na istem Mac računu je
nastalo natanko eno novo opravilo `TEST HITROST 08-11 Po optimizaciji`, brez
roka/opomnika, zadolžen samo Anze Test v `test_gosp`. Mac zaključi s Synced in
0/0/0. iPhone zunaj Jivie prejme pravi sistemski banner »Obvestilo Jivie«.
Odprta je običajna Jivie prek ikone v sistemskem iskanju, nato zvonček in en
klik na novo dodelitev ob 17:28. Naslov, opis, zadolženi in ustvarjalec pravega
opravila so vidno potrjeni. Ni klika na sistemski push, novega opomnika,
ponovnega pošiljanja, drugega odpiranja ali ročne sinhronizacije.

| Meritev | Pred popravkom | Po popravku |
| --- | ---: | ---: |
| Klik → prvi Flutter frame ciljnega opravila | 5.772,019 ms | **3.003,883 ms** |
| HTTP poskusi v odpiranju | 18 | **13** |
| Zahteve authority.snapshot | 5 | **3** |
| Skupni čas authority.snapshot | 4.077,968 ms | 1.569,453 ms |
| Skupni čas HTTP poskusov | 4.780,506 ms | 2.042,325 ms |
| Faza opažanja prostora | 2.278,706 ms | 218,341 ms |
| Lokalna projekcija tarče | 0,286 ms | 0,276 ms |

Po popravku: resolveTarget 2.988,574 ms, verifiedContent 2.916,573 ms,
readKeys 931,672 ms, pullRecords 209,114 ms, checkpoint 1.025,018 ms,
refreshLocal 10,497 ms. Faze so vgnezdene, ne seštevaj njihovih trajanj.
Vseh 13 HTTP poskusov je uspešnih. En merilni trace, 260 dogodkov, 0 izpuščenih.
Izvoz lokalnega JSON in obdelava sta uspela prvič.

Opaženi čas je v tej primerjavi približno **48 % krajši**. To je en par meritev,
ne statistično zagotovilo. V novejšem testu so bili hitrejši tudi posamezni
strežniški odgovori, zato celotnega časovnega prihranka ne pripisujemo samo
odstranjenim ponovitvam. Zmanjšanje zahtev 5→3 je neposredno izmerjeno.

Namenskega čakanja na začetni sync ni bilo. Od ikone do zvončka je minilo
9,691 s, do klika vrstice 16,356 s zaradi zagon/UI/tool korakov. Ob kliku in
prvem frame je syncActive=false, brez prekrivajočih drugih HTTP poskusov.
Preizkus torej ponovno ne dokazuje klika med aktivno začetno sinhronizacijo.
Merilnik zazna Flutter frame, ne strojnega časa osvežitve zaslona.

Po odprtju običajni status kaže **Usklajeno**, zadnja uspešna uskladitev podatkov
in preverjanje sprememb ob 17:29, čakajoče/sporne/zadržane spremembe **0/0/0**.
Prejšnji napis o nepotrjeni uskladitvi v tem testu ni več prisoten. Pregled
statusa ni sprožil gumba Uskladi zdaj. iPhone je zaklenjen prek Device Hub;
črn zaslon potrjen.

Dokazi: `build/qa/iphone-opening-fix-physical-20261108/{outcome,timing-r1,summary-r1}.json`.
Zasebni posnetki prejema, prave tarče in končnega statusa ter UI časovnica:
`/Users/anzenovsak/JivieTestAccounts/20261108-opening-fix-physical/`.
Ta korak ne spreminja produktne kode, nima nove gradnje/namestitve, strežniške
ali trgovinske objave, commita ali pusha.


## 13. november: lokalna nadgradnja dostopa prek koordinatorja

Uporabnik je izrecno sprejel prikaz že preverjenih lokalnih podatkov do trenutka,
ko koordinator prejme in uporabi spremembo dovoljenj. Dovolil je lokalno nadgradnjo
in teste med odsotnostjo z zaklenjenim Macom; fizični preizkus ostane za vrnitev.
Ta odločitev nadomešča prejšnjo zahtevo po sprotnem preverjanju dostopa pred vsakim
odprtjem. Ne uvaja dovoljenj iz pusha in ne spremeni strežniškega preverjanja zahtev.

Skupno preverjeno stanje zdaj preživi prehod v ozadje, začasen izpad povezave in
omejitev zahtev. Koordinator še vedno ohrani napako, zadnji potrjeni kazalec in
neposlane spremembe. Neuspešna kratka kriptografska operacija se zaključi; njene
omejitve življenjskega cikla, petsekundna meja, vezava seje in kriptografska sidra
ostanejo. Znane zavrnitve, spremembe dostopa, neznane operacije in neveljavni dokazi
še vedno razveljavijo ustrezno preverjeno stanje. Operacije inbox.open/group,
prebranost, nastavitve kanalov in opomniki ne zavržejo več vseh dovoljenj. Zapisni
koraki in njihov vrstni red ostajajo ločeni od ponovne uporabe dokazov za branje.

Odpiranje lokalno shranjene vsebine na strežniku z account.changes uporabi skupno
lokalno pot. Ta preveri račun/sejo, trajno stanje dostopa in obnove, identiteto
inbox vnosa ter zahtevano različico zapisa. Finance zahtevajo lokalno dovoljenje
in popolno projekcijo, nakupovalni artikel tudi shranjeni seznam. Prikaz ne čaka
na pregled članstva ali celotno uskladitev. Manjkajoč/novejši zapis uporabi
obstoječo prenosno pot. Prebranost in čakalne vrste se zaradi odpiranja ne spremenijo.
Že odprti dialog se ob spremembi dovoljenj v koordinatorjevem stanju zapre; bralec,
ki ima blokirano pisanje, lahko še vedno vidi dovoljeno lokalno vsebino.

Enaka pot velja za sistemsko obvestilo samo, kadar je njegova celotna skupina že
prej potrjeno shranjena in so na voljo vsi natančno vezani inbox vnosi ter zapisi.
Delni inbox se ne razglasi za popolno skupino. Prva neznana skupina in manjkajoča
vsebina še potrebujeta omrežje. Oblika FCM/APNs vsebine ni spremenjena.

Preverjanje: 62 ciljnih kontrol PASS (59 novih in 3 prilagojene): koordinator in
življenjski cikel 9, ohranitev dokazov pri obvestilih 16, napake kriptografskih
bralnih poti 8, lokalno odprtje 17, prizadeta združljivost nakupov 1, shranjena
native skupina 6, odziv pravega UI na dostop 5. Uporabljeni so dejanska SQLite in
repozitorij ter sintetični transport/admission; outage testi vključujejo podpisani
lastni imenik. To ni dejanski HTTP/native E2E ali meritev hitrosti. Zgodovina
neuspešnih nastavitev testov in ciljanih ponovitev je ohranjena v outcome.json;
uspešnih nespremenjenih scenarijev nismo ponovno zaganjali. Ciljna analiza nima
napak ali opozoril; po odpravi novega brace-info ostaja 89 podedovanih info.

Ena izolirana nepodpisana iOS release gradnja uspešna: 668 vhodov natančno enakih
zamrznjenemu izvoru in delovnemu drevesu; osem produktnih datotek se razlikuje od
nameščene diagnostične 50. Isti bundle si.triparna.jivie, različica 1.11.18(50),
nespremenjena lockfiles in zasebna Firebase konfiguracija. Diagnostična meritev
ostane omogočena. AOT SHA256:
786ec5e6b7bb0bcf8fab7948d09f13334284cf1214f57fcfebfcdd6de7589be8.
Arhiv je **nepodpisan, ni primeren za neposredno namestitev**; ni nameščen in
fizični čas po tej nadgradnji ni izmerjen. Potrebna sta podpis oziroma priprava
namestitvenega artefakta in običajna nadgradnja iste namestitve z ohranitvijo podatkov,
nato en fizični preizkus ob uporabnikovi vrnitvi. Produkcija, telefoni, trgovine,
verzija, commit in push v tem koraku niso spremenjeni.

Dokazi: `build/qa/change-driven-access-20261113/` (outcome.json, izidi testov,
analiza, source-manifest.json, build-result.json, zamrznjeni izvor in arhiv).

## 22. november — fizično odpiranje opravila iz zvončka

Mac je v prostoru `test_gosp` ustvaril eno opravilo **TEST ZVONČEK 22-11 · Mac na iPhone**
in ga dodelil samo prejemniku Anze Test. Ko je bila Jivie na iPhonu 11 v ozadju,
se je na zaslonu prikazalo sistemsko obvestilo »Obvestilo Jivie«. Prvi zajem
pasice je nastal ob 09.37.10 po lokalnem času, 30,84 s po začetku klika
»Shrani« na Macu. To je zgornja meja časa do opaženega obvestila. Mac je kazal
»Synced« in nič čakajočih, spornih ali blokiranih sprememb.

Jivie sem odprl prek ikone in v zvončku enkrat pritisnil današnjo vrstico
»Dodeljeno ti je 1 opravilo«. Na iPhonu so se ujemali naslov, opis, prostor,
zadolženi Anze Test in ustvarjalec TaknDev Mac Test.

| Fizična meritev | 8. november | 22. november |
| --- | ---: | ---: |
| Klik na novo vrstico → prvi Flutterjev izris ciljnega opravila | 3.003,883 ms | **58,657 ms** |
| Zahteve HTTP med odpiranjem, pripisane kliku | 13 | **0** |
| Sinhronizacija aktivna ob kliku | ne | ne |

Današnji zapis vsebuje 239 dogodkov brez izpustov. Med klikom in izrisom ni
bilo niti prekrivajočih se zahtev HTTP v ozadju. Meritev je skladna z odpiranjem
že shranjenega opravila. Gre za eno odpiranje pri mirujoči sinhronizaciji.

Prejemnik je uporabljal aktualno podpisano diagnostično gradnjo 1.11.18 (50)
na iOS 27.2. Pri nadgradnji obstoječe namestitve se je vseh šest datotek
v Documents in Preferences pred prvim zagonom bajtno ujemalo z varnostno kopijo.
Pošiljatelj je bila obstoječa podpisana Mac testna aplikacija. Celoten
scenarij je potekal s samodejno sinhronizacijo.

Dokazi so v `build/qa/iphone-opening-physical-20261122/outcome.json` in
`physical-timing-export/measurement.json` v isti mapi. Gradnja in nadgradnja
sta dokumentirani v `build/qa/iphone-opening-20261122/`. Zasebni posnetki
zaslonov in časovnica so v `~/JivieTestAccounts/20261122-opening-physical/`.
