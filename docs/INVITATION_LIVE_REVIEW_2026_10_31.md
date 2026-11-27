# Živi pregled povabila — 31. oktober 2026

## Obseg in trenutno stanje

Uporabnik poroča, da njegov Android deluje, prejemnik povabila pa se ustavi
med začetnimi zasloni. Želi skupen pregled na iPhonu: en pritisk, posnetek,
dnevnik, razlaga naslednjega koraka. Dejanski problem pri prejemniku še ni
izoliran. Trenutno ni povezanega Androida; iPhone 11 je v CoreDevice unavailable.
Zajem na napravah še ni stekel in noben nov mobilni test ni PASS.

Izvor: 1162e03, Android 1.11.3+35. To ni dokaz različice na kateremkoli telefonu.
Pred začetkom preberemo nameščene različice, identiteto paketa in razlikujemo
Jivie iz trgovine od Jivie Test. Starih testnih bralnikov ne uporabimo za javno
aplikacijo: vezani so na točno določene QA gradnje in namespace.

## Dogovor o preprostosti

Prebran [načrt po objavi](POST_RELEASE_IMPROVEMENTS.md), dopolnjen 30./31. oktobra:
naslov »Shrani obnovitveno datoteko«, kratka razlaga namena in daljše pojasnilo
za povezavo »tukaj«. Izvedba še sledi. Med pregledom zapišemo tudi nepotrebne
ponovne potrditve, nerazumljive naslove in izgubljen napredek.

V trenutni kodi `invitation_wizard.dart` priprava računa sama še ne sprejme
povabila: `_joinEncrypted` po pripravi osveži predogled, če potrditev ni več
aktualna. To je konkretna pot za preverjanje dodatnega klika, ne dokazan vzrok
uporabnikove napake. Ločimo potrebno soglasje od ponovljenega zaslona.

## Postopek ob priklopu

1. Preberemo različici in paketa obeh aplikacij. Potrdimo pošiljatelja,
   prejemnika, strežnik in isto povabilo. Ne ustvarjamo novega računa ali vabila.
2. Najprej zajamemo trenutno odprt zaslon, pred vsakim novim pritiskom.
3. Za naslednji korak zaženemo največ 45-sekundni dnevnik samo procesa Jivie.
   Uporabnik enkrat pritisne dogovorjeni gumb; zabeležimo UTC, napis gumba,
   trajanje, naslednji zaslon in morebitno napako. Ne klikamo ponovno med čakanjem.
4. Vsak korak dobi svojo mapo z začetnim/končnim posnetkom in dnevnikom.
   Pri daljšem čakanju zajamemo vmesni posnetek. Število klikov in trajanje
   uporabnikovega shranjevanja ločimo od časa čakanja aplikacije.
5. Pri zastoju najprej primerjamo UI, procesni dnevnik in relevantno izvorno
   pot. Po potrebi preberemo strežniške metapodatke istega časovnega okna.
   Ni strežniških zapisov, novih povabil, sprememb pravic ali ponastavitev.
6. Največ trije neuspešni poskusi istega problema; nato zapišemo omejitev.
   Že uspešno sprejetega povabila ne sprejemamo ponovno.

Kontrolne faze: odprtje povezave → prijava, če potrebna → priprava datoteke,
če potrebna → predogled pošiljatelja/prostora → izrecni sprejem → morebitna
odobritev pri pošiljatelju → odprtje prostora. Faze, ki so že zaključene, se
ne ponavljajo. iPhone izkušnja ni samodejno dokaz enake Android napake.

## Orodja in omejitve

Pripravljen lokalni pomočnik `build/qa/invitation-live-20261031/capture.py`:
`screen` zajame samo zaslon; `log` zajema omejeno časovno okno in zahteva PID
Androida oziroma preverjeno ime procesa iOS. Ne zaganja ali ustavlja aplikacije,
ne briše logcat in ne dostopa do baze ali obnovitvenih datotek.

Android: adb screencap in PID-filter logcat. iOS: idevicescreenshot in
idevicesyslog, orodji sta nameščeni. iOS screenshot potrebuje dosegljivo napravo
in razvijalski servis; to preverimo po priklopu. Če ni dosegljiv, uporabimo
uporabnikov posnetek zaslona; nedosegljiv zajem ni razlog za novo gradnjo.
Javna različica lahko ujame napako brez izpisa notranjega razloga; prazen
dnevnik ni dokaz uspeha. QA diagnostika se uporabi le ob potrjeni ujemajoči
gradnji, ne na podlagi starega imena aplikacije.

Surovi posnetki/dnevniki ostanejo lokalno v ignorirani mapi z omejenim dostopom.
V poročilo prepišemo le relevantne kode/čase, ne povezav s tokeni ali ključev.
Za zdaj ni sprememb aplikacije, namestitev ali produkcijskih posegov.

## Dnevnik korakov

| Korak | UTC | Telefon/različica | Zaslon pred | En pritisk | Zaslon po / trajanje | Izid |
|---|---|---|---|---|---|---|
| 0 | — | — | — | — | Čakamo na priklop in prvi posnetek | Ni izvedeno |

## Namestitev in prvi dejanski zaslon

31. oktobra uporabnik naroči najnovejšo namestitev na iPhone in dovoli tudi
brisanje testnih podatkov, če potrebno. Brisanje ni bilo potrebno niti izvedeno.
Posodobljena običajna `si.triparna.jivie`: 1.10.1(31) → **1.11.3(35)**,
izvor 1162e03. Jivie Test ostane 1.10.1(31). Samsung in strežnik nespremenjena.

Izolirana izvorna kopija, produktne datoteke lib/assets/ios in oba locka enaki
root. Prvi archive FAIL zaradi napačno izbrane identitete in globalne ročne
nastavitve profila za Pods; brez posega v napravo. Drugi archive PASS z
Automatic/Apple Development. Podpis preverjen, isti bundle/team CXNM99632B,
profil vsebuje iPhone in velja do 7. oktobra 2027. Razvojni APNs; to ni nova
TestFlight izdaja ali dokaz dejanske dostave push obvestil.

Pred namestitvijo običajna Jivie ni tekla. Documents in Library/Preferences
prazna, Application Support ni obstajala. Zasebni inventar shranjen v
`~/Library/Application Support/JivieLocalTest/20261031-live-invitation/ios-before`.
Po eni uspešni namestitvi različica preverjena in Documents pred prvim zagonom
še vedno prazna. Keychain ni bran ali izbrisan. En zagon aplikacije.

Prvi sveži prikaz prek Device Hub: **Osebno → Utrip** ter dejansko sistemsko
vprašanje **»Jivie želi pošiljati obvestila«**, gumba Ne dovoli/Dovoli.
Prikaz dovoljenja na iOS je potrjen; dostava obvestil še ni preizkušena.
Uporabnik naj za naslednji korak pritisne Dovoli in ostane na Utripu.
Povabilo še ni odprto/sprejeto. Povezava, ki jo je poslal uporabnik, ostane ista;
tokena ne prepisujemo v dokumentacijo. V besedilu povabila je generični naziv
»Encrypted space« — nova ugotovitev za pregled jasnosti, ne potrjen vzrok zastoja.

Zajem prek starega idevicescreenshot ni mogoč (screenshotr Invalid service).
Device Hub View Screen deluje in je prikazal nov sistemski dialog po zagonu;
uporablja se za nadaljnje zaporedne posnetke. Prvi 45-sekundni procesni dnevnik
Runner zajet ločeno; javna koda nima dodatnih QA označevalcev.
Dokazi: `build/qa/ios-live-invitation-20261031/`, zasloni prek CUA Device Hub,
procesni zajemi `build/qa/invitation-live-20261031/private/`.
Prvi syslog zajem vsebuje samo povezavo/odklop bralnika, brez aplikacijskih
vrstic. Zato notranje diagnostike zagona ne označujemo PASS. Ob naslednjem
koraku uporabiti konzolni priklop na isti proces, če je na voljo; odsotnost
logov ni dokaz odsotnosti napake. Odstranjenih 1.123.236.615 B samo novo
ustvarjenih predpomnilnikov gradnje; podpisani arhiv in dokazi ohranjeni.

## Dogovor o končnem Word poročilu

Uporabnik zahteva posnetek vsakega zaslona pred nadaljevanjem in končno
urejevalno poročilo DOCX, v katerem bo ob posameznem posnetku zapisal pripombe
in želene spremembe. Vsak zaslon dobi številko, naslov, kratek opis predhodnega
dejanja ter prazen prostor za pripombe. Končni Word izdelamo ob zaključku
pregleda, z vizualno preverjenimi stranmi. Ne preskakujemo vmesnih zaslonov.

Trajna mapa gradiva zunaj predpomnilnika gradenj:
`/Users/anzenovsak/Documents/Jivie pregled povabil 2026-10-31/`.
Manifest `screens.jsonl`; izvirni PNG v `screenshots/`.

**001 — Utrip po dovoljenju obvestil**, 31. oktober 2026 ob 10:46:43 CET:
uporabnik je pritisnil Dovoli; Osebno/Utrip prikazuje »Kako želiš začeti?« in
»Odpri povabilo«. Posnetek shranjen z Device Hub gumbom Screenshot, kopiran
v trajno mapo in vizualno preverjen. Povabila še nismo odprli. Izvorni PNG
828 × 1792, brez okvirja Device Hub. Naslednji korak šele po tem zajemu.
# Sprejem povabila: vidna napaka 31. oktobra

Po potrditvi e-pošte in sistemski shranitvi ene obnovitvene datoteke se
aplikacija vrne na pregled istega povabila. Uporabnikov pritisk na sprejem
ne odpre prostora. Pomik navzdol razkrije sporočilo »Dejanje ni uspelo.
Preveri povezavo in poskusi znova.« pod vsemi gumbi, zunaj prvotnega vidnega
dela. Posnetek 012 v zbirki za Word. En dodatni klik pomočnika ob omejenem
zajemu dnevnika ostane na istem zaslonu z isto napako; brez nadaljnjih ponovitev.

Potrjeni problem prikaza: napaka ni dovolj vidna ob dejanju. Tehnični vzrok
sprejema še ni potrjen; besedilo ne dokazuje omrežne napake. `_run` v
`invitation_wizard.dart` izjemo shrani v `_lastError` in jo prikaže prek
`sharingErrorMessage`, ne izpiše pa vzroka v dnevnik. Ne označiti sprejema
ali dodelitve dostopa kot uspešne. Brez sprememb produktne kode ali strežnika.

Uporabnik dodatno pojasni, da pri deljenju vidi samo vlogi Član in Bralec.
»Polni dostop« v deljenem besedilu ostaja neskladje opisa za pregled, ne dokaz
dejansko razširjenih pravic.

## Potrjeni vzrok in popravek sprejema — 31. oktober, 10:29 UTC

Uporabnik naroči zajem dejanske izjeme, ohranitev istega računa/povabila ter
posodobitev iPhona. Samsung odklopi. Diagnostični iPhone zapis potrdi
`accept_invitation → CollaborationApiException(server_error)`. Začasna,
časovno omejena strežniška diagnostika brez argumentov/vsebin zahtev potrdi
`PDOException`, SQLSTATE **22001**, MariaDB **1406**, iz
`NativeNotificationWriter.php:58` prek `NativeCryptoInvitationNotificationV2`.
Identifikator skupine obvestila meri **166** znakov, stolpec `group_key`
pa dovoljuje **120**. Sprejem pade v isti transakciji; ni napaka gesla,
e-pošte, klika ali iPhone platforme.

Popravek obdrži vseh 256 bitov zgoščene vrednosti dokazila v kanonični
base64url obliki. Skupina zdaj meri **111** znakov. ID povabila ostane v
`target_id`, celotna zveza ID/dokazilo pa v nespremenjenem `event_key`.
Bralnik podpira tudi že shranjeno staro obliko. Brez migracije sheme,
spremembe ključev ali obhoda odobritve. Stare zahteve/povabila lahko nadaljujejo.

Lokalni preizkus: izolirana stroga **MariaDB 10.11.19 — 11 kontrol PASS**,
SQLite **10 PASS**. Reprodukcija stare napake 22001/1406, sprejem povabila
z datumom prejšnjega dne, natančna zveza dokazil, združljivost stare skupine,
idempotentna emisija, zavrnjene zamenjave dokazila/povabila/prejemnika,
nekanonični base64, brez samodejne dodelitve članstva, preklic še učinkuje.
Gre za dejanske modele z dokazili na sintetičnem fixture, ne celotni HTTP
avtentikacijski preizkus. MariaDB prvi tek ujame napačno mesto tekstovne
zamenjave v prvem osnutku; popravljeno pred drugim uspešnim tekom. Začasna
baza/container odstranjena; drugi Docker projekti nedotaknjeni.

Aplikacija ob neuspelem dejanju zdaj pokaže vidno sporočilo, poleg obstoječega
inline opozorila. `server_error` ne svetuje napačno zgolj preverjanja povezave.
Nov widget preizkus **1 PASS**: napaka vidna, isti token ostane, ponovni
sprejem nadaljuje isti postopek. Analiza: 0 napak/opozoril, 5 starih info.
Stari uspešni testi niso ponovno zagnani; tamkajšnji test zamenjave hash je
prilagojen novemu zapisu za prihodnje izvajanje.

### Produkcijska namestitev

31. oktober **10:29:51 UTC**: zamenjana samo
`NativeCryptoInvitationNotificationV2.php`, izvor SHA-256
`47fb649f6b48e66f5b16cea27e323d550729fc4a957ef24428341695ac71644f`
→ `b0ca018f7564b8f8079448b6c55976bd8b148d0e7f08e8d90ec08c28cc9f13ff`.
Predhodna kopija v zasebni mapi `invite-diag-20261031`, PHP lint PASS,
kandidat in nameščena datoteka exact hash. Brez DDL/ročnih podatkovnih sprememb.
Dva poskusa priprave kandidata sta bila ustavljena zaradi PHP sestave ukaza,
preden je prišlo do spremembe produkcijske datoteke; tretja priprava exact PASS.
Začasna diagnostika `NativeApiController.php` je že odstranjena in datoteka
vrnjena na prvotni hash `a1e6b072ac368f6644ba218d9c7245bd1b58d52d9f64096daf0a2d8d2f494a0b`.
Zasebni dokaz izjeme ohranjen, brez tokenov/ključev/argumentov v zajemu.

### iPhone

Končni archive PASS; ena končna namestitev iste `si.triparna.jivie` 1.11.3(35),
razvojni podpis in entitlements enaki prvotni gradnji. Diagnostična overlay koda
odstranjena; vsi lib Dart izvori v arhivu izenačeni s trenutnim root.
Normalni SIGTERM pred kopijo, šifrirana baza/Application Support **4 datoteke
pred/po namestitvi byte-exact**. Podatki/račun/povabilo ostanejo. Keychain ni
spreminjan. To ni nova TestFlight/Google Play izdaja.

Pri prvi diagnostični namestitvi prej v tej seji je širša primerjava vseh
nekaterih nepredpomnilniških datotek zaznala spremenjen SplashBoard in
nastavitev notification IDs. Ukaz brez set-e je kljub temu zagnal app; zapisano
kot omejitev, ne prikrit PASS. Šifrirane 4 datoteke so bile enake; druga in
končna namestitev uporabljata strogo preverbo s set-e. Zasebne kopije hranjene
v `~/Library/Application Support/JivieLocalTest/20261031-invitation-exception`.

**Posnetek 014**: po končnem zagonu odprt predogled istega povabila za anze.test,
aktiven gumb »Strinjam se in sprejmi povabilo«, brez napake. Na tem zaslonu se
ustavimo za uporabnika; dejanski sprejem po popravku in nadaljnja odobritev
na produkciji še nista potrjena. Včerajšnji drug prejemnik ni bil preizkušen;
popravek je skupen strežniku in ne zahteva ustvarjanja novega povabila.
Dokazi: `build/qa/invitation-exception-20261031`, manifest posnetkov v Documents.

## Posnetek 015 — uporabnikov sprejem po popravku

31. oktober 2026, po končni posodobitvi: uporabnik enkrat pritisne
»Strinjam se in sprejmi povabilo«. Device Hub potrdi zaslon istega računa
anze.test z gumbom **Preveri dostop** in besedilom **Povabilo je sprejeto.
Pošiljatelj lahko dokonča odobritev dostopa v svoji aplikaciji.** Napake ni
videti. Posnetek 015 shranjen v trajni zbirki za Word; brez ponovnega sprejema.
To potrjuje uspešno nadaljevanje istega povabila na iPhonu, še ne dejanskega
odprtja deljenega prostora ali dokončane odobritve/ključev.

Kratek 8-sekundni procesni dnevnik po dejanju ne vsebuje relevantnih dogodkov;
ni retroaktivni zapis samega klika in ga ne štejemo za dodaten dokaz uspeha.
Dokaz: `build/qa/invitation-live-20261031/private/015-ios-log-20261031T103425431120Z`.
Bralni dostop do odprte cPanel konzole je odpovedal (`browser.user unavailable`),
tudi po ponovni pridobitvi istega zavihka. Brez strežniške potrditve ali mutacij
v tem koraku. Naslednje: pošiljatelj na Samsungu odpre Jivie in isti prostor;
preverimo obvestilo oziroma dokončanje dostopa, iPhone ostane na tem zaslonu.

## Posnetek 016 — Samsung push vodi v ročno potrditev

Uporabnik priklopi S25, poroča o prejetem push in kliku nanj. Screenshot potrdi
»Potrditev dostopa«, testno gospodinjstvo, Član/finance ogled in urejanje/
upravljanje dostopa članov ter **Potrdi dostop**. Android javna 1.11.3(35),
PID 26851. Sprejem/dodelitev ni ponovno sprožen; podatki nespremenjeni.
Uporabnik opozori na dogovorjeno samodejno dokončanje po odprtju aplikacije.

Izvorni pregled: `notification_target_view.dart:102–150` ob invitationAcceptance
neposredno odpre `CryptoInvitationPage`; `_load` tam pripravi pregled, `_continue`
pa kliče `admit` šele ob kliku. Ta pot ne počaka na rezultat avtomatske odobritve.
Ločeni `ForegroundInvitationApprovalCoordinator` samodejno obdeluje shranjene
Send namere, vendar napake lovi brez vidne diagnostike; vrnjene pending razloge
runner trenutno ne objavi. Zato screenshot potrjuje napačno/dvojno UX pot,
NE točnega vzroka, zakaj avtomatika pri tem povabilu še ni zaključila.
Omejen bralni logcat trenutnega procesa potrdi zagon FCM background engine ob
11:34:02 in eno Flutter frame-time opozorilo ob 11:35:15; nima konkretnega
razloga autoapproval. Ne pripisovati tega opozorila neuspehu povabila.

Predlagana naslednja sprememba: ob kliku push naj ista preverjena lokalna Send
namera najprej dokonča dostop prek obstoječega koordinatorja; prikaz napredka
in rezultata, ročni pregled samo ob dejansko spremenjenih pravicah/identiteti
ali manjkajočem izvirnem soglasju. Najprej zajeti natančen pending razlog,
ne obiti dokazil/varoval in ne ustvariti novega povabila. Ta korak je le pregled,
brez implementacije, namestitev ali posegov na strežniku.

## Posnetek 017 — po enem ročnem Potrdi dostop

31. oktober, 11:40 CET. Samsung po uporabnikovem kliku kaže rdeče
»Povabilo ni veljavno, je poteklo ali je že porabljeno.« Ter gumba Čakajoče
odobritve/Ponovi preverjanje. Posnetek 017 trajno shranjen. iPhone brez dotika
še kaže sprejeto povabilo in Preveri dostop. Samsungov logcat istega procesa
26851 ne vsebuje konkretne izjeme tega klika, le prejšnji FCM zagon in
frame-time opozorilo. Iz generičnega sporočila ne sklepamo, da je povabilo
poteklo ali da je dostop izgubljen. Možna sočasna samodejna dokončitev in
zastarel ročni pregled še nista potrjena. Brez ponovnega sprejema/odobritve,
novih povabil ali namestitev. Naslednji ciljni korak: iPhone en Preveri dostop,
kar loči že dokončano dodelitev od dejanskega zastoja.

## Posnetek 018 — deljeni prostor na iPhonu odprt

Po enem uporabnikovem »Preveri dostop« se zapre povabilo in odpre Utrip
deljenega testnega gospodinjstva. Ime prostora je vidno, oblaček zelen s
kljukico. Posnetek 018 shranjen za Word. Potrjeno dejansko odprtje prostora
na prejemnikovi napravi; še ne nova izmenjava zapisov ali celotna regresija.
Samsungovo prejšnje generično opozorilo torej ni pomenilo, da je dostop
onemogočen. Kateri proces je dokončal odobritev (avtomatski ali del ročnega)
samo iz zaslonov ni mogoče dokazati. Zastarel ročni zaslon/dvojna pot ostaja
UX ugotovitev za poznejšo izdajo; Android ni posodobljen ali spremenjen.

Kratek procesni dnevnik po dejanju: build/qa/invitation-live-20261031/private/018-ios-log-20261031T104228136888Z.
Brez ponovnega sprejema, ponovne odobritve ali novih API dejanj pomočnika.
Naslednji uporabnikov korak: na iPhonu Planer → Opravila, brez novega vnosa,
za posnetek in pregled vsebine deljenega prostora.
