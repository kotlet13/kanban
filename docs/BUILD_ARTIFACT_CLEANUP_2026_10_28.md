# Čiščenje preteklih gradenj — 28. oktober 2026

Uporabnik je najprej naročil odstranitev pregledanih predpomnilnikov, nato
pojasnil, da so pretekli preizkusi uspešni in starih stvari pred končnim
testiranjem ne potrebujemo več. Na tej podlagi so odstranjeni tudi pretekli
binarni izdelki gradenj. To nadomesti prejšnja navodila o hrambi teh starih
paketov; zgodovinski zapisi testnih rezultatov ostanejo veljavni.

## Izvedeno

- Predpomnilniki: 63 map, 6,070 GiB.
- Stare gradnje: 263 izbranih datotek/map, 33,840 GiB. Sem sodijo stari
  `.app`, `.xcarchive`, `.dSYM`, APK/AAB/IPA in izhodne mape
  `Products`/`SignedProducts`, vključno s prej ugotovljenimi dvojniki.
- Projekt po čiščenju: približno 3,33 GiB; prej približno 43 GiB.
- Disk po čiščenju: približno 56 GiB prostega prostora.

Velikosti odstranjenih artefaktov so vsota zasedenih blokov datotek.
Dejansko povečanje prostega prostora se zaradi deljenih blokov APFS razlikuje;
pri odstranitvi starih gradenj se je razpoložljivi prostor povečal z
29.125.718.016 na 59.755.417.600 bajtov.

## Ohranjeno

- Trenutna mobilna QA različica `42e79db`, vključno z arhivom/simboli,
  namestitvenim APK, diagnostiko in izvornimi metapodatki:
  `build/qa/mobile-invitation-decline-20261027/`.
- Zadnja javna iOS izdaja in njeni simboli/izvorni dokazi:
  `build/qa/ios-testflight-1.10.1-20261016/`.
- Javna izdaja `1.10.1+31` v `build/releases/` (Android AAB in iOS IPA),
  potrebna tudi kot izhodišče preizkusa nadgradnje.
- Izvorni posnetki, dnevniki, manifesti, kontrolne vsote, zaslonske slike in
  dokumentirani zgodovinski rezultati. Reference na odstranjene stare binarne
  pakete v teh zgodovinskih zapisih ne pomenijo, da paketi še obstajajo.
- Podatki, ključi in varnostne kopije. Zunanje mape JivieLocalTest in druge
  lokacije zunaj projekta niso bile predmet čiščenja; tam so tudi aktualne
  Mac testne gradnje.

## Preverjanje

V obeh korakih ni bilo napak brisanja. Vse načrtovane poti so odstranjene.
Primerjava inventarja pred/po ni pokazala nobenega odstranjevanja ali
spremembe zunaj izbranih poti. Obstoječi Git diff je bil do dokumentiranja
rezultata nespremenjen. Vsi štirje ohranjeni sklopi zgoraj so dodatno potrjeni
s primerjavo hashov celotne vsebine pred/po.

Ni bilo novih aplikacijskih testov, gradenj, namestitev, zagonov aplikacij,
posegov v telefone, strežnike ali produkcijo. Čiščenje ni nov funkcionalni PASS.

Podrobne evidence so v `build/qa/cache-cleanup-20261028/`:
`cache-plan.json`, `cache-result.json`, `old-artifacts-plan.json`,
`old-artifacts-result.json`. Predhodni `old-build-duplicates-review.json`
beleži pregled pred brisanjem; njegov status ni stanje po tem čiščenju.
