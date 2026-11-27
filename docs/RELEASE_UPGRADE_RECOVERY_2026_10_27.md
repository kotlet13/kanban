# Zaključna preizkusa: nadgradnja in obnova

27. oktober 2026, izvor `42e79db`. To je priprava preizkusov, ne nov PASS.

Uporabnik je po zadnji namestitvi potrdil zavrnitev povabila, deljenje in
odvzem pravic. Teh uspešnih postopkov ne ponavljamo. Njegov izraz »zavrnitev
opravila« v odgovoru razumemo kot zavrnitev povabila iz neposrednega konteksta.

## Kaj je že dokazano

- [Mac C in D](E2EE_MAC_TEST_2026_10_18.md): sveža računska FILE obnova C
  ter ločena stara → nova Mac D nadgradnja. D izvor je
  `3ce710551f2aaf0d0583afe6bab1ce55606bbbd3`, stari strežnik FamilyHub0.15/schema19.
- [Izvorni dokazi](E2EE_IMPLEMENTATION.md): FILE/blankSQL obnova47 in
  nadaljevanje61 ter ohranjeni dokazi. Niso dokaz najnovejšega mobilnega toka.
- Posodobitve obeh Jivie Test ohranjajo že šifrirane baze. Ne dokazujejo
  prve migracije stare javne Android namestitve.

## U — dejanska stara Android izdaja → kandidatka

Izhodišče iz zadnjih shranjenih dokazov: `si.triparna.jivie`, 1.10.1 (31).
Originalna namestitev na Samsungu in njeni podatki ostanejo nedotaknjeni.

1. Pred gradnjo preveriti javna podpisna certifikata originalnega Play APK in
   kandidatke. Lokalni upload ključ ni dokaz ujemanja s Play App Signing.
   Ob različnem podpisu je potrebna kandidatka, podpisana prek Google Play;
   objava na testnem kanalu je ločeno dejanje, ki v tem koraku ni izvedeno.
2. Uporabiti ločeno Android napravo oziroma ustrezno izoliran emulator z
   dejansko staro izdajo in sintetičnimi podatki. Dodaten uporabniški profil
   na istem S25 ni zagotovilo ločene različice paketa.
3. Zabeležiti inventar lokalnih in povezanih zapisov, priponk, avtorstva,
   financ ter nesinhronizirane spremembe; pripraviti preverjeno kopijo.
   Strežnik je ločen lokalni legacy fixture, ne produkcija ali aktivni mobilni QA.
4. Nadgraditi strežnik in aplikacijo brez odstranitve ali čiščenja podatkov;
   zaključiti običajni čarovnik in shraniti/preveriti obnovitvene datoteke.
5. Primerjati inventar in vsebine, dostop do priponk, finančne vrednosti ter
   ohranitev čakajočega dela. Po ponovnem zagonu čarovnik ne sme zahtevati novega
   začetka; baza se mora normalno odpreti in uskladiti.

Legacy izvor s testnim package ID je lahko vmesna tehnična vaja, vendar sam
ne zapre merila L01 za pravi applicationId/podpis. Starega Mac D PASS ne ponavljati.

## R — sveža mobilna obnova z računsko datoteko

Uporabiti namenski sintetični račun in ločeno native namestitev s svojo
shrambo/Keychain identiteto. Ne uporabiti aktivnih računov A/B: `recover`
v `account_crypto_v2_workflow.dart` prekliče njihove prejšnje naprave.

1. Na izvornem testnem računu shraniti datoteko zunaj aplikacije in pripraviti
   majhen referenčni nabor: opravilo/opomba, dogodek, finančni zapis s saldom,
   preglednica in priponka. Zabeležiti inventar in hashe po uspešnem prenosu.
2. Na čisti ciljni namestitvi se prijaviti brez starih lokalnih ključev.
   Prijava sama ne sme odkleniti E2EE vsebine.
3. Prek sistemskega izbirnika uvoziti računsko datoteko, potrditi običajno
   opozorilo in dokončati obnovo. Primerjati vsebine, priponko, saldo, identiteto
   računa in odsotnost dvojnikov. Preveriti ponovni zagon.
4. Native tok preveriti na Androidu in iOS; če uporabljamo isti namenski račun
   zaporedoma, izrecno upoštevati, da naslednja obnova prekliče prejšnjo napravo.
   Preveriti metapodatke varnostnega obvestila v lokalnem poštnem zajemu.

Računska datoteka odklene ključe za strežniške podatke; ni podatkovna kopija.
Namestitvena datoteka odklene lokalni trezor in zahteva tudi ohranjeno bazo.
Lokalni nesinhronizirani podatki zato potrebujejo ločen preizkus obnove podatkovne
kopije z namestitveno datoteko. Uspešne računske obnove ne označiti kot PASS tega toka.

## Omejitve in nadaljevanje

Ta pregled je bil bralen, razen tega načrta in evidenc uporabnikove potrditve.
Noben test/build/install/telefon/strežnik ni bil zagnan ali spremenjen.
Pred novo native vajo preveriti prostor na disku (ob pregledu približno20GiB).
Ohraniti obstoječe dokaze, ne podvajati velikih izvornih/build map brez potrebe.
Največ trije poskusi posameznega neuspešnega primera, nato zapis in ustavitev
tega primera; uspešnih postopkov ne ponavljati. Rezultate označiti ločeno od
priprave. Skrivnosti in obnovitvene datoteke ostanejo zunaj Gita.
