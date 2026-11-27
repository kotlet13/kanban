# Povednejša sistemska obvestila — 13. november 2026

Uporabnik je po pregledu obvestil na Androidu naročil lokalno izboljšavo
besedil in teste med odsotnostjo oziroma zaklenjenim Macom. Delo na
koordinatorju dovoljenj poteka v drugem chatu; ta sprememba se nanaša na
prikaz sistemskih obvestil, ne na dovoljenja ali odpiranje zapisov.

## Težava in novo vedenje

Androidov prikaz `displayVersion=2` je tudi pri spremembah nakupov in financ
vedno prikazal »V aplikaciji Jivie imate opomnik.« Nova predstavitev uporablja
omejen slovar dogodkov v slovenščini in angleščini. Primeri:

| Dogodek | Naslov sistemskega obvestila |
| --- | --- |
| `task.assigned` | Dodeljeno vam je opravilo |
| `task.created` | Dodano opravilo |
| `shoppingItem.created` | Dodan izdelek na nakupovalni seznam |
| `shoppingItem.checked` | Izdelek označen kot kupljen |
| `financeAccount.created` | Dodan finančni račun |
| `financeEntry.created` | Dodan finančni vnos |
| `reminder.due` | Opomnik |
| Neznan ali manjkajoč namig | Novo obvestilo |

Besedilo pod naslovom je »Odprite Jivie za ogled podrobnosti.« Slovar pokriva
tudi spremembe in izbrise, projekte, dogodke, ideje, prenose med računi in
sprejem povabila. Prva sprememba lokalnih opomnikov ni spreminjala;
njihovo poznejšo nadgradnjo istega dne opisuje dopolnitev spodaj.

## Zasebnost in združljivost

Strežnik za Android `display2` doda neobvezni `eventKind`, izpeljan samo iz
točno dovoljenega tipa dogodka. Android iz njega izbere lastno prevedeno
besedilo. Polji ponudnika `title` in `body` se še vedno ne izpisujeta.
Imena opravil, prostorov in oseb, finančni zneski ter vsebina zapisov ne
vstopijo v ta slovar ali sistemski povzetek. Tip dogodka je prikazni namig,
ne dokaz vsebine ali dovoljenje za dostop.

Novi Android s starim strežnikom prikaže nevtralno obvestilo. Stari Android
nov namig prezre in ohrani stari prikaz; za povednejše Androidovo besedilo sta
potrebni nadgradnji aplikacije in strežnika. Novi strežnik uporabi isti fiksni
slovar za naslove
šifriranih obvestil na iOS in starejšem sistemskem načinu dostave.
Obstoječe strežniško pojasnilo pri sprejemu povabila (čakanje na odobritev)
ostane ohranjeno.

Štirje podatki za odprtje, ID-ji obvestil, skupine po računu, zvok, kanali
in pravila dostave ostanejo isti. Novi namig se ne shrani v click payload.
Starejša nešifrirana strežniška predstavitev ostane ločena obstoječa pot.

Skupinski povzetek prej ni razlikoval starejših dogodkov, ampak je za vsako
vrstico ponovil besedilo zadnjega. Zdaj ohrani samo točno prepoznane fiksne
naslove (tudi po menjavi jezika); neprepoznano staro besedilo nadomesti z
»Novo obvestilo«. Ne kopira poljubnih naslovov ali teles iz starih prikazov.

## Preverjanje in meja izdaje

Skupni pričakovani slovar je v
`server/tests/fixtures/notification-presentation-v1.json`. Rezultati ciljne
lokalne kontrole so zabeleženi v `build/qa/notification-wording-20261113/`.

- Flutter: 12 testov PASS v prvi izvedbi (10 novih in 2 prilagojena). Preverjeni
  so SL/EN slovar, mešani skupinski povzetki, stari in neznani namigi,
  izločanje zasebnih besedil, nespremenjeni ID-ji in podatki za odprtje ter
  dejanski argumenti pluginovega method channel za oba načina zvoka.
- PHP 8.4.24 v izoliranem vsebniku brez omrežja: 522 kontrol PASS v prvi
  izvedbi za 37 vrst dogodkov, oba jezika, vse tri načine dostave, varne
  nadomestne naslove in ohranjeno staro nešifrirano pot. Sintaksa vseh štirih
  novih oziroma spremenjenih PHP datotek PASS.
- `flutter gen-l10n` PASS. Celotna analiza delovnega drevesa je našla
  17 napak, 2 opozorili in 650 informacij zunaj spremenjenih datotek;
  to ni uspešna analiza celotnega projekta. Napake so v drugih testih in
  `tools/diagnostics/qa_reliable_diagnostics.dart`; tega ločenega dela ne
  spreminjamo zaradi obvestil.
- Ciljna analiza vseh sedmih novih oziroma spremenjenih Dart datotek:
  0 ugotovitev. `dart format` in `git diff --check` PASS. Vseh 24 ob začetku
  že spremenjenih sledljivih datotek je ohranilo isti SHA-256.
- Neodvisen pregled: GO za lokalno spremembo. Preverjanja uporabljajo
  nadomestni native method channel ter sestavo strežniških sporočil v
  pomnilniku, ne pravega FCM/APNs ali telefona.

Ni spremembe produkcije, namestitve na telefon ali trgovinske izdaje.
Lokalni testi ne potrjujejo resničnega prikaza v Android/iOS centru obvestil
ali odpravljene težave pri kliku. Fizični preizkus ostaja za uporabnikovo
vrnitev. Predhodno pripravljen arhiv za dovoljenja te spremembe še nima.
Pri prihodnji strežniški namestitvi sodijo skupaj `NativeFcmTransport.php`,
`NativePushPresentation.php` in novi `NativePushNoticeCopy.php`; samega
transporta brez novega helperja ne nameščamo.

## Dopolnitev: ročni opomniki, rok in odlog

Uporabnik je po pojasnilu razlike med strežniškim zvončkom in lokalnim rokom
izrecno naročil »Ok, nadgradi se to«. Mac ostaja zaklenjen; delo je lokalno.

| Načrt | Novi slovenski naslov |
| --- | --- |
| Ročni strežniški opomnik za opravilo na izbrani datum | Opomnik za opravilo |
| Ob roku opravila, samodejno ali izrecno z odmikom 0 | Rok opravila |
| Uro ali dan pred rokom | Opomnik pred rokom opravila |
| Ročni opomnik za dogodek | Opomnik za dogodek |
| Lokalni začetek dogodka | Začetek dogodka |
| Finančni opomnik | Finančni opomnik |
| Lokalni odloženi opomnik | Odloženi opomnik |
| Manjkajoči ali neujemajoči podatki | Opomnik |

Vsi imajo tudi angleški prevod. Telo ostane »Odprite Jivie za ogled
podrobnosti.« To so vrste opomnikov, ne naslovi uporabnikovih opravil ali
zneski. Androidov skupinski povzetek prepozna tudi te naslove in jih ob
menjavi jezika prevede, ne prekopira poljubnih starih besedil.

Lokalna pot prenaša odmik samo kot efemerne prikazne podatke v `ReminderPlan`.
Čas, razlog, trajni ključ, ciljne reference in podpis odloga ostanejo isti.
Obstoječ odlog zato ostane veljaven; dobi naslov »Odloženi opomnik«, tudi če
je prvotni načrt pomenil uro pred rokom. Razporejevalnik sam izbere varno
besedilo, ne zaupa `request.title` ali `request.body`.

Sprememba naslova povzroči enkratno osvežitev prihodnjega OS načrta z istim
ID-jem. Že zapadel načrt, ki še čaka na nenatančni Androidov alarm, in že
prikazano obvestilo ohranita staro besedilo. Izjema velja samo za točno
prepoznano staro »Jivie« + prevedeno splošno besedilo in nespremenjene ostale
elemente prstnega odtisa. Ne širimo ohranitve na zasebna stara besedila ali
spremenjen čas/cilj/zvok/jezik. `presentationVersion` ostaja 3, brez novega
globalnega preklica ali ponovnega opozarjanja zapadlih zapisov.

Strežnik vrsto izpelje šele po obstoječem preverjanju upravičenosti do dostave.
Poišče točno pripadajoči dostavljeni opomnik: pri deljenem opravilu ID,
revizijo, nastavljalca in tarčo; pri lastnem opomniku obstoječi hash dogodka,
račun in tarčo. En read-only pregled preveri največ 100 kandidatov lastnega
opomnika; starejši zapis zunaj tega okna dobi splošni naslov. Manjkajoč,
preklican, urejen ali neujemajoč se zapis in napaka PDO pri dodatnem branju
pomenijo splošni naslov, ne novega razloga za zavrnitev dostave.

Android `display2` dobi neobvezni, omejeni `reminderKind`, veljaven samo ob
`eventKind=reminder.due`; iOS in starejši način dostave ohranita štiri
usmerjevalna polja. Šifrirani strežniški prikaz ostaja brez vsebine zapisov.
Obstoječa nešifrirana starejša strežniška pot še naprej uporablja svoj
naslov zapisa in prostora, kot že pred tem posegom.

Prejemniki in načrtovanje ostanejo nespremenjeni: samodejni lokalni rok še
vedno izhaja iz dostopnih opravil, brez novega filtra po zadolženem; ročni
strežniški opomnik uporablja obstoječo izbiro prejemnikov. Tudi preprečevanje
podvajanja, nastavitve kanalov, zvok, dovoljenja in preverjanje dostopa ob
odprtju ostanejo po obstoječih poteh.

Dokazi dopolnitve so v `build/qa/reminder-wording-20261113/`. Končni izidi
so zapisani v `outcome.json`; starega prvega kroga ne prepisujemo.

- Flutter: 60 ciljnih testov PASS (30 novih, 30 prizadetih obstoječih).
  Prvi lokalni sklop 36 PASS, prikazni sklop 23 PASS, oba v prvi izvedbi.
  Realni SQLite preveri odmike 0/60/1440 in ohranitev starega podpisa odloga;
  migracijski testi preverijo zapadle/prikazane/prihodnje opomnike, varne
  stare naslove in zavrnjene neujemajoče se reference.
- Prvi poskus dodatnega testa koordinatorja se je ustavil pri prevajanju
  sočasno spremenjenega `shared_finance_workspace.dart`, ki je zahteval še
  neobstoječi prevod `financeOverviewPlanning`. Log neuspeha ostaja ohranjen.
  Brez posega v finančni zaslon je druga izvedba preverjanja uporabila
  samostojno ozko testno datoteko: pravi koordinator in adapter, trije načrti,
  nadomestni scheduler, nespremenjeni čas/zvok/reference in callback PASS.
  To ni uspeh izvirnega širšega testa ali celotne aplikacije.
- PHP 8.4.24 v izoliranem vsebniku brez omrežja: 128 novih kontrol in 13
  prizadetih obstoječih kontrol opomnikov PASS v prvi izvedbi; lint 6 datotek
  PASS. Podpisani absolutni opomnik je prestal pravi lokalni due/push worker
  za lastni račun in zadolženega; nekdanji zadolženi je zavrnjen, napaka
  dodatnega SQL branja pa ohrani splošno dostavo. Relativne variante imajo
  dokaz resolverja in prikaza iz SQLite, ne novega celotnega shranjevanja.
- `flutter gen-l10n`, oblikovanje in pregled presledkov PASS. Ciljna analiza
  spremenjenih Dart datotek je brez končnih ugotovitev; eno začetno
  oblikovno opozorilo v novem testu je odpravljeno. Analize celotnega projekta
  iz prvega kroga ne označujemo kot uspešne.
- Vseh 24 sledljivih že ob začetku prvega kroga spremenjenih datotek drugega
  dela je ohranilo isti SHA-256. Sočasno nastalih finančnih sprememb nismo
  spreminjali. Neodvisen pregled prikaznega dela: GO z zgornjimi mejami.

Za poznejšo strežniško namestitev je poleg prej navedenih treh PHP datotek
potreben tudi spremenjeni `NativePushWorker.php` in novi
`NativePushReminderKind.php`.

Naslovi opisujejo namen razporeditve, ne zagotavljajo točne ure dostave.
Prejšnja ugotovitev `scheduling_consent_generation_pending` pri shranjevanju
relativnega opomnika ostaja ločena in ni odpravljena s prikaznim posegom.
Ta dopolnitev nima nove aplikacijske gradnje, namestitve, strežniške izdaje,
FCM/APNs dostave ali fizičnega klika. Predhodni arhiv za dovoljenja tudi te
dopolnitve še ne vsebuje.
