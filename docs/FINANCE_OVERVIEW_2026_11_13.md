# Finančni pregled po mesecih in letih — lokalna prenova

Uporabnik je 13. novembra naročil različne finančne poglede, zložljive mesece
in leta, prihodke/odhodke/končno stanje v povzetkih ter razlage za vprašajčkom.
Delo je omejeno na lokalni izvor in preverjanje. Preizkus na Macu in fizičnem
iPhonu sledi ob uporabnikovi vrnitvi, pred morebitno objavo.

## Vedenje

- Privzeti **Pregled** zajema šest preteklih mesecev, izbrani mesec in šest
  prihodnjih mesecev (13 skupaj). Meseci so začetno strnjeni, leta razprta.
  Strnitev leta ohrani njegove povzetke. Prazni meseci ostanejo vidni.
- **Celo leto** pokaže vseh dvanajst mesecev izbranega koledarskega leta.
  Letni povzetek v drsečem razponu izrecno pove, kateri meseci so zajeti;
  ne predstavlja delnega leta kot celotnega.
- **Vsi zapisi** ohrani dostop do celotne evidence, tudi izven prikazanega
  razpona. Vnosi brez datuma so posebej dostopni tudi v osnovnem pregledu.
- Osebni/lokalni, skupni/projektni in zbirni pogled **Vsi** uporabljajo isto
  komponento obdobij. Mesečne podrobnosti ohranijo obstoječe urejevalnike,
  potrditev dejanskega zneska, izvor opravila in zgodovino sprememb.
- Filtri, računi, načrt in povezana plačila so v razširljivih razdelkih.
  Splošne razlage odpre vprašajček z namigom in pogovornim oknom; opozorila
  o nepopolnih podatkih in nedostopnosti ostanejo vidna.

## Pomen zneskov

Prihodki/odhodki obdobja vključujejo knjižene in datirane načrtovane vnose;
načrtovani del je izpisan posebej. Valute se ne seštevajo. Končno stanje računa
se izračuna iz njegovih začetnih stanj in vse razpoložljive zgodovine do konca
obdobja, ne s seštevanjem mesečnih stanj. Upoštevani so datumi začetnih stanj,
dejanskega plačila, prenosi in povezani denarni premiki brez dvojnega štetja
osebno plačanega stroška.

Za odprto/prihodnje obdobje ali ob vključenih načrtovanih premikih je stanje
označeno kot **pričakovano**. Kadar začetno stanje ni znano, je pregled
nepopoln, vnos nima ustreznega računa ali filter predstavlja samo del prometa,
pregled ne izmisli stanja: pokaže neto spremembo obdobja. Projektni pregled in
**Vsi** ostaneta pregled prometa, ne dovoljenje za vpogled v stanje drugih
računov. Ob izgubi popolnosti se že prikazano stanje umakne.

Mesečna pravila lahko dopolnijo prihodnje mesece z jasno označenimi ocenami.
Te ocene so samo projekcija v pomnilniku; niso shranjeni vnosi in nimajo
urejevalnika knjižbe. Obstoječa pojavitev istega pravila/meseca prepreči dvojno
oceno, knjižena pojavitev pa izrine zastarelo načrtovano dvojnico. Preteklih
manjkajočih pojavitev prikaz ne izmišlja. Obstoječi postopek materializacije
načrta in opomnikov ni razširjen na nov šestmesečni razpon.

Izračuni uporabljajo celoštevilske najmanjše denarne enote in `BigInt` seštevke.
Denarni premiki se pri izračunu stanj obdelajo z indeksom računov, brez
ponavljanja vseh zapisov za vsak račun. Identitete različnih prostorov in
zbirk (vnos/prenos) ostanejo ločene tudi, če imajo enak ID.

## Preverjanje in meje

**97 različnih ciljnih kontrol PASS** (40 novih, 57 obstoječih/prilagojenih).
Končna ciljna analiza: **No issues found**; format in preverjanje razlik čista.

Dokazi in celotna zgodovina poskusov so v
`build/qa/finance-overview-20261113/`. `outcome.json` vodi končni obseg, rezultate
in razloge za ponovitve. Uspešne kontrole se niso ponavljale brez spremembe
prizadete kode. Zastarele UI kontrole so bile prilagojene novi izbiri pogleda
ter že prej veljavnim potem dodajanja, izbire računa in urejanja opravila.

Vizualni dokazi so izrisi dejanskih Flutter komponent s sintetičnimi podatki
in naloženimi pisavami. Pokrivajo ozek telefon, povečano besedilo in namizno
širino. Niso zajemi trenutne nameščene aplikacije ali fizični iOS/macOS test.

Ni sprememb strežniških pogodb, shem ali shranjenih podatkov. Ni zagona
uporabnikove aplikacije, namestitve na napravo, produkcijskega posega, objave,
commita ali pusha. Sočasno delo na opomnikih/pushu je ohranjeno; skupne
lokalizacijske datoteke so dopolnjene in ponovno generirane iz trenutnih ARB.

Naslednji korak ob uporabnikovi vrnitvi: pregled novih pogledov na Macu,
nato dogovorjena ohranitvena gradnja/namestitev in fizični preizkus na iPhonu.
