# Zaključek štirih lokalnih testov povabila — 31. oktober 2026

Uporabnik je izrecno naročil nadaljevanje štirih prej ustavljenih kontrol,
popravilo testnih podatkov in preverjanje istega povabila. Produkcija,
telefoni in uporabniški podatki niso bili uporabljeni ali spremenjeni.

## Rezultat: štirje testi PASS

| Primer | Preverjeno | Izid |
| --- | --- | --- |
| Ročna osvežitev potrditve e-pošte | Kartica preide v potrjen naslov brez ponovnega čarovnika; ostaneta isti račun in čakajoče povabilo. | PASS |
| Ozadje in vrnitev v aplikacijo | V ozadju ni preverjanj; po vrnitvi kartica osveži status, po potrditvi preneha preverjati. Račun, povabilo in kartica ostanejo isti. | PASS |
| Zastarela ročna odobritev po že dokončanem sprejemu | Po napaki ročnega poskusa dodatno preverjanje istega povabila vrne potrjen zaključek; zaslon pokaže omogočen dostop. | PASS |
| Splošno neveljavna ročna zahteva | Neuspešno dodatno preverjanje ne pomeni omogočenega dostopa; prikazan je ponovni poskus, ne lažen uspeh. | PASS |

Pri e-pošti test sedaj izrecno pripravi sintetično čakajoče povabilo, naloži
njegov provider in preveri nespremenjen token, ID ter račun. Preveri tudi,
da ni nove prijave, registracije ali sprejema. Pri ročni odobritvi spremlja
ID povabila, prostor in zgoščene dokaze sprejema pri obeh preverjanjih;
ročna dodelitev se poskusi enkrat in se ob naknadnem preverjanju ne ponovi.
Pred klikom izrecno preveri obstoj dejanskega gumba za potrditev.

Prejšnji popravek nekanoničnega JSON testnega dokaza je že v trenutnem izvornem
stanju. Ta nadaljevalni sklop je dodal podatke in strožje trditve v testih;
produktna koda aplikacije in strežnika se ni spremenila.

## Poskusi in dokazila

- E-pošta, prvi novi zagon: 2/2 PASS.
- Odobritev, prvi novi zagon: infrastrukturna napaka pred zagonom testov.
  Dva vzporedna Flutter ukaza sta tekmovala za isti macOS native asset;
  `lipo` je javil `File exists` za `build/native_assets/macos/libsqlite3mc.dylib`.
  To je napaka izvajanja testov, ne dokaz napake aplikacije.
- Odobritev, drugi novi zagon po zaključku prvega Flutter procesa: 2/2 PASS.
  Brez dodatnega popravka ali ponovitve uspešnih e-poštnih testov.
- Statična analiza je najprej našla dva odvečna importa. Po njuni odstranitvi
  je analiza obeh spremenjenih testnih datotek brez težav; funkcionalnih testov
  zaradi odstranitve odvečnih importov nismo ponavljali. `git diff --check` PASS.

Izbrani so bili samo ti štirje testi; drugi že uspešni testi niso bili zagnani.
Prvotnih STOP3 zapisov nismo odstranili ali preimenovali v uspeh.

Dokazi so v `build/qa/invitation-four-recheck-20261031/`:
`email-r1.log`, `approval-r1.log`, `approval-r2.log`, `analyze.log`,
`analyze-final.log`.
Testni datoteki sta `test/organizer/ui/email_verification_link_ui_test.dart`
in `test/organizer/ui/invitation_approval_notification_test.dart`.

## Meja dokaza

To so lokalni Flutter widget testi s sintetičnimi odzivi in izolirano lokalno
testno infrastrukturo. Preverjajo nadaljevanje iste identitete povabila in
odziv zaslona, ne dejanske dostave e-pošte ali celotnega sprejema konkretnega
včerajšnjega produkcijskega povabila na telefonu. Nova izdaja aplikacije zaradi
tega sklopa ni potrebna. Javne razpoložljivosti izdaje 1.11.4 ta sklop ni preverjal.
