# Jivie

**22. november — fizični preizkus Mac → iPhone.** iPhone je prejel sistemsko
obvestilo za novo dodelitev v `test_gosp`. Klik v zvončku je odprl pravo
opravilo v 58,657 ms z nič zahtevami HTTP. Gre za eno odpiranje pri mirujoči
sinhronizaciji. [Potek in primerjava s prejšnjo meritvijo](docs/TASK_REMINDER_RECIPIENTS_2026_11_05.md#22-november--fizično-odpiranje-opravila-iz-zvončka).

**22. november — lokalni preizkus sinhronizacije.** Vsi štirje zadnji testi
so uspeli. Popravljeni test ročne sinhronizacije je v enem zagonu potrdil, da
uspeh počisti prejšnjo napako in da izpad povezave vrne `network`.
[Izid popravljenega testa](docs/LOCAL_INTEGRATION_FIXES_2026_11_16.md#popravljeni-test-ročne-sinhronizacije).

**16. november — lokalna popravka po Mac pregledu:** SQLite migracija 12 odpravi
neskladje razloga nadgradnje politike; koordinator loči sinhronizacijo starega
in novega računa. 37 ciljnih kontrol PASS, štiri popravljene kontrole še čakajo
na izrecno izjemo za ponovitev po STOP3. Analiza: 0 napak/opozoril, 650 informacij.
Brez namestitve ali posegov v iPhone/produkcijo.
[Popravki, dokazi in preostale omejitve](docs/LOCAL_INTEGRATION_FIXES_2026_11_16.md).

**14. november — skupno lokalno preverjanje na Macu:** 438 različnih kontrol
PASS, 8 FAIL, 1 BLOCKED in 2 SKIP; analiza brez napak/opozoril, 650 informacij.
Dejanski lokalni HTTP potrdi vrt formata 4 med dvema računoma, finančni izračun
in odprtje shranjenega obvestila brez HTTP. Nepodpisana Mac gradnja uspešna;
brez zagona/namestitve in brez iPhone testa. Odprta je potrjena obstoječa SQLite
napaka obnove zavrnjenih zapisov ter več testnih/migracijskih kontrol.
[Celotni izidi in meje](docs/LOCAL_INTEGRATION_MAC_2026_11_14.md).

**13. november — finančni pregled po mesecih in letih, lokalno:** osnovni
pregled ima strnjene mesece v razponu ±6 mesecev, zložljiva leta in izbiro celega
koledarskega leta. Prihodki, odhodki, načrtovani del ter končno/pričakovano stanje
so jasno ločeni; razlage so za vprašajčkom. Osebni, skupni in zbirni pregled
uporabljajo isto strukturo. 97 ciljnih kontrol PASS, ciljna analiza brez ugotovitev.
[Izvedba in meje](docs/FINANCE_OVERVIEW_2026_11_13.md). Preizkus na uporabnikovem
Macu in fizičnem iPhonu še sledi; brez namestitve ali objave.

**20. oktober — manj ponavljanja dokazil pravic pri financah:** zaporedna
branja istega prostora uporabijo isto preverjeno podlago s prvotno
petsekundno mejo. Testni cikel: 54 → 47 HTTP zahtevkov, 13 → 6 snapshotov
in približno 44 % manj prenesenih podatkov v odgovorih. Petnajst novih kontrol, en
prizadeti obstoječi primer in primerjalni HTTP tok PASS; podatki ohranjeni.
[Izvedba, meritve in meje](docs/E2EE_FINANCE_AUTHORITY_REUSE.md).
Brez produkcijske ali native namestitve.

**20. oktober — manj poizvedb o strežniških funkcijah:** znotraj enega
synca se javni capability odgovor pridobi enkrat na način avtentikacije.
Dejanska primerjava:17→2 capability klica,69→54 HTTP zahtevkov skupaj
(približno22 % manj).21novih testov in primerjalni HTTP tok PASS, podatki
ohranjeni; dokazila pravic in svežina nespremenjeni.
[Izvedba in meritve](docs/E2EE_SYNC_CAPABILITY_DISCOVERY.md).
Brez produkcijske ali native namestitve.

**20. oktober — manj prenosa že preverjene zgodovine računa:** običajni
testni sync prejme714.801 B namesto1.363.662 B odgovorov (približno48 % manj).
Število zahtevkov ostane69, pomemben časovni pospešek ni dokazan.
14novih ciljnih kontrol in primerjalni HTTP tok PASS; podatki ohranjeni.
[Izvedba in omejitve](docs/E2EE_AUTHORITY_DIRECTORY_TRANSFER.md).
Svežina pravic, podpisi in urnik so enaki; brez produkcijske namestitve.

**20. oktober — izmerjena hitrost običajne sinhronizacije:** na ohranjenem
majhnem lokalnem testnem naboru tri osvežitve brez novih vnosov trajajo
1,05–1,10 s, vsaka69 HTTP/1,32 MB odgovorov; en urejen naslov1,94 s/137 HTTP.
Brez napak ali429, podatki ohranjeni. Authority snapshot odgovori predstavljajo
89,4 % prenosa običajnega cikla. [Meritev in omejitve](docs/E2EE_SYNC_SPEED_2026_10_20.md);
to ni meritev telefona/interneta ali dokaz pospešitve proti prejšnji izdaji.

**20. oktober — skupno preverjeno branje financ v izvoru:** glavni finančni
pull, izbira računov in povezana plačila znotraj iste obdelave prostora
ponovno uporabijo nespremenjeno preverjeno podlago. Novi ciljni testi20 PASS,
dejanski HTTP finančni del58 →39 zahtevkov/7 →4 pullov; isti saldo/vnosi.
Prihranek časa ali bajtov celotnega cikla ni dokazan. Pozneje je odpravljena tudi
[napaka samodejne obnove zastarele izbire računov](docs/E2EE_ACCOUNT_CHOICES_STALE_RECOVERY.md):
12novih ciljnih kontrol in isti dejanski HTTP tok PASS, podatki ohranjeni.
[Izvedba, meritve in meje](docs/E2EE_FINANCE_READ_REUSE.md). Brez nove sheme,
namestitve ali spremembe urnika/Firebase; produkcija in stari QA nedotaknjeni.

**20. oktober — združeno pridobivanje pravic v izvoru:** nova izbirna metoda
FamilyHub sestavi račun, prostor in dovoljene projekte v omejen skupen
odgovor; odjemalec ohrani preverjanje podpisov in obstoječo kratko mejo
ponovne uporabe. Novi ciljni testi vključujejo sočasni odvzem na MariaDB.
Dejanska sintetična HTTP pot: 14 → 4 zahtevki, JSON rezultati 32.460 → 67.991
bajtov; to ni meritev celotnega native cikla. [Izvedba, meje in možna nadaljevanja](docs/E2EE_AUTHORITY_BATCHING.md).
Urnik sinhronizacije/push ostaneta ista. Gostovanja in aplikacije niso
nameščene na novo; večji prostori uporabljajo omejene pakete in točne
nadomestne poti. Ni spremembe sheme ali migracije podatkov.

**18. oktober — E2EE nadgradnja v zaključnem preverjanju izvora:** lokalni
vault, obnovitvena datoteka, podpisani imenik v2 in Capture3 so povezani pod
izrecnim preview varovalom. Migracija, sveža FILE obnova in povezani
poslovni zaključek ter seznam/umik migriranih opomnikov use3 so potrjeni;
celotni Flutter66 je razkril regresije, ki sta jih prizadeti ponovitvi69/70 zaključili.
Analiza ima0 error/0 warning ter510 info; ne trdimo novega svežega celotnega teka.
Generacija B, sveža FILE obnova in običajno branje priponke so potrjeni. [Izvedba](docs/E2EE_IMPLEMENTATION.md#dokazi-in-končno-preverjanje)
vodi dejanske rezultate, izvorne vezave in odprte meje, vključno z dragim prvim
hladnim prenosom. [Protokol](docs/E2EE_PROTOCOL.md) in
[načrt](docs/E2EE_UPGRADE_PLAN.md) ohranita pogoje P0/P8; neodvisni pregled,
fizične kontrole in izdaja še niso potrjeni. Lokalna uporaba ostane brez računa.
Računska FILE ni podatkovna kopija in je Jivie SMTP ne pošilja. Stari berljivi
viri/kopije še obstajajo; dogovorjeni30-dnevni rok za gostovanji začne teči
šele po dokumentirani dejanski uspešni obnovi nove šifrirane kopije.
Ni spremembe gostovanj, app verzije, gradnje ali trgovinske oddaje.

**17. oktober — hierarhični izbirnik prostorov izveden v izvoru:** razširljivi prostori
s projekti, iskanje po zloženih vejah in razdelek »Deljeno z mano« glede na
trenutno lastništvo. [Izvedba in preverjanje](docs/SPACE_PICKER_HIERARCHY_IMPLEMENTATION.md).
[Strežniški predpogoji](docs/server/SPACE_PICKER_RELEASE_PREREQUISITES.md);
ni nadgradnje strežnika ali trgovinske oddaje.

**17. oktober — računi organizacije in projektni pregledi izvedeni v izvoru:** račun
pripada prostoru, projekt pokaže svoje prilive in stroške brez podvajanja
ali rezervacije denarja. Zabeležena tudi napaka dodajanja v organizacijo.
[Izvedba in preverjanje](docs/ORGANIZATION_FINANCE_IMPLEMENTATION.md).
[Strežniški predpogoji pred izdajo](docs/server/ORGANIZATION_FINANCE_RELEASE_PREREQUISITES.md):
potrebna je nova usklajena koda FamilyHuba, brez DDL. Gostovanja niso nadgrajena.

**16. oktober — iOS 1.10.1 (31) uspešno naložen v Apple:** aktualni izvor se
ujema z Android31, novi arhiv/Store IPA in 23 ciljnih preizkusov so preverjeni.
Xcode potrjuje »App upload complete«, Safari pa Apple obdelavo »Complete«.
Vključitev v TestFlight še ni potrjena zaradi napake Applovih nastavitev; nove iPhone/iPad SL/EN slike
so pripravljene, še niso naložene. [Izdajni dokazi](docs/release/IOS_TESTFLIGHT_1_10_1.md).

**16. oktober — Android 1.10.1 (31) oddan javno:** povečava preglednic z dvema
prstoma, gumbi za povečavo in pomoč s primeri vseh podprtih formul.
Google Play potrjuje »Spremembe v pregledu«; nova različica še ni potrjeno
objavljena. Strežnik ostane isti. [Izdajni dokazi](docs/release/SPREADSHEET_ZOOM_1_10_1.md).

**16. oktober — poenostavljena povabila in prostori izvedeni v izvoru:** namenski
čarovnik za prvi vstop, ločena pravila sodelovanja, neposredno deljenje iz prostora
in »Sinhroniziraj z oblakom« že pri ustvarjanju gospodinjstva ali organizacije.
Spletno povabilo jasno vodi do namestitve in nazaj; FamilyHub doda varno vabljenje
po uporabniškem imenu in atomsko ponovno pošiljanje. [Izvedba in preverjanje](docs/INVITATION_AND_SHARING_IMPLEMENTATION.md).
Gostovanja in nameščene aplikacije še niso nadgrajeni; Google Play zahteva novo
izrecno potrditev, Apple ostaja odložen.

**16. oktober — preglednice in priloge izvedene v izvoru:** organizacijska
mreža z osnovnimi formulami, strežniškim zaklepom in obnovljivimi osnutki;
PDF/dokumentne priloge s preverjenim prenosom, deljenimi pravicami in izbrisom.
[Izvedba, testi in meje](docs/TABLES_AND_ATTACHMENTS.md). Ni nadgradnje
produkcije ali nove Google Play oddaje.

**15. oktober — ponovna povabila:** po preklicu in novem povabilu istemu e-naslovu v istem prostoru seznam kaže »Ponovno poslano povabilo« in skrije stare preklicane poskuse.35 ciljnih UI preverjanj PASS; [dokazi](docs/INVITATION_RESEND.md). Samo izvor, brez nove trgovinske oddaje.

**15. oktober — kontrast ikon:** popravljeno shranjevanje v vrtu in vseh skupnih urejevalnikih ter sorodna gumba v nakupih/Idejniku. Svetla in temna tema, 63 ciljnih preverjanj PASS; [dokazi](docs/EDITOR_ICON_CONTRAST.md). Samo izvor, brez nove trgovinske oddaje.

**15.oktober — projektni meni:** odprti deljeni projekt ima en meni za urejanje, arhiviranje, brisanje in prijavo vsebine.36 ciljnih preverjanj PASS; [dokazi](docs/PROJECT_MENU_FIX.md). Lokalni popravek čaka naslednjo izrecno odobreno izdajo.

**15.oktober — zaključevanje opravil:** lokalno popravljen krogec v skupnem pregledu ter status v podrobnostih/urejevalniku,65 ciljnih preverjanj PASS. [Izvedba in preverjanje](docs/TASK_COMPLETION_FIX.md). Naslednja Google Play oddaja zahteva novo izrecno uporabnikovo potrditev.

**15. oktober — popravek privzetega zvoka:** nova oziroma manjkajoča nastavitev zvoka je vključena. Vse že shranjene nastavitve ostanejo nespremenjene; brez selitve ali množičnega prepisovanja. Android1.9.1(29) je oddan v javni pregled, FamilyHub0.14.1 je nameščen na produkciji/test1; stanje vodi [izdajni zapis](docs/release/DEFAULT_SOUND_1_9_1.md).

**12. oktober — namizna prenova izvedena:** macOS/Windows/Linux imajo neposredno
stransko navigacijo, iskanje, urejanje ob seznamu, platformne menije in bližnjice.
Namizne finance/projekti/Utrip/Idejnik izkoristijo širino; osnutek preživi spremembo
velikosti. **695 testov PASS /1 preskok**, dodatno majhno okno pri2× PASS,
analiza čista in izolirana macOS Debug gradnja PASS.
[Dokazi in meje](docs/DESKTOP_UX.md). Windows/Linux izvorni gradnji ter fizična
uporaba še niso potrjeni. Ni nove mobilne/trgovinske izdaje ali spletne spremembe.

**12. oktober,21:04 — interna1.7.0(25) Aktivno:** nova podoba Utrip/Planer/Prostor/
Več je objavljena za isti domači(15). Podpis/Firebase/8 dovoljenj ohranjeni,
320 zamrznjenih vhodov in vse izdajne kontrole PASS.
[Izdajni dokazi](docs/release/UNIFIED_UX_RELEASE.md). **jivie.app posodobljen**
z novo galerijo in SL/EN predstavitvijo;16 živih HTTPS/hash PASS po sveži kopiji.
6 novih Android posnetkov/opisi so shranjeni v Play osnutek. Fizična posodobitev
telefona še sledi; javna mobilna in Apple izdaja nista izvedeni.

**12. oktober — enoten mobilni vmesnik:** Utrip · Planer · Prostor · Več so stalni
cilji za Android/iOS in namizje. Planer združuje opravila, koledar in Idejnik;
Utrip prikazuje dejanske dogodke, naslednjih sedem dni in projekte. Skupna svetla/
temna podoba, dostopni dotiki in prilagoditev povečanemu besedilu. **651 testov PASS /
1 opt-in preskok**, analiza brez ugotovitev, Android debug in iOS simulator build PASS.
[Izvedba in meje](docs/UNIFIED_MOBILE_UX.md). Ni nove trgovinske izdaje;
aktivni Android ostaja1.6.1(24). Fizični iPhone in VoiceOver/TalkBack še sledijo.

**12. oktober,15:36 — spletna zasebnost objavljena:** shranjeno geslo za **jivie**
je omogočilo prijavo. SL/EN fotografije in pravila prijav so zdaj na javnih straneh;
vseh8HTML HTTPS/hash/cache PASS, zasebna kopija in ostale datoteke ohranjene.
[Dokazi](docs/release/ANDROID_PHOTOS_DATA_SAFETY.md#objava-po-prijavi-s-shranjenim-geslom).
Data safety vseh11 vrst ostaja shranjen osnutek za oddajo v pregled; ni javne
mobilne izdaje, nove gradnje ali Apple spremembe. Ovira prijave spodaj je odpravljena.

**12. oktober — Android fotografije:** vseh 11 vrst Data safety, vključno s Photos,
je izpolnjenih in dejansko shranjenih kot osnutek. Ni oddaje v pregled/javne objave.
SL/EN spletna zasebnost je pripravljena, objava čaka poteklo prijavo **jivie** in
vrnitev lastnika. [Matrika in dokazi](docs/release/ANDROID_PHOTOS_DATA_SAFETY.md).
Android1.6.1(24)/8 dovoljenj/strežniki nespremenjeni, Apple odložen; uporabnik je
potrdil fizično delovanje popravljene rokice.

**12. oktober,12:36 — interna1.6.1(24):** popravljena rokica Idejnika po
risanju/izbiri/pinch/reentry,20 ciljnih UI PASS in čista ciljna analiza.
Aktivno za isti domači(15), podpis/Firebase/8 dovoljenj ohranjeni.
[Dokazi](docs/release/IDEAS_PAN_ZOOM_RELEASE.md). Fizični preizkus popravka še sledi.

**12. oktober,11:52 — interna1.6.0(23):** Idejnik s fotografijami je Aktivno za
isti domači(15). Test2 je FamilyHub0.13.0/schema17 po sveži dejanski obnovi
90 tabel/149 vrstic/2 datotek in ohranjenem prehodu na92 tabel. Isti računi,
identiteta, podpis, Firebase in8 dovoljenj; brez novih media/storage/kamera pravic.
[Dokazi in fizični naslednji korak](docs/release/IDEAS_RELEASE.md). Telefon še ni
potrjeno posodobljen; Mac/iOS/splet/produkcija/javna oddaja niso spremenjeni.

**12. oktober — Idejnik, lokalno izveden:** uredljive table z besedilom, risbami,
normaliziranimi fotografijami in nanje vezanimi oznakami. Lokalni prostori ter
izbirno deljenje gospodinjstva/organizacije/projekta; osnutki, obvestila, konflikti,
kopije in obnova brez starega strežnika. Izvor FamilyHub0.13.0/schema17, odjemalec
schema9/kopija5. Preverjeni dejanski Dart/HTTP, tri strežniške baze in migracije,
42 ciljni UI/13 novi podatkovni testi ter Android/web gradnji; analiza brez ugotovitev.
[Dokazi in meje](docs/IDEAS_IMPLEMENTATION.md). Gostovanje, aktivni Android1.5.2(22),
iOS/Mac, splet in javna oddaja s tem niso nadgrajeni.

**12. oktober,08:54 — interna1.5.2(22):** prijava vsebine ob naslovu, spodaj
poravnana ikona brisanja, Prekliči in ikona Shrani. Sorodni urejevalniki so
usklajeni;133 ciljnihUI PASS/čista analiza. Aktivno za isti domači(15),
[dokazi](docs/release/EDITOR_ACTIONS_RELEASE.md). Fizična nadgradnja še sledi.

**12. oktober, 08:22 — interna1.5.1(21):** prijave so v meniju »…« ali podrobnostih,
pregledi brez stalnih zastavic. Aktivno za isti domači (15), podpis in Firebase
ohranjena. [Dokazi](docs/release/CONTEXTUAL_REPORTS_RELEASE.md). Fizična nadgradnja
telefona še ni potrjena; strežnik ostaja isti.

**12. oktober, 07:32 — izdaja pravil/prijav:** Android **1.5.0 (20)** je aktiven na
internem kanalu domači (15), test2 uporablja **FamilyHub 0.12.0/schema16** po preverjeni
kopiji/obnovi in ohranitvi podatkov. [Dokazi](docs/release/MODERATION_RELEASE.md).
Fizična nadgradnja in tok prijav še sledita; test1/produkcija/javna oddaja niso spremenjeni.

**12. oktober — lokalna nadgradnja pravil in prijav:** Jivie in
FamilyHub0.12.0/schema16 sta pripravljena z izrecnim sprejemom pravil, prijavami
skrbniku izbranega strežnika ter obravnavo. **1028 Flutter PASS**, dejanski
Dart/HTTP, 192 PHP kontrol in ohranitev podatkov pri migraciji na treh bazah.
[Izvedba in naslednji korak](docs/MODERATION_AND_REPORTING.md). Gostovanje še ni
nadgrajeno; aktivna interna **1.4.1 (19)** teh novih funkcij še nima.

**Interna 1.4.0 (18), 11. oktober ob 12:41:** očiščena Jivie je aktivno objavljena
na istem internem Android kanalu za **domači (15)**. Podpis, 298 zamrznjenih vhodov,
16 KiB, Firebase in manifest brez širokih medijskih dovoljenj so preverjeni.
[Izdajni dokazi in fizični preizkus](docs/release/CLEAN_ORGANIZER_RELEASE.md).
Objava je opravljena v Codexovem brskalniku z obstoječo organizacijsko prijavo.
Nova namestitev na telefonu še potrebuje preizkus; iOS in javna izdaja ostajata ločena.

**Zaključek odstranitve starega vmesnika, 11. oktober:** Jivie uporablja samo novi
lokalni organizer in FamilyHub. Stari Kanboard zasloni, povezava, modeli, predpomnilnik,
AI in njihove nepotrebne odvisnosti so odstranjeni. **942 Flutter PASS / 13 opt-in
preskočenih**, analiza brez ugotovitev; Android, web, iOS simulator in izolirana
macOS gradnja uspešne. Shranjeni podatki in platformne identitete ostanejo ohranjeni.
[Obseg, dokazila in meje](docs/release/LEGACY_INTERFACE_REMOVAL.md).
To ni nova trgovinska izdaja; nameščena interna 1.3.2 (17) ostaja prejšnja gradnja.

**Popravek centra obvestil, 11. oktober — interna 1.3.2 (17):** ovojnica kaže dejansko stanje prebranosti, neprebrana obvestila so krepkejša in poudarjena. Prebrana obvestila se odstranijo po sedmih dneh od branja; neprebrana ter izvorna opravila in finance ostanejo. [Izvedba, preverjanje in meje](docs/INBOX_READ_STATE_AND_RETENTION.md). Android je aktiven za **domači (15)** od 08:26, nova podpisana Mac gradnja je odprta. Testni strežnik uporablja **FamilyHub 0.11.2/schema15**, po preverjeni obnovi 86 tabel, 273 vrstic in 5.886 zasebnih datotek. Računi in podatki so ohranjeni. [Izdajni dokazi](docs/release/INBOX_RETENTION_RELEASE.md).

**Obvestila, 11. oktober — interna 1.3.1 (16):** Android je aktiven za **domači (15)** od 07:30, nova podpisana Mac gradnja je odprta. Testni strežnik uporablja **FamilyHub 0.11.1/schema15**, po preverjeni obnovi 86 tabel, 247 vrstic in 2.849 zasebnih datotek. Dodana sta **Označi vse kot prebrano** in privzeti push za skupne spremembe; izrecni izklopi ostanejo ohranjeni. **963 Flutter PASS**, 582 ciljnih PHP kontrol PASS. Fizični push preizkus te izdaje še sledi; Mac ima center v aplikaciji. [Izdajni dokazi](docs/release/NOTIFICATION_DEFAULTS_RELEASE.md), [obseg](docs/NOTIFICATION_DEFAULTS_AND_READ_ALL.md).

Jivie (izgovorjeno **dživi**) je brezplačen lokalni organizator osebnega in družinskega življenja: prostega časa, opravil, domačih projektov, nabave in financ. Flutter aplikacija je nastala iz Kanban Connect; izbirno strežniško sodelovanje razvijamo prek vtičnika FamilyHub za Kanboard.

**Uskladitev deljenja, 10. oktober — interna 1.3.0 (15):** član celotnega prostora dobi skupno vsebino, finance ter vse obstoječe in prihodnje projekte. Povabilo samo v projekt ostane omejeno nanj. Člani lahko znotraj deljenega obsega urejajo vsebino in upravljajo finance ter povabila. **947 Flutter PASS / 13 opt-in preskočenih**, dejanski Dart/HTTP in ponovna odprta SQLite brez strežnika PASS, **2505 PHP kontrol PASS**. Analiza ima 35 podedovanih info brez napak/opozoril. Funkcionalni commit `70f6113` in izdajna priprava `e0bc9a1` sta poslana na GitHub. Testni strežnik zdaj uporablja **FamilyHub 0.11.0/schema15**, Android je aktiven za **domači (15)** od 20:07, podpisani Mac 1.3.0 (15) je odprt z ohranjeno prijavo. **Uporabnik je 11. oktobra potrdil prehod Doma in skupno urejanje projekta/opravila ter stroška na dveh napravah.** [Izdajni dokazi](docs/release/SPACE_SHARING_RELEASE.md), [izvedba in meje](docs/SPACE_SHARING_ALIGNMENT.md).

Spodnji zapisi opisujejo predhodne korake in njihove takratne različice.

**Fizični preizkus povabila, 10. oktober:** nova e-pošta → registracija na Macu → izrecni sprejem → prostor **Doma** so potrjeni; drugi račun je član, prvi ostaja lastnik. Odpravljena sta zanka predogleda po registraciji in ponovno shranjevanje odstranjenega oziroma porabljenega povabila. **33 ciljnih testov PASS**, ciljna analiza brez ugotovitev. Nova podpisana Mac gradnja je preverjena tudi po odstranitvi starega povabila in ponovnem zagonu: prijava, izbrani prostor in članstvo se ohranijo, stara povezava se ne vrne. Skupno urejanje med telefonom in Macom ostaja naslednji fizični preizkus. Android objava ostaja nespremenjena. [Dokazi](docs/EMAIL_INVITATIONS.md#ponovitev-po-zatikanju-po-registraciji--10-oktober).

**Stanje sinhronizacije, 10. oktober:** obstoječe statusne vrstice nadomešča kompakten oblak ob naslovu. Dotik odpre čas zadnje osvežitve, napake, čakajoče spremembe in ustrezna dejanja. Rezervirano mesto za ikono osveževanja preprečuje premikanje vsebine; mobilna in namizna postavitev sta preverjeni. **921 Flutter PASS / 12 opt-in preskočenih**, analiza brez napak/opozoril (35 podedovanih info). Sprememba je v izvoru; Android ostaja na interni **1.2.0 (14)**. [Obseg in dokazi](docs/SYNC_STATUS_INDICATOR.md).

**Prvi popravek po resničnem preizkusu povabila:** odpravljen je cikel osveževanja, ki je preprečeval predogled; isto povabilo je nato odprlo obrazec za račun. Dodane regresije uporabljajo resnični kontroler ter celoten tok povezave. Poznejša registracija in ločeni sprejem sta potrjena v zgornjem nadaljevanju. [Podrobnosti](docs/EMAIL_INVITATIONS.md#fizični-preizkus-predogleda--10-oktober).

**Povabila po e-pošti, 10. oktober:** lastnik povabi naslov, prejemnik se v aplikaciji registrira ali prijavi in nato posebej sprejme povabilo. Testni strežnik je nadgrajen na **FamilyHub 0.10.0/schema14** po preverjeni obnovi kopije; nova podpisana Jivie je pripravljena na Macu. **885 Flutter PASS**, 762 ciljnih PHP kontrol na treh bazah in dejanski Dart/TLS/SMTP preizkus so uspešni. Resnični prejem pošte ter preizkus dveh računov še sledita. Android v trgovini ostaja **1.2.0 (14)** brez novega e-poštnega obrazca; ta korak ni nova mobilna objava. [Izvedba in navodila za preizkus](docs/EMAIL_INVITATIONS.md).

**Nadgradnja prostorov, 9. oktober:** v izvoru je izdelana nova razdelitev na [Osebno, gospodinjstva in organizacije](docs/SPACES_NEXT_UPGRADE_PLAN.md), ki nastanejo tudi brez računa. Meni sledi vrsti prostora; organizacijski pregledi združujejo dovoljene projekte. Projektni člani vidijo njegove finance, vodje vse projekte organizacije. Osebno plačilo organizacijskega stroška je povezano z delnimi povračili in izbranim gospodinjskim pregledom. Preneseni podatki ostanejo lokalno dostopni ob izgubi strežnika ali poteku seje; možni sta šifrirana kopija ter izrecna obnova v nove lokalne prostore. [Izvedbeni dnevnik](docs/SPACES_UPGRADE_IMPLEMENTATION.md) vodi rezultate preverjanja in omejitve. FamilyHub 0.9.0/schema13 je zdaj nameščen na ločenem testnem gostovanju po preverjeni obnovi kopije; računi, podatki in nastavitve dostave so ohranjeni. [Dokaz namestitve](docs/server/CPANEL_SETUP.md#14-nadgradnja-prostorov-9-oktobra--familyhub-090--schema13). **Android 1.2.0 (14) je aktivno objavljen za domači (15)**, 9. oktobra ob 20:23. Podpisana gradnja je preverjena; fizični preizkus dveh naprav je naslednji korak. [Izdajni dokaz](docs/release/NOTIFICATION_RELEASE_RUN.md#prostori-in-povezane-finance--aktivna-12014).

**Android 1.1.10 (13): Nastavitve prostora.** Upravljanje članov in povabil je prestavljeno v enoten menijski cilj; stalni gumbi so odstranjeni iz delovnih zaslonov. Pri Vsi/lokalnem načinu je izbira skupnega prostora izrecna, povezave iz računa in obvestil pa odprejo isti cilj. Dodajanje projekta organizacije je samo v projektnem pogledu. [Izvedba in preverjanje](docs/UPGRADE_IMPLEMENTATION.md). Izdaja je aktivno objavljena za domači (15), 9. oktobra 2026 ob 15:43. Preverjeno: 134 ciljnih UI testov, 18 izdajnih testov, analiza brez napak/opozoril in podpisani AAB. Fizični preizkus novega toka še sledi.

**Android 1.1.9 (12), 9. oktober:** odstranjen je podvojeni naslov organizacije, ker naziv že prikazuje zgornji izbor prostora. Izdaja je aktivna za domači (15) od 14:23. Preverjeno: 13 ciljnih UI testov, 18 izdajnih testov, analiza brez napak/opozoril in podpisani AAB. [Izvedba in dokazi](docs/UPGRADE_IMPLEMENTATION.md).

**Preglednejša organizacija, 9. oktober:** razlaga članstva in dostopa je prestavljena v **Začetek uporabe → Organizacija**. Android **1.1.8 (11)** je aktivno objavljen za domači (15), ob 13:30. Preverjeno: 28 ciljnih UI testov, 18 izdajnih testov in podpisani AAB; analiza brez napak/opozoril (37 obstoječih info). [Izvedba in dokazi](docs/UPGRADE_IMPLEMENTATION.md).

**Prenovljen izbor prostorov, 9. oktober:** zaobljen meni z ikonami, oznakami vrste prostora, kljukico izbire in ločeno možnostjo Nov prostor. **Android 1.1.6 (9) je aktivno objavljen za domači (15)** ob 11:05. 59 ciljnih UI testov PASS, analiza brez napak/opozoril (37 obstoječih info), podpisani AAB in Firebase so preverjeni. [Izvedba in dokazila](docs/release/SPACE_PICKER_RELEASE.md). Uporabnikov S25 preizkus je nato razkril neporavnan zaprti izbor; [nadaljnji popravek z ikono vrste prostora](docs/UPGRADE_IMPLEMENTATION.md) je preverjen z 48 ciljnimi testi in **aktivno objavljen v Android 1.1.7 (10)** za isti interni seznam, 9. oktobra ob 12:21. Fizični preizkus novega popravka še sledi.

**Popravka po telefonskem preizkusu 9. oktobra:** [sistemski Nazaj in hitrejše odpiranje opravil](docs/NAVIGATION_AND_TASK_OPENING.md) sta izdelana in lokalno preverjena. Zgodovina omogoča vračanje med področji in podpogledi; na začetnem zaslonu Android telefona je za izhod potreben drugi pritisk v dveh sekundah. Že vidno opravilo v Vsi se odpre iz lokalne projekcije brez čakanja na sinhronizacijo računa. **715 Flutter PASS**, analiza brez napak/opozoril (37 obstoječih info), Android debug in web release gradnji. **Android 1.1.5 (8) je aktivno objavljen za domači (15)**, 9. oktobra ob 07:32. Podpis, 16 KiB knjižnice, Firebase in nova nastavitev Android Back so preverjeni; uporabnik je nato potrdil dobro delovanje na telefonu.

**Dopolnitev 9. oktobra:** [pogled Vsi in popravek centra obvestil](docs/ALL_SPACES_AND_INBOX.md) združita dovoljene osebne/skupne podatke ter uskladita vidne opomnike z oznako zvončka. Zapisi ohranijo izvor, finance ločene pravice in valute, izbira Vsi pa se shrani na napravi. Preverjeno s **677 Flutter PASS**, analizo brez napak/opozoril (37 obstoječih info) ter web release in Android debug gradnjo. **Android 1.1.4 (7) je aktivno objavljen za domači (15)**, 9. oktobra ob 06:21; nov fizični preizkus še sledi.

**Nova dopolnitev:** [oddaljeni razporejeni opomniki](docs/REMOTE_REMINDERS.md) omogočajo ustvarjanje, spremembo in preklic z jasnim stanjem strežniške potrditve. [Vrt](docs/GARDEN.md) ima trajne grede, letne sezone, več zasaditev, zgodovino in informativno primerjavo družin. Vrt ostaja lokalen. Preverjeno: **636 Flutter PASS**, 2 ločena dejanska HTTP testa in analiza brez napak/opozoril (37 obstoječih info). **Android 1.1.3 (6) je aktivno objavljen za domači (15)**; fizični preizkus novih tokov še sledi.

**Kompaktna telefonska glava:** izbira prostora je prestavljena ob ikono v zgornji vrstici, ime Jivie ostane v meniju. Spustni seznam vsebuje **+ Nov prostor**, ločena vrstica in tipka sta odstranjeni. Preverjeno s **565 Flutter PASS** in analizo brez napak/opozoril (37 obstoječih info); **Android 1.1.2 (5) je aktivno objavljen za domači (15).** [Dokazi in predogled](docs/UPGRADE_IMPLEMENTATION.md).

**Prejšnje dopolnitve po uporabniškem pregledu:** levi meni na telefonu, ocena trajanja faz iz razpoložljivosti, jasna začetna vidnost projekta, povezava financ z opravilom, ročni finančni računi/filtri in napravna odložitev opomnikov so izdelani. Skupno preverjanje: **544 Flutter PASS**, brez napak/opozoril pri analizi, 37 obstoječih info. **Android 1.1.1 (4) je aktivno objavljen za domači (15).** [Dokazi in omejitve](docs/UPGRADE_IMPLEMENTATION.md).

**Prva nadgradnja 8. oktobra:** popravki prikaza/prijave so poslani v Git, organizacije, osebe brez računa, faze/koledar/časovnik, povezani stroški in finančni načrt pa so izdelani ter preverjeni. Končni odjemalčev nabor ima **502 PASS**, strežniški **987 PASS** na treh bazah. [Izvedbeni dnevnik](docs/UPGRADE_IMPLEMENTATION.md) vodi commite ter ločena dokaza testne namestitve in nove Android objave. Testno gostovanje in Android interna izdaja 1.1.0 (3) sta potrjena.

**Nova interna izdaja:** Jivie uporablja `si.triparna.jivie`, ločeno od starega Kanban Connect, in trenutno različico **1.2.0+14**. Android je aktivno objavljen na internem kanalu. Prva iOS oddaja prejšnje 1.0.1+2 je bila po prenosu zavrnjena zaradi neuporabljenih medijskih API-jev knjižnice; popravek je lokalno preverjen, ponovni distribucijski izvoz pa čaka obnovljen dostop do obstoječe Xcode prijave. Po uporabnikovi odločitvi 8. oktobra je obstoječa skupina `domači` (zdaj 15 članov) vključena v Android interni preizkus; kanal je aktiven. iOS dostop ostaja ločen odprt korak. Ikona predstavlja preplet zemlje, vode in zraka. Aplikacija ostaja brezplačna; upravljano gostovanje je poznejša faza. [Aktualni potek](docs/release/NOTIFICATION_RELEASE_RUN.md), [dokazi](docs/release/TEST_RELEASE_STATUS.md) in [koraki lastnika](docs/release/OWNER_ACTIONS.md).

Prejšnji korak nove znamke je uspešno preveril 83 izbranih Flutter testov, Android debug, nepodpisani iOS release, iOS simulator z začetnim zagonom, macOS debug in spletni release. Takratna analiza ni imela napak/opozoril in je ohranila 35 informacijskih lintov stare kode. To so zgodovinski dokazi rebrandinga. Prva paketa 1.0.0+1 ostaneta ohranjena; aktualni izidi 1.0.1+2 so ločeni. Uporabnik je 8. oktobra potrdil Android namestitev/zagon, registracijo ter prejem kode in preverjanje e-pošte. Javna objava spletnih strani in preostali fizični preizkusi ostajajo ločeni koraki; uspešna gradnja ni potrdilo pripravljenosti za javno objavo.

**Spletna predstavitev:** [statična stran za jivie.app](website/README.md) je pripravljena v slovenščini in angleščini, s pomočjo, zasebnostjo in potjo do izbrisa na lastnem strežniku. Izdajatelj je TriparNA (triparna.si). ZIP je namenjen lastnikovemu prenosu v document root domene na cPanelu; javna objava v tej nalogi še ni potrjena. FamilyHub pripravljamo pod MIT za [ločen javni izvorni repozitorij](docs/PLUGIN_OPEN_SOURCE.md), brez objave zgodovine aplikacije ali zasebnih podatkov.

**Produkcijski strežnik, 9. oktober:** po uporabnikovi izbiri pripravljamo `jivie.triparna.si` s prazno bazo. Poddomena, HTTPS in zasebni namestitveni paket so pripravljeni; namestitev čaka lastnikov vnos novih skrbniškega in poštnega gesla. Produkcijski API in dostava obvestil še nista vključena. [Dejansko stanje in naslednji koraki](docs/server/PRODUCTION_SETUP.md); testni strežnik ostane ločen.

**Nadaljevanje istega dne:** izdelana sta [uporabniški izbris računa za samostojno gostovanje](docs/ACCOUNT_DELETION_CLIENT.md) in [kratek prvi vodič](docs/FIRST_TIME_GUIDE.md). FamilyHub **0.6.0 / schema 10** izbriše dejanski Kanboard račun po predogledu, ponovni overitvi in razrešitvi skupnih lastništev. Neznan izid ima trajno potrdilo in varen preklic; čiščenje datotek je ločeno od potrditve SQL izbrisa. Samostojno lokalno delo ostane, dostopne osebne podatke pa lahko uporabnik pred izbrisom izrecno izvozi za lokalno obnovo. [Strežniška pogodba](docs/server/account-deletion-contract.md) navaja tudi meje ohranjenih tujih zapisov in starega Kanboardovega spletnega vmesnika. Pravila bodočega upravljanega gostovanja niso del te izvedbe.

Ta korak je preverjen s **50 Flutter enotnimi/widget testi in 2 dejanskima HTTP testoma**, strežniškimi testi na SQLite/MySQL/MariaDB ter uspešnimi web, Android debug in iOS simulator gradnjami. Analiza nima napak/opozoril; ostane 35 podedovanih informacijskih lintov. Statični ZIP za jivie.app in ločeni MIT izvorni ZIP FamilyHub sta pripravljena za predajo. [Končni dokazi in preostali pogoji izdaje](docs/release/READINESS.md) ločijo te rezultate od fizičnih naprav, javne namestitve in oddaje v trgovini.

**Stanje:** izdelani so lokalni organizator, deljenje med uporabniki in družinska nadgradnja. Aplikacija se odpre v osebnem organizatorju brez računa in strežnika. Gradnjo nadaljujemo ob pregledu stare kode in dosedanjih sprememb. Uporabnik ne zahteva ohranitve starih lokalnih podatkov ali vedenja aplikacije; bistven je preverjen arhiv vseh obstoječih strežniških podatkov z lokalnim brskalnikom. Celotna kopija je že prenesena in lokalno obnovljena, vseh 48 tabel ter 8 priponk je preverjenih. Produkcija še ni upokojena. Izvedbo, preverjanja in nadaljnje etape vodi [načrt prenove](docs/RENOVATION_PLAN.md). Prejšnje delovno ime »Vsakdan« ostaja v zgodovinskih dokazih in združljivih podatkovnih/protokolnih identifikatorjih.

Navodila za delo na kodi so v [AGENTS.md](AGENTS.md). Spodnje ugotovitve o starem odjemalcu so izhodišče prenove; rezultate nove izvedbe sproti dodajamo ločeno od teh ugotovitev.

**Družinska nadgradnja:** dodelitve in skupni termini, trajen center obvestil, lokalni sistemski opomniki ter skupne finance z ločenimi pravicami. Aktualne dokaze in meje vodi [mejnik družinske nadgradnje](docs/FAMILY_UPGRADE.md). Pripravljena je izbirna FCM dostava za Firebase Spark; [njen mejnik](docs/FIREBASE_PREPARATION.md) loči implementacijo in preizkuse od dejanske Android dostave ter še manjkajočega APNs preizkusa. Na ločenem testnem `jivie-test.triparna.si` je FamilyHub 0.7.0/schema11 aktiven po preverjeni kopiji in obnovi, SMTP TLS/prijava sta preverjena, poštni predal in periodična opravila nastavljeni. Uporabnik je 8. oktobra na Androidu potrdil prejem potrditvene e-pošte in uporabo kode; jasno sporočilo o uspehu je zdaj dodano. FCM je 8. oktobra na testnem strežniku vključen; namenski ključ, OAuth in FCM validacija brez dostave so preverjeni. Uporabnik je potrdil testni opomnik na zaklenjenem Samsungu S25 in klik do pravega opravila. Minutni push cron je dodan; APNs ostaja odprt; [oddaljeni razporejeni opomniki v aplikaciji](docs/REMOTE_REMINDERS.md) so vključeni v aktivno interno izdajo 1.1.3 (6). Obnova gesla in običajna e-poštna obvestila s tem še niso potrjena. [Dejanski cPanel dokazi](docs/server/CPANEL_SETUP.md) in [predaja nadaljevanja](docs/release/NOTIFICATION_HANDOFF.md).

**Predhodna funkcionalna etapa:** preprostejši prvi vstop, izbirna zasebna sinhronizacija lastnih naprav ter šifrirane kopije in obnova. Ta etapa je uporabljala FamilyHub 0.5.0 in lokalno SQLite schema 4; prijava osebnih podatkov ne pošlje samodejno. Dokazi in preostale omejitve so v [mejniku osebne sinhronizacije in obnove](docs/PERSONAL_SYNC_AND_RECOVERY.md).

**Končni pregled obvestil:** 90 Flutter testov PASS, analiza brez novih ugotovitev, ter 531 strežniških kontrol za SMTP sočasnost, ponovitve, push in račune na SQLite/MySQL/MariaDB. Popravek ponovno preveri prejemnika in pravice pod zaklepi skozi pošiljanje; sporočila uporabljajo Jivie. Zunanja FCM/APNs dostava in fizični preizkusi ostajajo ločeni pogoji. [Tekoča naslednja izdaja](docs/release/NOTIFICATION_RELEASE_RUN.md) in [koraki lastnika](docs/release/OWNER_ACTIONS.md).

Podrobnejši [pregled kode in že narejenih sprememb](docs/CODEBASE_AUDIT.md) loči napake starega odjemalca, omejitve nove osnove in dele za ponovno uporabo. Cilj je nadaljnja gradnja z jasnejšim podatkovnim modelom; ohranitev starega vmesnika ni pogoj.

[Lokalni arhiv starega sistema](docs/LEGACY_ARCHIVE.md) opisuje izveden zajem, rezultate primerjave z bazo, samostojen pregledovalnik in meje popolnosti. Zasebni izvozi ostajajo zunaj repozitorija. Orodje za ponovitev postopka je v `tools/legacy_archive/`.

**Vrt:** interna izdaja vsebuje lokalne vrtove, grede, sezone in zasaditve. Nova nadgradnja v izvoru doda pripadnost gospodinjstvu in izbirno sinhronizacijo; stare vrtove uporabnik dodeli izrecno. Lokalna schema 8 ohrani stare zapise, prenosna kopija 4 pa bere tudi različice 1–3. [Dosedanja izvedba](docs/GARDEN.md), [nova integracija in meje](docs/SPACES_UPGRADE_IMPLEMENTATION.md).

**13. november — Vrt v enem prizoru, lokalna izvedba:** neposredno risanje gred, postavljanje rastlin in vrst, samodejni lokalni zapisi, razveljavitev ter vrtnarski dosežki. Podrobnosti ostanejo na istem zaslonu. Novi položaji uporabljajo vrtni dokument4; skupni vrt potrebuje posodobljene odjemalce. Izvedba in ciljni testi so opisani v [Vrtu](docs/GARDEN.md#vrt-kot-en-prizor--13-november-2026); nova native namestitev ali objava še ni izvedena.


**Projektno načrtovanje:** faze in mejniki, mesečni koledar intervalov opravil, ocene ur in razpoložljivost ter trajno merjenje časa Play/Pause. Strošek pri opravilu uporablja isti finančni vnos; načrtovani datum sledi roku, plačilo ostane ločeno. [Dokončanost in dokazi](docs/UPGRADE_IMPLEMENTATION.md).

**Finančni načrt:** čarovnik za plačo, kredit, kartico in druge mesečne prilive/stroške, finančni računi, napoved ter potrditev dejanskega zneska. Vikend plače ima vprašanji v petek in ponedeljek za isto obdobje; prazniki še niso obravnavani. [Dokončanost in dokazi](docs/UPGRADE_IMPLEMENTATION.md).

**Osebe in organizacije:** osebe brez računa, ločen izvajalec in osebe, na katere se opravilo nanaša, enotna izbira prostora in organizacije z več projekti. Članstva projektov in finančne pravice se določijo izrecno. Obnovljivo arhiviranje ohrani vsebino. [Dokončanost in dokazi](docs/UPGRADE_IMPLEMENTATION.md).

## Kaj nova osnova že vsebuje

- Dnevni pregled, prihajajoča opravila, koledar, osebne in domače projekte, nakupovalne sezname ter posamezne prihodke in odhodke. Vsi ti zapisi se ustvarjajo in urejajo lokalno.
- Levi zložljivi meni na telefonu pod 600 px, tablično navigacijo 600–899 px ter namizni stranski meni od 900 px. V novi izvorni nadgradnji meni sledi vrsti prostora, **Načrti** se imenujejo **Opravila**, podvojeni **Dom** pa je odstranjen. Nevtralna svetla in temna tema z modrim poudarkom; slovenska in angleška besedila.
- Trajno osebno shrambo SQLite/Drift, lokalne ID-je, transakcijske zapise in zavrnitev urejanja zastarele revizije. Prvotni Hive se ob selitvi ohrani. Denarni zneski so cela števila v centih; EUR, USD, GBP in CHF se obravnavajo ločeno.
- Šifrirane prenosne kopije z geslom, predogledom ter obnovo osebnih podatkov in obnovitvenim pregledom skupnega dela. Napredni osebni izvoz/uvoz JSON ostaja ločena nešifrirana možnost. Poškodovane ali novejše zbirke ne nadomesti s prazno.
- Enotni center obvestil z oznakama Zame/V skupnem prostoru, združenimi cilji in osebnim prebranim stanjem. Lokalni sistemski opomniki imajo razpored, uskladitev po spremembi termina in preklic; oddaljeni FCM je vključen na testnem strežniku; prikaz in klik do opravila sta potrjena na fizičnem Samsungu S25. Strežniška SMTP vrsta je preverjena z lokalnim sprejemnikom.
- Izrecno povezavo do obstoječega Kanboardovega odjemalca v nastavitvah. Stari strežniški projekti in finance ostanejo tam; samodejnega prenosa v lokalni organizator še ni.
- Izoliran Docker ter preverjen izvor vtičnika **FamilyHub 0.9.0 / schema 13**. Gostovana namestitev ostaja ločen dokaz. Nova osnova vsebuje prijavo in registracijo prek povabila v aplikaciji, napravne seje, ločene skupne prostore in sinhronizacijo zapisov, skupne finance, obvestila ter izbirni self-hosted izbris uporabniškega računa. Novi pogodbi urejata [prostore in vodstvene pravice](docs/server/spaces-api-contract.md) ter [osebna plačila in povračila](docs/server/linked-payments-api-contract.md). [Zagon, testi in paket](docs/server/README.md), [osnovna pogodba](docs/server/native-api-contract.md).

Prejšnja funkcionalna etapa je preverila **297 Flutter testov in tri dodatne dejanske HTTP teste**, FamilyHub 0.5.0 pa **436 strežniških preverjanj na vsaki** od SQLite, MySQL in MariaDB. Uspeli so spletna gradnja, Android debug APK, iOS simulator in macOS debug; podrobnosti so v [funkcionalnem mejniku](docs/PERSONAL_SYNC_AND_RECOVERY.md). Zgodovinske dokaze ohranjajo [prvo deljenje](docs/SHARING_MILESTONE.md), [družinska nadgradnja](docs/FAMILY_UPGRADE.md) in [priprava FCM](docs/FIREBASE_PREPARATION.md). Native API je v namestitvenem ZIP privzeto izključen in na produkcijo še ni nameščen. Novi podatki so v lastnih tabelah; povabila ne odprejo starih Kanboardovih projektov ali finančnih metapodatkov. Priponke še niso del nove sinhronizacije.

V že izdani različici 1.10.1 (31) aktivna SQLite baza, ohranjeni Hive ter napredni JSON izvozi nimajo dodatnega šifriranja. Nova izvorna native shramba jih vključuje v lokalni vault, vendar ta koda še ni izdana; spletni odjemalec nima iste native meje zaščite. Prenosni format `.vsakdan` uporablja overjeno šifriranje in geslo kopije. Osebna projekcija ostaja omejena na 10 MiB/50.000 zapisov; transakcije preverjajo revizijo in identiteto. Preizkusi dveh naprav ne pomenijo potrjene uskladitve prikaza v več sočasnih procesih iste namestitve.

## Prijava in lokalni podatki

Sodelovanje uporablja FamilyHub Native API, namenske seje naprav in varno shrambo.
Lokalna osebna uporaba ne potrebuje prijave. Ob nadgradnji se podatki ali ključi
nekdanjega odjemalca ne brišejo in ne prevzamejo kot nova seja. Format kopij,
SQLite/Hive identitete in namizne podatkovne poti ostajajo združljivi.
[Odstranitev starega vmesnika in dokazi](docs/release/LEGACY_INTERFACE_REMOVAL.md).

## Namen aplikacije

Uporabnik naj na enem mestu vidi, kaj ga čaka, kaj ureja skupaj z družino, kako napredujejo projekti in kako ti vplivajo na čas ter denar. Običajen vstop, prijava in deljenje naj potekajo v tej aplikaciji, brez predhodnega obiska Kanboardovega spletnega vmesnika.

Pri zasnovi ločujemo osebne podatke, skupne podatke gospodinjstva in organizacije ter projekte, deljene tudi z zunanjimi sodelavci. V novi organizacijski politiki član projekta vidi vse finance tega projekta, vodje pa vse projekte in njihove finance; članstvo v organizaciji brez teh vlog ne odpre vsega. To ne razkrije zasebnih računov plačnika ali finančnega pregleda njegovega gospodinjstva. Prehod obstoječe organizacije na širše branje potrebuje lastnikov predogled in potrditev.

Osnova uporabniške izkušnje je dnevni pregled z roki in hitrim dodajanjem. Lokalni koledar že prikazuje dogodke in roke opravil. Skupna opravila in dogodki imajo izvajalce ter termine; rutine in spremljanje prostega časa ostajajo nadaljnji obseg. Kanban tabla ostaja dostopna v obstoječem odjemalcu.

## Local-first in deljenje

Uporabo začnemo brez računa v prostoru Osebno; lokalno lahko ustvarimo tudi gospodinjstva in organizacije. UI bere trajne podatke SQLite, ločene od starega Kanboardovega predpomnilnika in drugih računov. Prijava jih ne objavi. Sinhronizacijo prostora vključimo izrecno po predogledu; zasebni prostor nima drugih članov. Nova objava lokalnega prostora ohrani ID-je in čakajoče delo. Ločen starejši tok kopiranja izbranega seznama ali projekta ustvari nove ID-je, ohrani osebni izvirnik in ne kopira financ.

| Način | Vedenje nove izvedbe |
| --- | --- |
| Osebno | Ustvarjanje, branje, urejanje ter osebni izvoz/uvoz brez računa in strežnika |
| Skupno, strežnik nedosegljiv | Branje prenesene vsebine in lokalno urejanje; sprememba in odhodna operacija se shranita skupaj v SQLite |
| Skupno, strežnik dosegljiv | Prenos posameznih zapisov z revizijami, ponovitve brez podvajanja ter preverjanje članstva |
| Spremenjene pravice ali isti zapis na dveh napravah | Vidno blokirano delo ali konflikt; lokalni osnutek ostane za izvoz oziroma izrecno razrešitev |

Skupna baza prek Drift hrani zapise, odhodne operacije, konflikte in kazalce v transakcijah. Katalog razlikuje Osebno, gospodinjstvo in organizacijo; organizacijski projekt je tudi meja članstva. Obstoječi samostojni deljeni projekti ostanejo dostopni. Vlogo vodje določi lastnik organizacije; daje izpeljano branje projektov, pravice pisanja pa ostanejo ločene. Nova vsebina se ureja v tej aplikaciji; Kanboardov spletni vmesnik ni drugi urejevalnik teh tabel.

Lokalni račun je ločen po naslovu strežnika in trajnih identifikatorjih strežnika ter računa. Odjava skrije skupno zbirko in ohrani neposlano delo za isti račun; drugi uporabnik ga ne sme prebrati ali poslati. Žeton naprave je v varni shrambi brez rezervne kopije v običajnih nastavitvah. Prenosni izvoz je šifriran. Izdana različica 31 še nima šifrirane aktivne baze; nova izvorna native shramba jo odpre prek lokalnega vaulta pred porabniki podatkov.

Sinhronizacija poteka ob urejanju, vrnitvi v aplikacijo in periodično, dokler aplikacija teče. To ni zagotovljena dostava v ozadju zaprte aplikacije. Ob konfliktu uporabnik izbere strežniško različico ali ponovno odda lokalno spremembo na podlagi nove revizije. Preklic dostopa ustavi nove strežniške operacije, ne more pa takoj izbrisati kopije na nepovezani napravi. Ponovno članstvo ne pošlje prej blokiranih sprememb brez izrecnega nadaljevanja.

Za spletno deljenje sta vključena pripeta SQLite WASM in Drift worker. Nepodprta trajna hramba se pokaže kot napaka; aplikacija ne preide tiho na pomnilnik ali nekoordiniran IndexedDB. [Različice in zahteve gostovanja](docs/dependencies/README.md). Delo brez povezave velja za že naloženo aplikacijo; prvi spletni zagon brez prenosa datotek ni potrjen. Nativni paket aplikacijske datoteke vsebuje lokalno.

Šifrirana kopija vsebuje osebne podatke in dostopno preneseno vsebino trenutnega računa, čakajoče operacije ter konflikte. Obnovljeno skupno delo ostane ločeno, dokler isti račun ne preveri pravic in izrecno nadaljuje. Nova možnost omogoča tudi samostojno obnovo brez starega strežnika: po predogledu nastanejo novi lokalni prostori, izvirni arhiv in strežniške operacije pa ostanejo ohranjeni. Finančni prenosi in povezave plačil se pri tej pretvorbi še ne aktivirajo; nepopoln finančni pregled je označen, izvirniki ostanejo v šifriranem arhivu. Kopija ne vsebuje sej in ni celotna kopija strežnika ali neprenesenih priponk. Podatki in dnevnik obnove nastavitev se zapišejo v eno SQL transakcijo; nastavitve v SharedPreferences se nato uveljavijo ponovljivo. [Aktualna izvedba in meje](docs/SPACES_UPGRADE_IMPLEMENTATION.md), [prvotna pogodba obnove](docs/PERSONAL_SYNC_AND_RECOVERY.md).

Konceptualno izhodišče: [Local-first software, Ink & Switch](https://www.inkandswitch.com/essay/local-first/) in [Flutter offline-first](https://docs.flutter.dev/app-architecture/design-patterns/offline-first). Rezultati dejanskih testov so v [mejniku](docs/SHARING_MILESTONE.md).

## Izhodišče prenove

Stari Kanban Connect je služil kot razvojno izhodišče. Njegov uporabniški vmesnik,
JSON-RPC odjemalec, modeli in predpomnilnik so odstranjeni. Jivie uporablja lastni
lokalni organizer in izbirno sodelovanje prek FamilyHub. Zgodovinske odločitve in
preverjanja ostajajo v [načrtu prenove](docs/RENOVATION_PLAN.md).

## Tehnična osnova

Flutter/Dart, `flutter_riverpod`, `go_router` in FamilyHub Native API. Osebni in skupni
podatki uporabljajo SQLite prek Drift 2.35.1; Hive ostaja potreben za branje in selitev
obstoječih lokalnih podatkov organizerja. Dart `^3.12.0`, Flutter `>=3.44.0`,
aplikacijska različica `1.6.1+24`. Interno Dart ime paketa `kanban` ohrani obstoječe
importe in ne določa javnega imena aplikacije. Namizne identitete so vezane na
obstoječe baze in ključe, zato jih preimenovanje vmesnika ne spreminja.

```text
lib/
  main.dart, app.dart, app_router.dart   Zagon, tema in navigacija
  organizer/domain/                    Lokalni zapisi, revizije in preverjanje
  organizer/data/, organizer/state/     Osebni/skupni SQLite, seje, sinhronizacija, kopije
  organizer/presentation/               Novi mobilni in namizni organizator
  organizer/platform/                  Obvestila, povezave, datoteke in prilagoditve naprav
  storage/                             Nastavitve jezika in teme
  l10n/                                ARB in generirani prevodi
  widgets/                             Skupne komponente
test/
  widget_test.dart                     Preizkus začetnega zaslona
  organizer/                           Lokalna shramba in prilagodljivi zasloni
server/                                Lokalni Docker, FamilyHub, PHP testi
docs/RENOVATION_PLAN.md                 Etape, omejitve in rezultati
docs/SHARING_MILESTONE.md               Tokovi deljenja in dokazi preverjanja
docs/server/                           Strežniško okolje in pogodba API
```

Repozitorij vsebuje platformne mape za Android, iOS, macOS, Windows, Linux in web. Zagon zdaj zaščiti namizne klice z `kIsWeb` in `defaultTargetPlatform`. Preverjene so gradnje za splet, macOS, iOS simulator in Android debug APK; to še ne potrjuje vseh platformnih vtičnikov in podpisanih izdaj. Flutter 3.47.2 je pri gradnji preselil Apple projekta na Swift Package Manager ob sočasni uporabi CocoaPods za preostale vtičnike, iOS na UIScene ter najmanjši različici na **iOS 15 / macOS 12**. Windows in Linux še nista preverjena.

Android uporablja Gradle 8.14 s pripetim SHA256, Android Gradle Plugin 8.11.1 in Kotlin 2.2.20; to so minimalne različice, ki jih je zahtevala diagnostika tega Flutter SDK. Razvojna konfiguracija deluje brez zasebne datoteke `android/jivie-key.properties`; izdaja zahteva vse podpisne nastavitve in veljaven keystore ter nikoli tiho ne uporabi razvojnega podpisa.

## Lokalni razvoj

Potrebni so Flutter SDK in razvojna orodja za izbrano platformo. Za osebni organizator Kanboard ni potreben. Za testiranje FamilyHub uporabi izolirano lokalno okolje in sintetične račune. Običajni Dart testi ne potrebujejo živega strežnika. Posebni opt-in HTTP preizkus zahteva sintetično lokalno testno okolje; navodila so v dokumentu mejnika.

```sh
flutter --version
flutter doctor
flutter pub get
flutter gen-l10n
flutter devices
flutter run -d macos
```

Zadnji ukaz je primer za macOS; na drugi platformi izberi napravo iz `flutter devices`. Po `flutter pub get` preglej spremembe zaklenjenih odvisnosti. Produkcijskih poverilnic ne dodajaj v repozitorij ali primere.

Na pregledanem računalniku je za neposredni Gradle/Android ukaz potreben popravek poti Java samo v okolju ukaza:

```sh
JAVA_HOME='/Applications/Android Studio.app/Contents/jbr/Contents/Home' flutter build apk --debug
```

```sh
flutter analyze
flutter test
git diff --check
```

Razvoj poteka s Flutter 3.47.2 in Dart 3.13.2. `flutter pub get` je v delovni veji uskladil sedem zaklenjenih odvisnosti s tem SDK; uporabnikova različica aplikacije `1.0.12+12` ostaja ohranjena. Začetna analiza stare kode je imela 2 opozorili in 35 informacijskih priporočil. Aktualne rezultate novih testov, analize in gradenj vodi [dnevnik izvedbe](docs/RENOVATION_PLAN.md#dnevnik-izvedbe).

Aktualni končni rezultati (**297 Flutter PASS in trije dodatni HTTP PASS**) so v [mejniku osebne sinhronizacije in obnove](docs/PERSONAL_SYNC_AND_RECOVERY.md). `flutter analyze` ima **35 podedovanih informacijskih ugotovitev**, brez napak in opozoril; zaradi teh priporočil njegov običajni ukaz še vrne neuspešno izhodno kodo. Redna JavaScript spletna gradnja uspe; WebAssembly preverjanje opozarja na nezdružljivost obstoječega `flutter_secure_storage_web`. Wasm ni potrjena ciljna platforma.

CI workflowov v repozitoriju trenutno ni.

## Izhodiščne ugotovitve pregleda

| Področje | Ugotovitev pred prenovo | Izhodišče za spremembo |
| --- | --- | --- |
| Finance | Celotna tabela je JSON v projektnih metapodatkih; večji zapisi se razdelijo na dele po 220 bajtov. Ni preverjanja revizije skupnega zapisa. | Posamezni strežniški zapisi, transakcije, preverjanje revizij in obravnava konfliktov |
| Poverilnice | `CredentialsStore` ob napaki varne hrambe preide na SharedPreferences. `AiSettingsStore` tja shrani kopijo ključa tudi ob uspešni varni hrambi. | Odpraviti nezavarovane kopije in urediti migracijo ter platformno konfiguracijo varne hrambe |
| Prenos prijave | QR/koda vsebuje geslo ali žeton, kodiran z Base64, brez dejanske omejitve veljavnosti. | Namensko povabilo ali kratkotrajna enkratna povezava za novo napravo |
| Omrežje | JSON-RPC ob preusmeritvi ponovno pošlje Authorization; privzeto beleži predoglede parametrov in odgovorov. | HTTPS, preverjanje izvora preusmeritve, dnevniki brez zasebne vsebine |
| Predpomnilnik | Ključa `projects` in `board_ID` nista ločena po strežniku in uporabniku. | Ločitev po identiteti in določeno čiščenje ob odjavi oziroma menjavi računa |
| Deljenje | Iskanje uporabnikov vključuje rezervno spletno prijavo, branje CSRF iz HTML in spletni autocomplete. | Podprt strežniški postopek za povabilo ali omejeno iskanje uporabnika |
| Obvestila | Ni vključene celotne poti za mobilna potisna obvestila. | Trajen seznam obvestil, razporejanje, dostava na naprave in odpiranje prave vsebine |
| Organizacija kode | Več zaslonov združuje UI, omrežne operacije in poslovna pravila v približno 1.800–2.600 vrsticah. | Postopna ločitev prikaza, stanja, podatkovnih operacij in domenske logike |
| Preverjanje | Testi pokrivajo projekcijo in začetni zaslon; ne pokrivajo deljenja, pravic ali sočasnega urejanja. | Preizkusi ključnih uporabniških poti in strežniških meja dostopa |

Možnost izgubljene spremembe pri sočasnem urejanju financ je sklep iz poti zapisovanja; na produkciji ni bila reproducirana. Obstoječi predpomnilnik tudi ne pomeni podpore za varno urejanje brez povezave.

## Strežniška izvedba: Kanboard in FamilyHub

Novi strežniški del je vtičnik FamilyHub brez sprememb Kanboardovega jedra. Uporablja njegove lokalne uporabniške račune, za skupne prostore, članstva, povabila, naprave in podatke pa lastne tabele. Stari projekti ostanejo v ločenem arhivu; njihovo nadaljevanje v novi domeni je izbirni postopek.

| Del sistema | Odgovornost |
| --- | --- |
| Flutter aplikacija | Lokalno urejanje, odhodna vrsta, prikaz konfliktov, račun in sodelovanje |
| Kanboard | Gostitelj vtičnika in obstoječa lokalna identiteta; stari projekti ostanejo ločeni |
| FamilyHub Native API v1 | Napravna avtentikacija, povabila in registracija, obsegi in vloge, revizije, izbrisi in ponovljive zahteve |

Prvi dokaz JSON-RPC s povabili v stare projekte ostane ločen in privzeto izključen. Novi uporabniški tok uporablja različeni Native API z Bearer žetonom naprave. Ta žeton ni globalni ključ in se ne pošilja na običajni `jsonrpc.php`. [Pogodba in meje](docs/server/native-api-contract.md).

### Prijava, povabila in dostop

Obstoječi lokalni uporabnik se prijavi v aplikaciji z geslom in, če je vključena, kodo TOTP. Strežnik omejuje poskuse, preprečuje ponovno uporabo iste TOTP kode in izda preklicljivo sejo za napravo z omejeno veljavnostjo. Geslo, stanje drugega faktorja, deaktivacija uporabnika in preklic naprave vplivajo na veljavnost seje. Zunanji prijavni ponudniki še niso podprti.

Lastnik ustvari gospodinjstvo ali projektni prostor ter povabilo za določeno uporabniško ime. Povabljenec se prijavi in sprejme povabilo ali z njim ustvari nov običajen uporabniški račun neposredno v aplikaciji. Povabilo ima rok veljavnosti in preklic; strežnik hrani zgoščeno skrivnost, predogled je ne porabi. Registracija, članstvo in poraba povabila so ena transakcija. Kodo ali povezavo `jivie://invite` delimo ročno; aplikacija sprejme tudi prejšnjo shemo `vsakdan://invite`. Povezava odpre pregled v aplikaciji in ne sprejme povabila samodejno. E-poštna dostava povabil ter produkcijske Universal Links/App Links še niso nastavljene.

Prvi novi račun ustvarimo v aplikaciji z enkratno kodo, ki jo upravitelj izda v zaščitenem Kanboardovem obrazcu; SSH ni potreben. Obstoječi lokalni Kanboardov račun se še vedno lahko prijavi neposredno. Potrditev e-pošte in obnova gesla imata ločene enkratne kode, omejevanje poskusov in SMTP vrsto; produkcijski SMTP še ni nastavljen. Ponastavitev prekliče napravne seje in ne obide TOTP. Aplikacija ne potrebuje skrbniškega gesla ali globalnega `jsonrpc` ključa.

Lastnik upravlja člane in povabila, član ureja vsebino, gledalec jo bere. Dovoljenja strežnik preverja za vsak obseg in zahtevo, tudi pri ponovitvah. Vloge ne odprejo drugih prostorov. Finance doma ali projekta imajo ločene pravice none/read/write. Nakupi ne ustvarjajo dogodkov starega Kanboarda; nakupovalna e-pošta je privzeto izključena.

Finančne pravice se preverjajo tudi pri izvozu, obvestilih, konfliktih in revizijski sledi. Pri poznejši uvedbi priponk ter AI konteksta veljajo enake meje. Stari finančni metapodatki so razlog, da stare poti deljenja ne vključujemo na produkciji. [Kanboardov dostop do metapodatkov](https://github.com/kanboard/kanboard/blob/v1.2.54/app/Api/Procedure/ProjectMetaDataProcedure.php).

### Finance in skupno urejanje

Obstoječa finančna vsebina ostane v arhivu v izvirnem formatu. Čisti izračuni in testi so referenca za razlago stare projekcije, ne obvezna zasnova novega modula. Za nove podatke ločimo dejanske knjižbe in stanja od prihodnjih načrtov ter pravil ponavljanja, povezane z ustreznim zasebnim ali skupnim prostorom. Finance so lahko osebne, skupne za isti dom ali skupne znotraj izrecno tako zasnovanega projekta. Strošek projekta in celoten gospodinjski proračun nista nujno isti obseg dostopa; pravice do pregleda in urejanja določimo posebej.

Skupna tabela loči plačnika/prejemnika, finančni račun in avtorja vnosa. Vključuje filtre po članu, računu, avtorju in stanju ter spletno sled sprememb. Knjiženi in načrtovani vnosi so ločeni. Prenos poveže računa iste valute v istem skupnem prostoru in se ne šteje kot prihodek ali strošek. Račun člana v tem prostoru je deljen račun; zasebni osebni zapisi se vanj ne vključijo samodejno. Prenosi med zasebnim in skupnim prostorom še niso podprti.

Deljeni finančni zapisi uporabljajo revizijo: strežnik spremembo sprejme samo, če se prej prebrana revizija še ujema. Aplikacija spremembo najprej trajno shrani lokalno; konflikt pri uskladitvi mora pokazati in omogočiti razrešitev, ne izgubiti lokalnega dela. Ponovljena zahteva ne sme podvojiti zapisa. Pri prenosu starega JSON potrebujemo preverjanje zneskov in valut, ponovljiv uvoz brez dvojnikov ter dogovor, kdaj stari odjemalci prenehajo zapisovati star format. Varnostno kopijo in postopek povrnitve določimo pred migracijo.

### Opomniki in obvestila

**14. oktober — nova lokalna izvedba:** **Več → Nastavitve opomnikov** združi skupne preklope centra, zvoka, push in e-pošte ter nastavitve posameznih prostorov/projektov in vrst obvestil. Obstoječi izklopi ostanejo; projektni izklopi dejansko uskladijo lokalni razpored in center. **104 ciljnih testov in Android debug PASS**, brez novih ugotovitev analize. [Izvedba in meje](docs/REMINDER_SETTINGS.md). Nova podpisana **Android1.8.0(27) je oddana za javno posodobitev**; Console kaže Spremembe v pregledu, hitra preverjanja še tečejo. Po odobritvi samodejna objava; javna26 do takrat ostane. Interni kanal je Neaktivno. [Izdajni dokazi](docs/release/REMINDER_SETTINGS_RELEASE.md).

Center obvestil loči **Zame** od **V skupnem prostoru**. Tudi nedodeljeni člani dobijo skupno dogajanje, skladno s pravicami in nastavitvami. Lastno dejanje ne opozarja avtorja. Povezani dogodki se združijo v petminutnem oknu; odpiranje ohrani točen nabor novih dodelitev oziroma nakupovalnih dodatkov. Prebrano obvestilo ne zaključi opravila ali označi računa kot plačanega.

Gospodinjstvo ima skupni dnevni pregled, projekt pa časovnico z izvajalci, začetkom, koncem in rokom. Nastavitve po prostoru in kategoriji ločijo prikaz v aplikaciji, zvok, e-pošto ter izbirni push kanal. Nakupovalna e-pošta je privzeto izključena.

Lokalni sistemski opomniki delujejo brez Firebase in strežnika za podatke, ki so že na napravi. Sprememba ali zaključitev izvora uskladi razpored; iOS hrani najbližjih 60, Android uporablja nenatančne alarme. Na spletu ni razporejanja za zaprt brskalnik. Dostava in odpiranje sta preverjena na iOS simulatorju; fizične naprave zahtevajo ločen preizkus.

FamilyHub ustvari trajno obvestilo in SMTP opravilo v transakciji s spremembo. Cron preveri trenutne pravice/nastavitve in dostavlja z omejenimi ponovitvami ter preverjenim TLS. Produkcijski SMTP na `jivie.triparna.si` je od14.oktobra nastavljen; lastnik potrdi testno pošto v mapi Prejeto. Povabila, potrditev naslova in obnova gesla so omogočeni; [dokazi in meje](docs/server/PRODUCTION_MAIL.md). Uporabnik je izbral Firebase Cloud Messaging na paketu Spark. Pripravo Android/iOS adapterja, varne registracije naprav in neposrednega strežniškega HTTP v1 pošiljanja vodi [FCM mejnik](docs/FIREBASE_PREPARATION.md). Projekt `jivie-e928a`, zasebna konfiguracija testnega strežnika in fizični Android preizkus so preverjeni. Produkcijski FCM je od14.oktobra vključen z ločenim pošiljateljem; Google OAuth/validate_only HTTP200, javni API in dejanski minutni cron so preverjeni. [Dokazi in fizični naslednji korak](docs/server/PRODUCTION_PUSH.md). Prava produkcijska UI dostava (en opomnik/sent/attempts1) in fizični prikaz/odpiranje sta potrjena. Zvok zahteva ločeno Dom/Opomniki nastavitev, njegov preizkus še sledi. APNs, konfiguracija drugih gostovanj in preostali večnapravni tokovi še niso potrjeni. Firebase ni pogoj za podatke, prijavo ali lokalne opomnike. [Nastavitve in meje dostave](docs/NOTIFICATION_SETUP.md).

Kanboardovi vtičniki lahko dodajo vrste obvestil. Kanboardov cron pokriva tudi zapadle naloge, vendar to samo po sebi ne zagotovi mobilne dostave. Na omejenem gostovanju je kandidat kratko paketno opravilo z zaklepanjem, ponovnimi poskusi in preprečevanjem podvajanja, če gostovanje omogoča primeren cron. [Vtičniki za obvestila](https://docs.kanboard.org/v1/plugins/notifications/), [cron](https://docs.kanboard.org/v1/admin/cronjob/).

## Gostovanje in razvoj strežniškega dela

Aktualna produkcija ima FamilyHub0.13/schema17 in od14.oktobra vključeno
pošto z namenskim predalom ter preverjeno dostavo lastniku. [Namestitev](docs/server/PRODUCTION_SETUP.md)
ter [pošta](docs/server/PRODUCTION_MAIL.md) in [push](docs/server/PRODUCTION_PUSH.md)
imajo prednost pred spodnjim zgodovinskim pregledom gostovanja s4.oktobra.
FCM je vključen, fizični prikaz/odpiranje sta potrjena; ločeni zvočni preizkus
in redne kopije še sledijo.

Kanboard je na cPanel gostovanju. Po uporabnikovi prijavi smo 4. oktobra 2026 opravili pregled brez spreminjanja nastavitev, nalaganja datotek ali izvajanja strežniških ukazov.

| Preverjeno v portalu | Ugotovitev in njen pomen |
| --- | --- |
| Evidenca Softaculous | Namestitev Kanboarda je vodena kot **1.2.54**. Staro opozorilo odjemalca ob vsaki različici razen **1.2.50** je zdaj odstranjeno. Vtičnik ima pogodbo z dejanskimi zmožnostmi; novi tok povezovanja jo že prebere in preveri. |
| File Manager | Imenik namestitve je dostopen; mapa `plugins` je prisotna in prazna. Vmesnik ponuja nalaganje in razširjanje arhivov; namestitve vtičnika nismo izvedli. |
| PHP Selector | Nastavitve računa kažejo **PHP 8.4**, vključene cURL, OpenSSL, mbstring, PDO, gonilnike MySQL/SQLite in ZIP. Morebitne posebnosti PHP za posamezno domeno še niso preverjene. |
| Omejitve PHP | Prikazane vrednosti: 30 s izvajanja, 768 MB pomnilnika, 20 MB za posamezen naložen dokument in 50 MB za zahtevo POST. `allow_url_fopen` je izključen. |
| Onemogočene funkcije | Med njimi so `mail`, `sendmail`, `exec`, `shell_exec`, `proc_open` in sorodne funkcije. Za e-pošto načrtujemo SMTP, paketov in procesov pa ne zaganjamo iz spletnega PHP. |
| Cron Jobs | Obrazec omogoča minutni interval in prikazuje primer klica PHP CLI. Opravila nismo dodali; dejansko izvajanje, izbrano različico CLI in ponudnikove omejitve je treba še preizkusiti. |
| Terminal in SSH | Spletni Terminal se odpre do poziva lupine. Povezava SSH Access je prisotna; oddaljene povezave SSH nismo preverjali. |
| Dodatne možnosti | Vidni so Git Version Control, phpMyAdmin in R1Soft Restore Backups. Delovanja Git objave ali obnove varnostne kopije nismo preizkusili. |

To podpira izvedljivost pristopa z lastnim PHP vtičnikom; ne potrjuje še vseh zahtev ali dejanske konfiguracije Kanboarda. Lokalno Docker okolje je sprejemljiva možnost za testiranje.

Poznejši arhivski zajem istega dne je potrdil gonilnik MySQL in lokalno shrambo priponk `data/files`. Glava izvoza navaja podatkovni strežnik **10.11.19** in PHP **8.4.25**. Celoten SQL je uspešno obnovljen v izoliranem lokalnem MySQL **8.4.11**; to ni dokaz enakega pogona kot na gostovanju. Podrobnosti so v dokumentaciji arhiva.

Predlog poteka dela je lokalni razvoj vtičnika in testiranje v Dockerju z enako različico Kanboarda, PHP in vrsto baze kot na gostovanju. Namestitveni ZIP z vsemi potrebnimi odvisnostmi pripravimo lokalno in ga preizkusimo na testni namestitvi, nato ga lahko prenesemo prek cPanelovega upravljalnika datotek. To ni navodilo za namestitev v produkcijo v tej fazi.

Pred produkcijsko namestitvijo in povezovanjem resničnih podatkov še preverimo:

- različico neposredno iz izvajajočega se Kanboarda in ujemanje z evidenco Softaculous;
- učinkovito PHP konfiguracijo domene ter namestitev vtičnika na testni kopiji;
- natančen pogon baze poleg že potrjenega gonilnika/izvozne različice ter migracije na ujemajočem se testnem okolju; zajem in lokalna obnova SQL sta že preverjena;
- razpoložljivost in najmanjši interval cron opravil ter dostop do PHP CLI prek crona;
- SMTP in odhodne HTTPS povezave za povabila ter mobilna obvestila;
- HTTPS, posredovanje glave Authorization in možnost ločene testne poddomene.

V prvo arhitekturo ne vključujemo obveznega stalnega workerja, WebSocket strežnika ali Dockerja na produkcijskem gostovanju. Če potrjene omejitve preprečijo pomembno funkcijo, primerjamo namensko zunanjo storitev in spremembo gostovanja. Podatki za prijavo, sejne povezave cPanela in produkcijski izvozi ne sodijo v repozitorij.

## Odprte odločitve v izvedbenem planu

Izhodišče so uporabnikova analiza in zgoraj preverjene ugotovitve. Gradnjo vodi [načrt prenove](docs/RENOVATION_PLAN.md), med razvojem pa skupaj natančneje določimo:

- prve ključne uporabniške tokove in prednostne platforme;
- razmerje med osebnim prostorom, gospodinjstvom in zunanjimi sodelavci;
- dejanski uporabniški tok povabila, potrditve naslova in obnove gesla po [vključitvi produkcijskega SMTP](docs/server/PRODUCTION_MAIL.md);
- pravila vidnosti projektnih stroškov in zasebnih financ;
- ponavljanje in finančne projekcije, lokalne priponke, dodatno zaščito aktivne baze ter celotne strežniške varnostne kopije;
- hitrost osveževanja med napravami, kanale in pričakovano pravočasnost obvestil;
- preizkus paketa na testni poddomeni dejanskega gostovanja pred produkcijo;
- izbirno nadaljevanje izbranih arhiviranih projektov v novem modelu; obvezna je ohranitev arhiva, ne migracija vsega.

Zaporedje etap in preverljiva merila so v načrtu. Podrobnosti sodelovanja, registracije, migracije in izdaje niso avtomatično potrjene samo zato, ker je lokalna osnova implementirana.
