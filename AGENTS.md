23. november — **Nakupi na fizičnem iPhonu 11 po optimizaciji aplikacije.**
En klik na `+` za Mango v »TEST nakupi 23-11« na obstoječem produkcijskem
strežniku. Od klika do uspešnega odgovora na podpisani zapis 2,441 s, od
odgovora do prvega zelenega oblačka 3,559 s, skupaj 6,000 s. Po odgovoru
21 zahtev (prej 24), en prenos zapisov (prej dva). Prva meritev s Kivi test
je na zrcaljenem zaslonu trajala 6,72–7,11 s. Nova uporablja uro v aplikaciji.
Po zagonu je bil seznam pred dodatkom v stanju »Spremembe računa preverjene«.
Lokalni PHP z dvema podpisanima računoma je potrdil običajni nakup, sočasni
nakup drugega člana v istem krogu in zavrnitev po odvzemu članstva tik pred
oddajo. Zavrnjeni osnutek je ostal na napravi. Sprememba je odjemalska.
Na diagnostičnem iPhonu je Jivie 1.11.18 (50); šest datotek baze in nastavitev
se je po nadgradnji ujemalo s kopijo. Dokazi v
`build/qa/shopping-sync-optimization-20261123/outcome.json` in
`build/qa/shopping-coordinator-ab-20261123/outcome.json`.

22. november — **Popravljeni četrti test ročne sinhronizacije PASS.**
Uporabnik je odobril popravek pričakovanja in en sam ciljni zagon. Uspeh
počisti prejšnjo napako, ob izpadu repozitorij in krmilnik javita network.
Zadnji izidi tega sklopa so 41 različnih PASS. Zgodovinski FAIL je ohranjen.
Dokaz build/qa/integration-followup-20261122/manual-network-corrected-result.json.

22. november — **Fizični preizkus dodelitve v test_gosp PASS.**
Po eni ohranitveni nadgradnji diagnostičnega iPhona 11 na aktualni 1.11.18 (50)
je bila ena nova dodelitev poslana z obstoječega testnega Mac računa. Vseh šest
datotek Documents/Preferences se je pred prvim zagonom ujemalo s hladno kopijo.
Sistemsko obvestilo opaženo najpozneje 30,84 s od klika Shrani. Ikona aplikacije,
zvonček, en klik na novo vrstico in pravo opravilo. Prvi Flutterjev izris
58,657 ms, 0 HTTP, 0 prekrivajočih se zahtev, sync ob kliku in izrisu neaktiven.
239 dogodkov brez izpustov. Izid omejen na ta klik. Prejšnji izid ločene
avtomatske kontrole ročnega synca ostaja FAIL. Dokazi
build/qa/iphone-opening-physical-20261122/outcome.json in
docs/TASK_REMINDER_RECIPIENTS_2026_11_05.md.

22. november — **Štirje odobreni dodatni zagoni. Trije PASS in en FAIL.**
Vsak test je bil izveden enkrat. Tri kontrole stanja in menjave računa PASS.
Pri ročnem syncu se prejšnja napaka na uspehu počisti. Po simuliranem izpadu
kontrola na vrstici 183 pričakuje null, krmilnik objavi network. Sorodna
kontrola za zaključen prenos pričakuje network. Skupaj 40 različnih PASS
in 1 FAIL. Dokazi build/qa/integration-followup-20261122 in dopolnitev
docs/LOCAL_INTEGRATION_FIXES_2026_11_16.md.

16. november — **Lokalna neskladja popravljena; 37 ciljnih PASS, štiri preverjanja čakajo.**
User »ok odpravi neskladja«. Schema12: dovoli definitive_rejection+record_policy_upgrade,
11→12 atomic table copy, old signed requests unchanged; strict unknown reason/uniqueness.
Coordinator identity: new account waits old completion then own epoch-checked sync;
no inherited old result/lost demand. 4productfiles, no auth/signature weakening.
Projection fixture missing head-bound payment checkpoint + interruption stage fixed;
8cursorPASS incl5oldFAIL. Policy3PASS incloldCHECKFAIL; diskmigration2PASS inclrollback.
Background3PASS inclprioridentitytimeout+BLOCKED. Store/schema6/controller/status18PASS;
status2morePASS +schema5PASS:37distinctPASS. Extra3status last executedFAIL, final
fixturefix written NOTRERUN; R3 orchestration Pythonfailed but teststillran unchanged,
counted/preserved, NO4th. R1timedout status gate→exactflutter_tester92640TERM;
finallyrelease added. Manualsync oldSTOP3 FakeTransportcastfixed NOTRERUN.
Asked explicit exception for one run EACH of these4; pending user answer.
Fullanalyze0errors0warnings650infos(exit1); 0newbuild/install/native/HTTP/iPhone/
Keychain/prod/store/commit/push. OldgardenSTOP3 untouched. Nov14Macartifactstale.
Evidence build/qa/integration-fixes-20261116; docsLOCAL_INTEGRATION_FIXES_2026_11_16.
Old histories preserved; NOT releaseREADY; finish4pending checks thennativeMac.

14. november — **Skupni lokalni Mac pregled: izveden, odprte napake; iPhone nedotaknjen.**
User izrecno prvi skupni korak+lokalni Mac testi, iPhone pozneje. Frozen2270,
49Flutterfiles/449distinct:438PASS/8FAIL/1BLOCKED/2optinSKIP; historical garden
feedback STOP3 izločen/neponovljen. R1 428PASS19FAIL2SKIP, samo ciljne ponovitve;
vsi izidi ohranjeni. 13test/toolmaintenancefiles,0productchanges. Celotenanalyze
17errors2warnings→0errors0warnings650infos(exitnonzero),l10n+locksbyteexact.
Potrjen PREEXISTING HEAD bug: reauthorizeRejectedPolicyBatch reason
record_policy_upgrade vs SQLite CHECK definitive_rejection; NIpopravljen.
5projectioncursorFAIL crypto_reconciliation_required/cursor,causeneugotovljen;
1accountswitchtimeout+teardown gate;exactsnapshotflutter_testerTERM,1sibling
BLOCKED. IndependentmanualsyncR3FAIL stale FakeTransportcast(actualcoordinated),
NO4th. DesktopmenuR2ambiguous→R3PASS;gardenNavR2missingimport→R3PASS640/720;
focusdeadlineR3PASS30s;oldPASS noextra. PHP522+128PASS2, R1mountautoloadFAIL.
Newretained2accountCLONE realPHPHTTP/SQL/signedE2EE+syntheticsecurestore:
R1sync+garden4placementspeer+finance100-12.34=87.66PASS, cachedopenFAIL due
oldconfig accountChangeVersions=[]/missingcursorkey. Private synthetickey added,
R2sync+cachedavailable0HTTP PASS; priorgarden/financewritesNEreplayed.
Original7seedhashsame, FCMoff/noSMTP/APNs/workers,containerstoppedheld.
MacreleaseR1signinggateFAIL;R2explicitUNSIGNEDxcodePASS,sameproductDart/locks,
com.example.kanban1.11.18(50),AOTc31b24fe…b74b4;0install/launch/nativeKeychain.
2widgetPNGsinspected,notnative/emojiunproven. 0iPhone/prod/store/commit/push.
Evidence build/qa/integration-mac-20261114/outcome.json +test-ledger/logs/manifests;
private JivieTestAccounts/20261114-local-integration;docsLOCAL_INTEGRATION_MAC_2026_11_14.
FirstreviewcompleteNOTreleaseREADY;nextSQLitefix+unresolvedcontrols thennativeMac.

13. november — **Vrt: enoten igriv prizor lokalno implementiran; brez namestitve.**
User izrecno »Super. Implementiraj to idejo«: neposredno risanje/premik/resize
na enem zaslonu, točke/vrste zasaditev, kontekstni paneli, autosave+undo/redo,
letne sezone/kopiranje, vrtnarski dnevnik/dosežki/cvetje+metulj/kratek odziv.
Nov vrt brez vzorcev/izmišljenih mer; samo odprtje ne piše. Privzeto načrt,
»Posajeno danes« izrecno doda datum. Geometrija ostaja skupna sezonam.
Format4 placement znotraj grede; stare2/3 ohranjene, backup/restore/monotonic
undo. E2EE record6, starejši klient v4 varno zavrne; plaintext legacy ni dovoljen.
Serial local commits/exactrevision/ownACK/coalescing, failure draft+explicitretry,
no remote overwrite, identity/access/deletion hides; read-only archive.
106distinctPASS (69new+37adapted), realSQL/local+shared synthetictransport,
widgets320/390/1280; no realHTTP/nativeE2E. 1feedbackcaptureNOT_PASS/STOP3:
R1realtimerfixture,R2FakeAsyncSQL,R3painting invariant late debugDisableShadows
restore; innerfinally fixed NOTRERUN/no4th. FinalPNGs inspected; emoji native
unproven by testfonts. Targetanalyze0issues; fullrepo17errors2warnings650infos
outsidegarden, existing unrelated files. Fullfailed/unknownhistory preserved.
Evidence build/qa/garden-redesign-20261113/outcome.json + garden-autosave-20261113
+ garden-concept-20261113. DocsGARDEN/POST_RELEASE_IMPROVEMENTS/README updated.
0releasebuild/install/device/prod/store/commit/push; otherchatsdirtywork preserved.

13. november — **Finance: mesečni/letni pregled lokalno pripravljen; fizični test še sledi.**
User v ločenem chatu naroči finance, samo lokalno; Mac+iPhone review ob vrnitvi,
pred objavo. Privzeto13mesecev(-6/tekoči/+6), meseci strnjeni, leta zložljiva;
Celo leto12mesecev, delno leto označeno. Prihodki/odhodki+načrtovani del po valuti;
closing iz vseh prejšnjih denarnih premikov/začetnih stanj, odprto/prihodnje
pričakovano; neznano/nepopolno/filter→neto brez izmišljenega stanja. Osebno/shared/
projekt/Vsi ista komponenta; Vsi zapisi ohrani stare urejevalnike in nedatirane.
Razlage help overlay, filtri/računi/načrt/plačila razširljivi. Rule previews
read-only/current-forward/dedup, brez širjenja materializacije/opomnikov.
Typed scope+entry/transfer identity, cash1pass/accountindex, old guards preserved.
97distinctPASS(40new/57existing-adapted), analyze0issues; realwidgets synthetic
320/390/1280+large-text, NEnative. Failedfixturehistory/outcome.json ohranjen,
max3executions/issue; compile-only issue ločen. Docs FINANCE_OVERVIEW_2026_11_13;
evidence build/qa/finance-overview-20261113.0build/install/device/server/prod/store/
commit/push. Sočasni opomniki/push ohranjeni; skupniARB gen vključuje oba tokova.

13. november — **Dostop prek koordinatorja: lokalna nadgradnja in nepodpisana iOS gradnja PASS.**
User izrecno sprejme cached last-known access do koordinatorjeve spremembe; local
work med odsotnostjo/lockedMac, physicaltest ob vrnitvi. Retained read evidence
preživi background/network/rate-limit; kratke crypto operacije/lifecycle/pins/
writefreshness ostanejo. Inbox open/group/read/preferences/reminders ne retire
vseh dovoljenj; session/device denial global tudi s scopeId. Local opener exact
account/epoch/durable session+scope+restore/financecomplete/inbox identity+revision/
shoppingparent,0HTTPhit tudi med blocked sync; missing/newer fallback. UI zapre
ob odvzemu/unknownpolicy/deletion/archive/identity; blockedviewer read allowed.
Native samo prej potrjena completecachedgroup+exactIDs+lokalni podatki; neznana
skupina še network, pushpayloadunchanged.62targetedPASS (59new+3adapted), actual
SQL/repository+synthetictransport/admission, outage signedowndirectory; NEnative/
realHTTPE2E. Failedfixturehistory v outcome.json, noben issue čez3 attempts.
Analyze0errors0warnings/89oldinfos; newtests0issues.1unsigned iOSarchivePASS,
668frozen/rootexact,8productdelta vsinstalled50,samebundle1.11.18(50)/locks/private
config; diagnosticON; AOT786ec5e6…7589be8. NOsign/install/device/prod/store/commit/
push. Za vrnitev podpis+ohranitvena nadgradnja in1fizična meritev; instantNOTproven.
Evidence build/qa/change-driven-access-20261113; docsTASK_REMINDER_RECIPIENTS final.

8. november — **Fizični test po optimizaciji PASS: 3,004 s in Usklajeno.**
User »Pa dej tut stestiri«. SameinstalledAOT7443366e…423a90/diagnostic50.
1newMacassignedtask TEST HITROST08-11 Pooptimizaciji, AnzeTest only/test_gosp;
MacSynced0/0/0; nativeiOSbanner received; icon(notpush)→bell→1newinboxrowtap.
Exacttask/title/notes/assignee/creatorPASS. Monotonic tap→taskFlutterframe3003.883ms
vs5772.019baseline (~48%shorter in this pair),260events/0dropped.13HTTPvs18,
allPASS/sum2042.325ms;3authoritysnapshotvs5/sum1569.453ms. observeScope218.341ms
vs2278.706baseline. Some individual networkcalls alsofaster, NOTallgainproven
solelycode/statisticalguarantee. Icon→bell9.691s→row16.356s (toolroundtrips), no
deliberatewaitsync; syncAtTap/framefalse/0otherHTTPoverlap. Initialbusyoverlap
NOTtested. FinalUIUsklajeno/data17:29/check17:29,0pending0conflict0held; no manual
sync/reminder/resend/secondopen. PhoneDeviceHubLock+blackPASS. Export/reportPASS1.
0newbuild/install/productchange/serverdeploy/store/commit/push; onlydocs/evidence.
Evidence build/qa/iphone-opening-fix-physical-20261108; private JivieTestAccounts/
20261108-opening-fix-physical; docsTASK_REMINDER_RECIPIENTS finalsection.

8. november — **Oba popravka nameščena na fizični iPhone.**
User explicit »Namesti ga na iphone«.1isolatedarchive,668root/frozeninputsexact,
only2productdelta vs installeddiagnostic50:accessreview+pullcompletiongroup.
Same1.11.18(50)/bundle/cert/profile/entitlements/devAPNs/Firebase/locks;
AOT7443366e…423a90,148files41879407B. VerifierR1optionalcodesignargsyntaxFAIL,
R2sameartifactPASS/no rebuild. Freshapp/PIDboundterminate+absence; coldbackup
6files2242451B outsideGit,1inplaceinstall2026-11-08T16:25:29.904590Z;
6filesbyteexactDocuments/Preferencesbeforefirstlaunch,normalbundleversionconfirmed.
0launch/manualsync/newtask/reminder/nativeafterfixtiming/serverdeploy/store/
commit/push/Keychainexport/reset. Runtime speed+syncstatus stillPENDING;
installedartifact NOW includes both fixes. Evidence build/qa/iphone-opening-fix-
20261108; private JivieTestAccounts/20261108-opening-fix-install.

8. november — **Odpiranje optimizirano lokalno; napačni missing za terminalni prostor popravljen.**
User optimize checks/sameprotection+unconfirmed sync. _pullVerified tail groups
readContext/reusable/observe in withVerifiedOperation after publisher; existing
write/fresh reverify, signatures/coordinates,5s originalclock/session/pin/lifecycle
invalidation unchanged. New local tail3reads share1snapshot, no native speed claim.
Fresh iPhone Documents copy→offline queryOnly/AEAD/quickcheck/hashpreservationPASS1;
nonatomic live copy. Exactly1 scope_reconciliation=missing belongs old confirmed
terminal deleted+revoked scope; active test_gosp finance_complete1/domainscomplete1.
_reviewAllAccess recreated missing for router-omitted terminal deletion. Now exact
raw deletedANDrevoked + not newpending + omitted removes only missing, preserves
other debt/all scopedata/queues. No fakegreen or generic debtclear.
14newPASS:access6/completion8; accessR1deletedOnly parser derivesrevoked exposed→
rawflagsfix/R2PASS, terminal rerun justified changedguardPASS; completionR1identity
real earlier DirectoryException→expectedcodefix/R2PASS plus2newnegativePASS.
RealSQL/signedcheckpoint/publisher/operationmemo+synthetictransport/admittedscope
seams, stopbefore lifecycle/observationpublication; NOTfullE2E/native latency.
Analyze newtest/access0issues,router0errors0warnings11oldinfos. Evidence
build/qa/notification-opening-optimization-20261108; private JivieTestAccounts/
20261108-opening-optimization; docsTASK_REMINDER_RECIPIENTS finalsection.
0build/install/newtask/reminder/manualsync/serverdeploy/store/commit/push.
Phone still diagnostic50 BEFOREthesefixes/previouslylocked; native afterfix
latency+syncstatus PENDING. Original5772.019ms remains baselineonly.

8. november — **Fizično izmerjeno odprtje: 5,772 s; pet pregledov pooblastil 4,078 s.**
User vrnitev/odklenjeno + ocena bližje6s. Controls newdisabled1+enabled5 PASS1each.
Cold freshPIDboundstop/absent;6files2127763B backup,1inplace diagnostic50install,
6filesbyteexactprelaunch/noKeychainexport/reset/logout. Sameaccount/test_gosp.
1newMacassignedtask17:00→nativepush17:01→icon→inbox→1newrowtap/exacttaskPASS.
Appmonotonic tap→taskFlutterframe5772.019ms,324events/0dropped. 18sequentialHTTP
4780.506ms;5crypto2.authority.snapshot4077.968ms (~71%total). inboxHTTP62.719ms;
verifiedContent5660.148ms;localprojection0.286ms/refresh10.282ms. Nestedspans.
SyncActiveAtTap=false/framefalse,0otherHTTPoverlap; icon→bell4.826s→row13.540s.
No deliberate syncwait, but initialsyncoverlap NOTreproduced. This is not hardware
frame timing/serverCPU isolation. Frozen/source explains checkpoint+observe cost;
NOTproofall5checksredundant/nooptimizationyet. FinalUI unconfirmed sync/data08:43/
attempt+check17:02/0pending0conflict0held; no concreteerror, causeOPEN/notfullsyncPASS.
0manualsync/reminders/resends/repeats;phoneLock+blackPASS. Diagnostic50 remains.
No newbuild/serverdeploy/store/commit/push. Evidence build/qa/notification-timing-
physical-20261108; private JivieTestAccounts/20261108-instrumented-opening;
docsTASK_REMINDER_RECIPIENTS finalsection. Latestuserestimate6s supersedes10sestimate.

8. november — **Diagnostična gradnja pripravljena; uporabnik odloži vse teste.**
User »Pripravi okolje in kodo ter pocakaj s testom da pridem nazaj«.
Opt-in JIVIE_NOTIFICATION_TIMING=true: tap/syncActive/firsttaskFlutterframe,
phase spans + HTTPattempt/wholecall/ratepause; callerZonebound pri schedulerju.
Staticlabels/noIDs/URLs/payloads/errors/credentials;4096eventring+droppedcount,
latest local sandbox JSON; boundedflush2s do60s/preframe, sinkfailureisolated.
Ne optimizacija/ne sprememba guardov ali zahtev. Defaultoff.
1isolatedrelease iOS1.11.18(50)archivePASS,668rootinputexact,148files41884655B,
AOTcd474500…3549ee; sameinstalled49cert/profile/entitlements/devAPNs/Firebase,
define+AOTmarkersverified,locksunchanged. NIinstalled/NIruntimePASS.
Analyze final0errors0warnings11oldinfos; newtestfile0issues; reportPythonASTok.
Initialanalyze async/nullablewrappererrors corrected beforebuild.
Prepared5enabled+1disabledcontrols NOTRUN. 0tests/install/launch/task/reminder/
serverchange/commit/push. Phone untouched/previouslylocked.
WAIT for userreturn BEFORE any tests/deviceinstall/scenario. Then controls,
sameinstallationbackup+identitychecks, inplaceupgrade,1targetedphysicalcapture.
Docs TASK_REMINDER_RECIPIENTS finalsection; build/qa/notification-timing-
preparation-20261108/verified-preparation.json. No claimdelayfixed.

8. november — **Fizični inbox iPhone: prava dodelitev odprta; natančna latenca neizmerjena.**
User izrecno Mac→iPhone novo opravilo/test_gosp, push nato ikona+inbox brez
namenskega čakanja na sync. 1task/1native receipt/1inbox tap,0reminder/manualsync/
resend/repeat. iOS nameščena1.11.17(49), neAndroid50. UI tool ikona→bell5,086s,
ikona→row17,644s; začetni sync ob tap NI dokazano še aktiven. Loading pri1,094s,
pravotask pri6,531s; vmes ni vzorcev, NE exact6,531s. 10s NI reproduciran.
Runner syslog samo connect/disconnect, NE per-request/CPU/DB trace. Frozen49code:
inbox.open→pullVerified content→projection→dialog; dejanski časovni blocker
NEdokazan. FinalUsklajeno/data08:43/check08:45/0pending0conflict0held.
DeviceHubLock+blackPASS. 0productchange/build/install/deploy/commit/push.
Docs TASK_REMINDER_RECIPIENTS finalsection; build/qa/iphone-inbox-timing-20261108;
private JivieTestAccounts/20261108-inbox-timing. Monotonic frames je meritev,
exact_task_visible UTC je poznejši zapis, NEcapturetimestamp. StarihPASS ne ponavljaj.

8. november — **Uporabniško opažanje: odprtje obvestila test_gosp traja vsaj 10 s.**
Uporabnik je odprl posodobljeni Jivie in v aplikaciji videl obvestilo o prejetem
opravilu iz prostora `test_gosp`. Sistemskega push obvestila ni prejel.
Po kliku na obvestilo v aplikaciji se je opravilo odprlo šele po vsaj 10 sekundah
(uporabnikova ocena, ne instrumentalna meritev). To je trenutno glavna moteča
težava in naslednja prednostna točka za diagnozo. Točna nameščena različica,
čas/ID dogodka in stanje sinhronizacije ob kliku niso potrjeni. Možna povezava
manjkajočega pusha s staro različico je uporabnikova domneva, ne potrjen vzrok.
Ne enači z odprtjem sistemskega pusha ali novim časovnim opomnikom za oba.
Pred tem zapisom commit/push `dff686e` na origin/main: dokumentacija zaključene
namestitve in povezana zgodovina opomnikov. Ta novi zapis je lokalno po pushu.
Brez novih testov, posegov v naprave ali produkcijo; starih PASS ne ponavljaj.

7. november — **Opomnik obema: produkcijski PHP nameščen.**
Userexplicit »Namesti se streznisko opremo«. Po obnovljenem browserdostopu
savedloginPASS;1source-onlydeploy21:02:51UTC/2PHPiz9c265b6,prehash+PHP84lint+
backup+posthashPASS,capabilitylast/configsame/noDDL/noDBaccess/credentials/cron.
PublicHTTPS200/sameSID/taskReminderRecipients=true edinafeaturesdelta.
Backup private/jivie-production/reminder-recipients-20261107/before.
Evidence build/qa/reminder-server-deploy-20261107;docsTASK_REMINDER_RECIPIENTS.
Android1.11.18(50) prej oddanPlay;realAndroidpush+tapPENDING/relativebugOPEN.
0newtests/reminders/manualsends/phonechanges/commit/push v tem koraku.

6. november — **Opomnik za oba: lokalna dostava in obe odprtji potrjeni; pred Play ostaja Android.**
Na istem lokalnem strežniku in z istima sintetičnima računoma je uporabnik dovolil
tri nove izvedbe. R4 je odkril nekanoničen zapis naslova v testni seji. R5 je
uspešno preveril dva obstoječa zapisa in obnovil zaščito istega prostora z istima
članoma. Po nastanku opravila je zadnja od 634 zahtev dobila HTTP 429. R6 je
potrdil isti zapis pri obeh, en absolutni opomnik, naravni rok, dva inbox vnosa
in dve prestreženi sporočili. Test je nato surovi Android display2 envelope poslal
štiripoljnemu parserju in padel pred odpiranjema. Zgodovinski izidi so ohranjeni.
Po ločeni izrecni odobritvi je R7 enkrat odprl izključno obe obstoječi sporočili
prek produkcijskega SystemPushMessage in openRemotePushReference. Oba računa:
točno isto opravilo, lasten inbox vnos, vidno obvestilo, stanje brez napak/vrst.
Lokalna koraka 3,61/2,78 s. Rok opravila je ob R7 že potekel. Nobenega novega
opomnika/pošiljanja pri R7, zunanjih FCM/APNs zahtev nič. Vsebnika ustavljena.
Na produkcijskem iPhonu en ročni klik v mirujoči Jivie: prvi posnetek do 579 ms
že Usklajeno, preverjanje 22:13, 0/0/0. To je UI opažanje, ne HTTP čas ali števec.
iPhone zaklenjen, črn zaslon potrjen. Ni produkcijske namestitve ali objave.
Pred javno izdajo sta odprta prava dostava in tap na Androidu s kandidatno gradnjo;
stara Android napaka ni potrjeno odpravljena. Ločena težava relativnih opomnikov
ostaja odprta. Docs TASK_REMINDER_RECIPIENTS_2026_11_05 + REMINDER_PHYSICAL_SETUP_2026_11_05;
evidence build/qa/reminder-recipients-http-20261105. Spodnji STOP3 ostaja zgodovinski.

5. november — **Opomnik nastavljalec+zadolženi lokalno; HTTP STOP3/NEizdaja**.
Usernadaljuj naslednjikorak po iPhoneoldscopePASS. OptionalSIGNED taskpolicy
schedulerAndTaskAssignees +cap features.taskReminderRecipients; newUIdefaultboth/
selfchoice, oldqueued/oldeditabsentkeepown, capabilitylossnodowngrade. Oneownerrow,
currentverifiedassigneesunion/dedup/prefs/ACL; newbroadcastrequiresexacttaskedit,
losteditpeerssuppressed/ownallowed. Schemafree putproof, strict r2a:id:revkey,
newactor=scheduler. Latecancel/edit/completion/reassign/revoke/projectclose
recheckpush/email/open; boundedvisibilityinvalidation. Sharedcancel scopemutex+
reloadowner/rev; legacycancelescape. Replypolicy bindsoriginalANDcurrentPUT.
Peerinboxfuturetaskdue nohide; validSQLsnoozeonlyisSnoozed ephemeral; ownfuture
separatefrompeer. Localdefaultdeadline remainsseparatetrack/notallchanneldedup.
24newFlutterPASS (8UI,5projection,11data)+1affectedoldsnooze;74newPHPcontrolsPASS.
RootR1projectionimportFAIL/UI8PASS→projection5PASS2. DataR1typedcaps/R2missing
explicitmetadatafixture router→5PASS1/1PASS2/4PASS3; latermixedsignedPUT1PASS1.
PHPzero-checkfixtureorderFAIL1→50PASS2,+17newPASS1,+7cancelorderPASS1.
0successfulreruns; analyze20paths0errors0warnings2oldproviderinfos; finalcrypto
source+test0issues. IndependentreviewGOlocalcode, NEdeploymentapproval.
Newretained2accountHTTPclone recoveredowner+other/exactoriginalURL57881; NO
setup/login/FILErecoverrerun. PrepareFAIL3:1Flutterbindingmissing,2testHTTP400,
3Dockerinternalrequestedportnotmapped. 0scenarioAPItoPHP; healthcheckGETseparate.
PerexplicitAGENTS3limitSTOP, no4th/reset/newfixture. Due/provider/bothopen/
HTTPprojection BLOCKED_NOT_EXECUTED;0newHTTPtask/reminder. Owncontainerstoppedheld;
originalfiles+copied2FILE+securestorehashsame, all3logs/ledger/SQL/keyspreserved.
2PHPsource reviewZIP+manifest prepared ONLY;0serverdeploy/appbuild/install/
Play/AppStore/commit/push. ExistingnewrelativeconsentgenerationbugOPEN. iPhone
userasleep→DeviceHubControlsLock/blackverified, nofurtherphoneactions.
Docs TASK_REMINDER_RECIPIENTS_2026_11_05; evidence task-reminder-recipients-
20261105 +reminder-recipients-http-20261105/http-outcome.json. Next needs renewed
boundedtestauthorization onSAMEfixture+knownportrepair, thenreal2accountHTTP;
onlyafterthatsource-onlydeployment/apps/nativepush. Do notclaimfeaturelive.

5. november — **Stari iPhone prostor: varen popravek + fizični sync PASS; NItrgovinskeizdaje**.
User »nadaljuj naslednjikorak« po diagnozi dovoli localfix/nativevalidation.
Onlyproduct session_crypto_access.dart SHAcd678653…75e1e7: retainedsigned
successor→genesis fullverify+ALLsafeFloor/ownIncludedobservations; at least1anchor.
Privateinstance+scope+leasecontext, deepcopypreawait, finalsession/pinCAS;
64heads/2MiB,256retainedreads/8MiB, no ordinarykeys/writeauthority/SQLpromotion.
Missinglegacydescriptorpending; malformed/fork/rollback/racesstayheld.
28distinctnewPASS1:core1+22(excludespositive),fullstatus2,contexts3;0successreruns.
Analyze0errors0warnings71oldinfos;1newtestbracefixed/target0issues;reviewGO.
OneisolatediOS49archivePASS57.59s,665rootinputsexact/only1productdelta;
148files41849215B,AOT0edf4eea…def8d786; same49bundle/cert/profile/entitlements/
Firebase/devAPS/locks. VerifierR1helperextractoptionalargFAIL+diagnosticrepeat;
syntaxfixedR2PASSsameartifact/0rebuild. FreshPIDboundterminate/coldbackup6files;
1inplaceinstall21:31:35UTC,6filesbyteexactbeforelaunch/noKeychainexport/reset.
Ordinarysameaccount/test_gosp automatic sync→Usklajeno22:32local/0pending0conflict
0held/noerror,0manualretry. Postlivecopy+offlinecomparisonPASS1: sameaccount/vault/
state/FILE, olddeleted+revoked+blockedtrue, reconciliationmissing→absent;
SQLheads1/2authorizationexact,oldrecords+keymetadataunchanged; test_gospactive/
1recordbytesexact. Inputsunchanged; NOTatomiccopy/NOTnativeKeychainpinproof.
0serverdeploy/store/commit/push; oldAndroidtapcauseOPEN/sender+assigneeNOTimplemented.
Docs REMINDER_PHYSICAL_SETUP finalsections; evidence deleted-scope-descendant+
ios-retained-deletion-fix-20261105; privateiphone-retained-fix-{before,installed-
before-launch,observation} outsideGit. EarlierNIpopravka checkpoint superseded.

5. november — **iPhone stari prostor: izbris potrjen, neopažena glava3 lokalno reproducirana; NIpopravka**.
Usernaroči raziskavo stare metadata napake. ExistingOct31FILE725B→AirDrop
istiMac/private0600 outsideGit; 0recovery/rekey. Encryptedcurrentlivecopy+
cold35pred49 vsak1readonlyofflinePASS, vaultID/AEADprobe/quickcheck/hashsame;
currentNEatomic. Exactoldscope/account binding: missingPREDupgrade+push,
NEcrypto_pending; localheads1/2,metadatarev1verifiedCheckpoint,domainscomplete,
0ordinaryqueues/deletiondraft. DistinctobservationprobePASS1:2Included gen3/4
obahead2,0candidate/cursor9. Prod2distinctREADONLYSQL faziPASS1each/rollback:
scopeDELETED2026-11-03T04:04:48Z,member0/revoke0,witness1retainedmember1;
retainedHEAD3 parentEXACTlocal2,chain3→2→1intact,actorother,proofrefsavailable.
SQLpresence+hashcomparisons NEHTTP/fullsignaturePASS. Codeguard exactpin/observed
headrequired; unseenvalidsuccessor→crypto_scope_deletion_history_pending,
routercatches→missing/metadata/crypto_reconciliation_required. Newrealguard
diagnostic1PASS1 signedproposal+activation3 independentlyverified, synthetic
pin2/transport,callback0/pinunchanged; NEactualphoneexceptionproof. Analyze0issues.
One-scoped-nonsecretKeychainpin LLDB attempts NOTPASS: R1compileFAILbeforequery/
detachconfirmed;R2silentcapture outcomeUNKNOWN;R3stalePID despitepreflightchange
(rootorchestrationerror)/noquery. NO4th; PID733→833causeUNKNOWN. NosafePINvalue
obtained/no rawKeychainoutput; noSecItemwrites. CurrentphoneexactguardUNPROVEN.
FinalordinaryJivieresponsive/sameaccount/test_gosp, NEfullsyncgreen. 0productfix/
build/install/prodwrite/reset/rekey/release/commit. Docs REMINDER_PHYSICAL_SETUP
newoldspace section; privateJivieTestAccounts/20261105/old-space-offline-probe+
diagnostics/iphone-old-scope-{metadata,retained-ancestry}-r1; newtest
scope_deleted_unseen_head_diagnostic_20261105_test.dart. OriginalAndroidcauseOPEN.

5. november — **Native opomnik+prava tarča PASS z zamikom; stari metadata ostaja**.
User izrecno dovoli produkcijski testni prostor, iPhoneupgrade/FILEcheck in
nov Macaccount; poverilnice/FILE samo zunajGit, poznejšiizbris NEzdaj.
iPhone35→49 samebundle/cert/profile/entitlements, devAPNs; buildR1missing
sharedApplefile→R2PASS59.68s,665rootinputs exact.1install, cold6files1239364B
predprvimzagonom byteexact; noreset/uninstall/Keychainexport. Readonlyaccount
queryR1FAIL/R2HY000→R3PASS activeaccount+1unrevokeddevice,0DBwrites; zgodovinski
izbris nepotrjen. Metadata/crypto_reconciliation_required OLDtestno gospodinjstvo
opažen PREDpush; ni potrjen vzrok Androidtap. Novo test_gosp invitePASS;
existingOct31FILE725B checkPASS1/accountkeysunlock, NEactualrecovery/datarestore.
Macisolated49 buildPASS1/94.887s,648inputs exact/6identityoverlays/199files,
separate sandbox+Keychain, noURLhandler, ordinaryprodHTTPS. Accountregister+
emailverify+combinedFILE725B0600 outsideGitPASS; inviteaccepted then ownerpush
zamik(userconfirmed), Checkaccess1waiting→2granted/test_gosp decryptedPASS.
iPhone systempermissionON/remoteoptinOFF→1enable→native registeredPASS;
taskcategory inApp/sound/pushON/emailOFF unchanged, no globalprefschange.
Userconfirmed collaborationrules accepted;1Mac→iPhone taskcreated19:32:26UTC,
Mac20:32local Synced/0pending/conflict/blocked. Nativecenter20:32–20:36local
noassignedpush observed. ReadonlyqueueprobeR1PASS19:36:05UTC: inbox1created
19:32:27crypto2.task.assigned; jobcancelled/attempts1/iosactivematchingreg,
notexpired/nolease/sentnull. Providererrornotpersisted→causeUNKNOWN/noFCMtap.
iPhonenormalreopen inbox»Dodeljeno ti je 1 opravilo«+correcttaskopenPASS,
INAPPonly/NE native. GuardprobeR1PASS19:43:18UTC/currentgatestrue,
cancelledhistoricalproviderUNKNOWN/noresend/rearm. FirebaseconsoleREADONLY:
sameproject/bundleasinstalled49 verifiedfrozenconfig/generateddefines/AOT;
NOdevAPNskey/NOprodAPNskey/NOdevcert/NOprodcert, FCMv1ON. Definiteconfiggap,
NEprovidererrorcodeproof;vtistemcheckpointu0Firebasewrites/keycreate/upload.
Privatefirebase-apns-observation; poznejsiuserapprovedsetupspodaj.
Ownabsolute firstsave19:40:24UTC due20:45local(19:45UTC) BLOCKEDaccountRules;
userseparateapproval→accepted19:48:22UTC AFTERdue. Autosyncstarted/rulesUIgone,
oldspacemetadata persists. PostpolicyserverprobeR1PASS19:52:24UTC/0DBwrites:
exact1ownabsolute rev1/targetrev1/due19:45/state delivered; exact1dueinbox
created19:49:01/inApptrue/unread/rev1/targetrev1. NaturalworkerAFTERrules+due,
NEtimely/nativePASS. Exact1iosjobcancelled/attempt1/active+revisionMatchreg,
sentnull/notexpired/providerresponseunpersisted;0providerrequest/rearm/reschedule.
iPhone20:51syncdialog onlypreexistingoldmetadata/rulesgone. FinalUIinbox
»Čas je za opomnik«/Zame/test_gosp/20:49 plusassigned20:32;1inapptap→exactsame
tasktitle+notes+assignee+creatorPASS. NE nativepush/tap/ontime. Private
iphone-absolute-inapp-inbox.png+iphone-absolute-inapp-open.png; checkpointclosed.
Earlier savedwording superseded by actualrulesgate; noduplicate.
UserNOWexplicitAPNssetup+actiontimeapproved:1SandboxTopicSpecifickey ONLY
si.triparna.jivie/Apple1topicSandboxconfirmed; FirebaseDEVELOPMENTackcorrect
key/team,0productionslot.1download→privateJivieProductionSafety/20261105-apns
dir0700/key0600,0productcode/build/deploy. SAMEdeliveredreminder1edit20:12:51UTC
due20:20UTC(21:20local);predueREADONLYR1oktrue20:13:19exactduecount0,
functionalNOTaccepted/NEprobeerror.1manualsync→R2PASS20:15:24UTC exact1same
reminder pending/rev2/targetrev1/due20:20; predue0inbox/0jobexpected.
NOdelaycauseinferred/NOthirdpredueprobe.1Home~20:15UTCbackgrounded,
naturalworker/nativePENDING/oldmetadataPREDpush. OldjobNErearmed;
private diagnostics/iphone-apns-fresh-predue-r2.png+iphone-apns-sync-before-push.png.
DistinctpostdueREADONLYR1at20:20:43UTC sameownabsolute rev2/target1/due20:20
DELIVERED, exactrevisiondueinbox1created20:20:03/inApptrue/unread;
exact1iosjobPENDING/ATTEMPTS0/activematchingreg/sentnull/notexpired.
Awaitnaturalpushworker/NEproviderFAIL;NCempty20:20/notapyet/noresend.
Private diagnostics/iphone-apns-fresh-postdue-r1.png.
NativeRECEIPTPASS20:21:42.444UTC/realiOSJivie»Opomnik«/genericencryptedbody,
backgroundNC; privateiphone-apns-native-receipt-r2.png. Earlier20:20NCempty
whilejobpending0/NEproviderFAIL. CUAtap/Openattemptsrowonlyslid; USERexplicit
clicked»Odpri«→appUtrip/syncspinner.20:23:26stillUtrip/spinner/noexacttarget;
TedajTAPROUTINGNOTPASS. Privateiphone-apns-after-native-open.png.
FinalREADONLY20:23:37UTC exactrev2delivered/inbox20:20:03unreadatsnapshot,
iosjobSENT/attempt1/sentAt20:21:02/activematchingreg/notexpired;1naturalattempt,
0manualresend/rearm. Private diagnostics/iphone-apns-fresh-delivery-result.png.
AfterUSER»Odpri«+Utripwait APPAUTOopenedEXACTtask/title+notes+assignee+creator
~20:24UTC/screenshot20:24:15.411 iphone-apns-native-open-exact-task.png.
NOagentinapproutingbetweenOpenandtarget. NATIVERECEIPT+ROUTEPASSwithdelay.
OnlyAFTERPASSagentclosedtask/openedcloudinspection→SAMEoldtestnogospodinjstvo
metadata. SafeJSON20:24:29 metadata/crypto_reconciliation_required/noNEWunknown;
newautoattempt20:24:27pages0initialNEfullsyncgreen. Privateiphone-apns-sync-
after-native-open.png+iphone-apns-sync-details-after-native-open.png;0furtherUI.
APNsSANDBOXonlycurrentdev49/productionApple+TestFlightslotUNCONFIGURED.
OriginalAndroidcauseUNCONFIRMED;setupscopecomplete/0newcode/tests/build/release.
newprivatephysical-apns-fresh-test.json; no newreminder/nooldPASSreruns.
No productfix/deploy/release/commit. Privatephysical-task-test.json+
diagnostics/iphone-task-push-result.json/images preserve runtimecheckpoint.
Docs REMINDER_PHYSICAL_SETUP_2026_11_05; evidence ios-production-upgrade-20261105
and reminder-sync-20261105/mac49; private /Users/anzenovsak/JivieTestAccounts/20261105.

5. november — **Opomniki: lokalna diagnoza, BREZ produktnega popravka/izdaje**.
User pozneje pojasni: zadnjaPlay(exactversionUNKNOWN), konkreten datum/ura,
napaka sele ob TAP prejetega pusha. Locen cist absolute-tap branch originala
(istiaccount/keys; prvirelativeFAILclonepreserved): novrequiredtask+absolute
69HTTPclearR1, naturaldueworker1→inbox1, realopenRemotePushReference39HTTP
clearR1/available/exacttask+inbox/globalerrornone/reminderdelivered.
Nativeenvelopesynthetic/noFCM/phone; actualabsolutetapERROR NEREPRODUCIRAN.
Relative napaka in stalebanner sta LOCENI ugotovitvi, NEpotrjenphonecause.
Obabranchserverjastopped/original8SHAexact/kloniheld;7distinctHTTPfaz1x.
User zahteva pregled sender+assignee push in lokalni repro slike unknown/
crypto_reconciliation_required. Trenutni zvoncek je own-account; dodelitev
task.assigned je locen dogodek. Novi sender+assignee tok NI implementiran.
1nov realrepo/controller+synthetictransport test PASS1: manual unchanged
po probe failure pocisti repo, pusti backgroundError→exact unknown JSON;
automatic probe ga pocisti. Initial crypto razlog injected, NEphonecause.
RealHTTP clone retained passwordflow: discovery9/createTask41/absolute50
clearR1; relative20 unresolvedR1 notifications/scheduling_consent_generation_pending.
Fresh signed verified taskrev1 nima consentGeneration: transition mint le
ob oldgeneration, relative zahteva UUID. Pred crypto2.reminders.put; navadni
commands pending in reminder queued ostaneta, displayed synccommand0 ozek.
1natural due worker absolute→inbox1, 0FCM/SMTP; postdelivery20HTTP unresolved
zaradi istega prej pending relative, clientinbox1/absoluteprojectionpending.
SingleaccountHTTP, NE2recipient/nativePASS; stale-directory hipoteza NEdosezena.
5faz1x,0successfulreruns;2newtestsanalyzeR1warning !→R2zeroissues. Dockerimage
oldpinFAIL→private8.4.27sodiumbuildPASS; PHP8.4.24/exactKanboarddigest.
Original8files SHAexact; clone/keys/FILE/evidence preserved, ownserverstopped.
0product/serverprod/phone/release/commit/push; unrelateddirtyworkpreserved.
Docs REMINDER_SYNC_DIAGNOSTICS_2026_11_05; evidence build/qa/reminder-sync-20261105.

3. november — **Android1.11.17(49) oddan v javni pregled; NEapproved**.
User deletiontoast→metadata reconciliation + moveArchive/Delete + Play.
Local realHTTP RED: scope.delete applied, stale own-directory inclusion failed;
nextsync metadata/crypto_reconciliation_required. Fresh verifiedoperation after
exactreceipt guards; catalog omission→signed retainedStatus, missingproof held.
No fakeACK/delete replay/guardbypass. Terminal deleted+revoked avoids rereads.
Explicit lifecyclebuttons at settingsbottom; preview/permissions/confirm remain.
13newcore+16newUI PASS; 1UIfixtureonly retried. SamefailedHTTPfixture syncPASS:
28requests/1deletionStatus/0newdelete, originaljournal/session/keys/FILE preserved.
Newhousehold+task+sync+preview+1delete+autosync PASS3,285HTTP/~7s; R1nativeassets
race beforeload,R2mapfixture beforecreate. Bothabsent/other2spaces exact. No
successfulreruns. Selecteddeletedspace stays locked until userchooses surviving.
Product93e1c30+c1cb132pushed.1build103.05s/1verifierPASS,1431frozen/731rootexact;
AAB102700815B SHA f562dab1…1696e42d,same48cert/8permissions/Firebase/native.
DataStoreRELROunchanged,alignmentNEruntimePASS. Owncache1982319032Bremoved;
source/16symbols/R8/logs/AAB48+49hashpreserved.1upload1submit/100%existingcountries/
managedOFF;04:26:40UTC Play Spremembevpregledu+quickchecksrun;48publicconfirmed,
49NEpublic.0phone/prodserver/userdatachanges. Localfixturestopped/backupsheld.
Nextordinaryupdate/sameaccount/Uskladizdaj1; no repeatdelete/reset/reinstall.
Docs SPACE_DELETION_2026_11_03 + SCOPE_DELETION_RECONCILIATION_2026_11_03 +
SPACE_SETTINGS_LIFECYCLE_2026_11_03 + release/ANDROID_1_11_17_2026_11_03;
evidence password-flow-http-20261102 + scope-deletion-20261103 + android-1.11.17-20261103.

2. november — **Android 1.11.16 (48) oddan v javni pregled; NE approved**.
User zahteva popravek+Play šele po dejanskem lokalnem syncPASS. Ista ohranjena
HTTP namestitev/račun po password/login/rebind/review: sync_after_rebind R2PASS
21:17:31UTC,11s266HTTP.6naravnozadržanihcheckpointov exactbytes/response/blocked
ohranjenih,6marker+audit,6complete/reusabledomains,0activequeues/napak/refreshdebt;
task+45.67/12.34EUR values/revisions/proofsPASS. Ni reset/ponovljenihPASSfaz.
Private historicalauth samoza retirement; globalfreshnessverifier nespremenjen;
currentreplacement/receipt/coverage/CASguardsisti. Coldsavedreview candidatechain
preverjena brez potrditve:3records32readHTTP PASS1/ključi inoriginalicloneisti.
13newcore+8newpreviewPASS1, analize0issues; neodvisnireviewGO. Productf9f1e11pushed.
1build105.08s/verifierPASS1,1426frozen/730productexact;AAB102685457B
SHA20b55e26…8461d61a,same47cert/8permissions/Firebase/native/engine/lock.
DataStoreRELROunchanged/notruntimePASS. Owncache1981999051Bremoved,source/16symbols/
R8/logs/AAB47+48hashpreserved.1upload1submit100%existingcountries/managedOFF;
2026-11-02T21:26:12.036Z Spremembe v pregledu/quickchecksrun.47publicconfirmed,
48NEpublicconfirmed.0phone/prodmutations; dedicatedlocalserverstopped/dataheld.
Phone19outcomePENDING; ordinaryupdate/sameaccount/Uskladizdaj1, noreset/logout/FILE.
Docs PASSWORD_FLOW_HTTP + CHECKPOINT_REBIND_RETIREMENT + release/ANDROID_1_11_16.

2. november — **Android1.11.15(47) oddan v javni pregled; NEapproved**.
Userexplicit lokalnofix+Play po dejanskih19checkpoint unknown/ineligible/
scope_reauthorization_required. Productb006e36/testexpect6d21859pushed.
Exactsame-device guardedresume za reauthcheckpoint; verifieddownloaded/
otherauthorizedauthor checkpoint supersession, latersequence completeinventory,
samesequenceexact; oldsignedrows/blockedstate/response preserved/no fakeACK.
Version2localmarker+audit boundreplacementproof, CAS+freshauthority+ancestors+
knownrecords/restoreanchors+nooutboxclaims; activeSQLsameallpaths/fullrefresh.
22newPASS (13core4resume1otherauthor2coordinator2UI)+2adaptedUI PASS; unchanged
successful0reruns. OtherauthorfixtureFAIL1/2→PASS3, coordinatorfixtureFAIL1/2→
PASS3; RED2previoussource19confirmed, compilefix corePASS2. No4thrun.
RealSQL/signatures/directory, syntheticnetwork/projection; actualS25PENDING.
Analyze0errors0warnings9oldinfos. MainUIgroups19/shorttext/fullJSONpreserved.
1build86.65s/verifierPASS1,1420frozen/729productrootexact; testexpect-only later.
AAB102657353B SHA51b193a5…ac597727,same46cert/8permissions/Firebase/native/lock.
Owncache1981969415Bremoved/16symbolsR8sourceoutputslogsAAB46+47hashpreserved.
DataStoreRELROunchanged/alignmentNEruntimePASS.1upload1submitrelease23/100%
existingcountries/managedOFF; PlaySpremembevpregledu+quickchecksrunning.
46publicconfirmedpreflight,47NEpublicconfirmed.0phone/server/userdataactions.
Nextordinaryupdate/sameaccount/Uskladizdaj1; noreset/reinstall/newFILE.
Docs CHECKPOINT_REAUTHORIZATION_2026_11_02 + release/ANDROID_1_11_15_2026_11_02;
evidence checkpoint-reauthorization-20261102 + android-1.11.15-20261102.

2. november — **Android1.11.14(46) oddan v javni pregled; NEapproved**.
Userexplicitobjavi po localdiagnostics47ff42c in podpisno nezdružljivem direct
S25preflight; priorNEPlay s tem nadomeščen. 22newPASSprej,0successfulreruns.
1build109.98s/verifierPASS1,1416frozen/650Androidproductrootexact;
AAB102654553B SHAfd842f32…9a0f2b0c,same45cert/8permissions/Firebase/native/lock.
DataStoreRELROunchanged,alignmentNEruntimePASS. Owncache1981974085Bremoved;
16symbols/R8/source/logs/AAB45+46preserved.1upload1submitrelease22/100%existing
countries/managedOFF;PlaySpremembevpregledu+quickchecksrun,46NEpublicconfirmed.
45publicconfirmedpreflight.0phone/serveractions. Newdiag loči receivedpages/
records in heldreceipt/resume/current/oldreason; actualS25blockerUNKNOWN.
Nextordinaryupdate/sameaccount/Uskladizdaj1→copydetails,noreset/reinstall.
Docs release/ANDROID_1_11_14_2026_11_02; evidence android-1.11.14-20261102.

2. november — **Delni sync/held diagnostika lokalno:22novihPASS, NIPlay**.
User localdiagnostics+tests, natoexplicitNEobjaviPlay. Finite perrequestreceipt/
resume/currentreason vs retainedreason, finalactiveID+hash binding/count20sample;
SLENplaincopy. Committedcontent/financepage+recordcounts (notunique/fullsuccess),
immutablecopy/sessionreset. Optionalobserver+SQLreadonly,0extraHTTP; guards/keys/
queues/schema unchanged. 9core+8integration+5UI/exportPASS,0successfulreruns.
Integrationfixturecompile logout→signOut FAIL1→5PASS2;3newPASS1. Newfixture
lintfixed, final0errors0warnings30oldinfos. TrueSQL/signatures/synthetictransport,
NEphone/HTTPE2E. Existing projectiontestadapter updated; oldPASSnotrerun.
S25readonlyADBpackage confirms1.11.13(45);0appactions/install/DB/logcat.0server/
build/Playactions. User shoppingdownloadworks whileheld persists; actualcause
UNKNOWN. Docs HELD_SYNC_DIAGNOSTICS_2026_11_02; evidence held-diagnostics-20261102.

2. november — **Android1.11.13(45) oddan v javni pregled; NEapproved**.
User explicit localfix+Play za pendingreceipt/rotation po44. Sol6.1high core/UI/
review, rootintegracija. Product8b24fcfpushed. Receiptfirst bounded64/1MiB exact
heldrequest guardedresume; verifiedsameinventory descendantcheckpoint supersession
localmarker+audit, oldbytes/blockedrow retained, nofakeACK. ActiveSQLsameallpaths;
freshgenerationCAS+max1fullfollowup, nofalsegreen/guardbypass. 40newPASS:
16core+14checkpoint+7root+3UI,0successfulreruns. Optionalwizardmessage5STOP3,
productchangefullyreverted/notshipped; tests explicit skipped, NEPASS.
Analyze0errors0warnings34oldinfos; rootfixture3newinfosfixed/0issues. RealSQL/
signature/chain, syntheticnetwork/projection; actual19types/phoneoutcomeUNKNOWN.
1build103.93s/verifierPASS1,1411frozen/729rootexact;AAB102607044B
SHA8cba180e…4372ade,same44cert/8permissions/Firebase/native/engine/lock.
DataStoreRELROunchanged,alignmentNEruntimePASS. Owncache1981502118Bremoved;
16symbols/R8/source/logs/AAB44+45hashpreserved.1upload1submitrelease21/100%
existingcountries/managedOFF;10:00:06UTC Spremembevpregledu/quickchecksrun.
44publicconfirmedpreflight;45NEpublicconfirmed.0phone/server/userdatachanges.
Nextordinaryupdate/sameaccount/Uskladizdaj1; noreset/reinstall/newFILE.
Docs HELD_COMMAND_RESUME_2026_11_02 + release/ANDROID_1_11_13_2026_11_02;
evidence held-command-resume-20261102 + android-1.11.13-20261102.

2. november — **Android 1.11.12 (44) oddan v javni pregled; NE approved**.
User explicit fix+release po blocked19/manualno-op. Sol6.1high core/UI/review,
root integracija/review/Play. Product b0cc389 pushed. Manual-only bounded64/1MiB
exact signed receipt lookup, unknown/rejected held; no generic rearm/mutation.
Applied receipt requires durable CAS refresh marker + full content/finance pass;
current-attempt completion, concurrent marker/fault/history guards preserved.
Busy/attempt/progress/finite reasons; cheap automatic unchanged poll retained.
27 new local PASS (20core/7UI), no successful reruns; realSQL/signedqueue with
synthetic transport/projection, NOT phone/HTTP E2E. Actual19cause unconfirmed.
Analyze0errors0warnings31oldinfos; finaltest0issues. 1build97.93s/verifierPASS1,
1405frozen/727rootinputexact; AAB102481297B SHA0e691eb5…896b27b, same43cert/
8permissions/Firebase/native. DataStoreRELROunchanged, alignmentNEruntimePASS.
Owncache1978788408Bremoved; source/16symbols/R8/logs/AAB43+44hashpreserved.
1upload1submit release20/100%existingcountries/managedOFF; 08:47UTC console
Spremembe v pregledu + quickchecks running. 43publicconfirmed;44NEpublic.
0phone/server/data changes. Nextordinaryupdate/sameaccount/Uskladi zdaj1;
no reset/reinstall/newaccount/recovery. UseractualoutcomePENDING.
Docs HELD_SYNC_RECHECK_2026_11_02 + release/ANDROID_1_11_12_2026_11_02;
evidence build/qa/held-sync-20261102 + android-1.11.12-20261102.

2. november — **Android1.11.11(43) oddan v javni pregled; NEapproved**.
UserexplicitPlay po49b762f. AccountwideoneFILE/savedkeys/batchcontinue,
exactlostACKreceipt/pendingcounts/truthfulsuccess; guards/data preserved.
47currentlocalPASSprej (12sync+14recovery+13UI+8root),0successfulrerunsvobjavi.
1build102.47s/verifierPASS1,1401frozen/726rootproductexact;
AAB102376153B SHA1ec926bb…d80162be, same42cert/8permissions/Firebase/native/engine.
DataStoreRELROunchanged,alignmentNEruntimePASS. Owncache1978167096Bremoved;
16symbols/R8/source/logs/AAB42+43hashpreserved. 1upload1submitrelease19/100%
existingcountries/managedOFF;07:36:32UTC Spremembevpregledu+quickchecksrun.
42publicconfirmedpreflight;43NEpublicconfirmed. 0phone/server/datachanges.
Nextordinaryupdate/sameaccount,sharedreviewretainedwork,noreset/reinstall/
newaccount/recoverEpoch. Dom/TriparNArealoutcomePENDING; noactualcauseclaim.
Docs release/ANDROID_1_11_11_2026_11_02.md + POST_PASSWORD_LOGIN_OBSERVATIONS;
evidence build/qa/android-1.11.11-20261102. Product49b762f pushed.

2. november — **Android1.11.10(42) oddan v javni pregled; NEapproved**.
Po user41records_pending+spaceconfirmation ni syncPASS. User implement+release.
Sol6.1high core/UI/review, root plumbing/review/Play. Product33808d7pushed.
Exactpublisherexit finiteenum, final7guardsločeni; session-local bounded20,
clearperpull/retry. Sample1SQLverdict/error only, safeallowlist at parse/UI/export,
sample ni nujno prvi blocker. Diagnostics-only, NOactualphonecause/fixclaim;
complete/ACL/keys/queues/freshnessguardsisti, noextraHTTP/schema/phone/server.
22newPASS:core4R1+8R2(followupR1zero-match0tests),receiver3R1+parser1R1,
UI5R1+1newR1.0successfulreruns. Analyze0errors0warnings21oldinfos;
rootanalyzepath typo corrected,1newtestbracesinfofixed+targetanalyze0issues.
1build90.88s/verifierPASS1,1396frozen/726rootproductexact;AAB102272637B
SHAfaa0e272…ab0610713,same41cert/8permissions/Firebase/engine/lock/native.
DataStore16KBRELROunchanged,alignmentNEruntimePASS. Owncache1975492355Bremoved,
16symbols/R8/source/logs/AAB41+42hashpreserved.1upload1submitrelease18/100%
existingcountries/managedOFF;PlaySpremembevpregledu+quickchecksrun.
41publicconfirmedpreflight;42NEpublicconfirmed. Nextordinaryupdate/sameaccount/
Uskladizdaj1→copydetails, noreinstall/reset/recovery/wizardrepeat.
Docs POST_PASSWORD_LOGIN_OBSERVATIONS_2026_11_02 + release/ANDROID_1_11_10_2026_11_02;
evidence payment-completion-diagnostics-20261102 + android-1.11.10-20261102.

2. november — **Android1.11.9(41) oddan v javni pregled; še NEapproved**.
User explicit nova javna izdaja po lokalnem8d5c23a.15novihPASS prej,
0uspešnihponovitev/0phone/serverchanges.1build104.85s/verifierPASS1,
1391frozen/726productrootexact; AAB102216601B SHAe7756bab…5def4faf,
same40cert/8permissions/Firebase/engine/lock/native. DataStore16KBRELRO
warningunchanged; alignmentniRuntimePASS. Owncache1975091509Bremoved,
16symbols/R8/source/logs/AAB40+41hashpreserved.1upload1submitrelease17,
100%existingcountries/managedOFF; Play Spremembevpregledu, quickchecksrun.
40activeconfirmedpreflight;41publicNEconfirmed. Nativeuser syncoutcomePENDING:
ordinaryupdate/istiaccount/Uskladizdaj; brezreset/recovery/reinstall.
Docs release/ANDROID_1_11_9_2026_11_02.md; evidence android-1.11.9-20261102.

1. november — **Sprememba gesla: strežnik nameščen, Android1.11.8(40) oddan v pregled**.
User izrecno dovoli backend+Play; Sol6.1high server/client/review, rootintegracija.
account.password.change ohrani exactcurrentbearer/device/expiry/push in E2EE,
revokedothernativeauth; 12–72UTF8bytes/notrim/TOTP/rate/lockedrevalidation.
Emailresetfixedidentity+optionalpairedbinding, allsessionsrevokeexplicit;
keys/data same.66PHPchecks9groupsPASS (64main1+2rollback1),9DartcorePASS3+
7UIPASS1=82newcontrols. Corefixture1logincrypto/2untypedmapFAIL; onebroadfalse
PASS2 supersededexactcode+requestcountPASS3, no realPASSrerun. Analyze0errors/
0warnings2oldinfos. TrueSQLite/dispatcher/TOTP/AEAD, syntheticUI/transport,
notHTTP/native/MariaDBconcurrencyPASS. Product0dedf33pushed.
Prod6PHPsource-only18:55:00UTC, hashbefore/after+privatebackup+PHP8.4lintPASS,
0DDL/DBbusiness/credential/key/config/SMTP/cronchange. HTTPS200sameSID+
passwordChange/resettrue. DeployresultSHA6908035a…c95109 privatecopyheld.
Android1build126.41s/verifierPASS1,1389frozen/725productrootexact;
AAB102210110B SHAc49f39e1…f321ff same39cert/8permissions/Firebase/engine.
DataStore16KBRELROwarningunchanged, notruntimePASS. Owncache1975049717Bremoved,
16symbols/R8/source/logs/AAB39+40hashpreserved.1upload1submitrelease16/100%
existingcountries/managedOFF. PlaySpremembevpregledu/quickchecksrunning;
NEapproved/public. No phones. Usernext ordinaryupdate→Account→Spremenigeslo,
currentpasswordrequired; mailresetlogsoutcurrenttoo. RecoveryFILEsame.
Docs PASSWORD_CHANGE_2026_11_01.md + release/ANDROID_1_11_8_2026_11_01.md;
evidence build/qa/password-change-20261101 + android-1.11.8-20261101.

1. november — **Android1.11.7(39) oddan v javni pregled; NIšeapproved**.
User explicit publicrelease recoveryfilecheck. Productf3033a9/prepef17f69pushed;
30novihlocalPASSprej,0testrepeat.1build113.82s/1upload/1submit release15,
100%existingcountries/managedOFF;17:02:04UTC Spremembevpregledu/quickchecksrun.
38publicconfirmedpreflight,39publicNEconfirmed.1385frozen/645rootexact;
AAB102186339B SHAe8d1c249…240840cc,same38cert/8permissions/Firebase/native/
engine/lock. DataStoreknown16KBRELROwarningunchanged,alignmentNIRuntimePASS.
Owncache1974925569Bremoved,16symbols/R8/source/logs/AAB38+39hashpreserved.
0phones/serverchanges;ordinaryupdate→Račun→Preveriobnovitvenodatoteko,
noactualrecovery/logout/passwordreset. Docs release/ANDROID_1_11_7_2026_11_01.md;
evidence build/qa/android-1.11.7-20261101. Unrelateddirtyfilespreserved.

1. november — **Varno preverjanje obnovitvene datoteke lokalno:30novihPASS**.
User implement/localtest; Sol6.1high core/UI/review, root integracija/testi.
Račun→Preveriobnovitvenodatoteko, lazyprivatepicker/freshworkflow perclick,
sameseja+epoch, boundedfile/cancel/bytesclear/safemessagesSLEN. Account-only:
trustedanchor+signedreplay+activeDevice+freshstatus exacthead+signedcipherhash+
actualAEAD/keypairs/dispose, finalanchor/sessionguard. Nobenrecover/init/revoke/
key/dbwrite; normaltransportauthfailurecacheinvalidation ohranjen. Ne dokazuje
installation/datarestore ali popolnosti strežnika; combined preveri accountdel.
19corePASS1+3newracePASS1+7UIinitialPASS1+1newrenewalPASS1=30različnih.
Reviewer stale preview po renewal→directcontroller; samo prizadeti lazyUItest
posodobljen/ponovljen s1newrenewalPASS, ostaliPASSneponovljeni. Analyze0errors/
0warnings10oldinfos, diffcheckPASS. Realcrypto+memorySQL/synthetictransport+
widgetseams, NEphone/HTTP/nativepickerPASS. Nibuild/Play/server/phonechanges.
Dokazi build/qa/recovery-file-check-20261101; docs/FRESH_ONBOARDING_2026_10_28.md
zadnjisklop. 1.11.6sync uporabnikpotrdilgreen, ničresetirano/geslospremenjeno.

1. november — **Android1.11.6(38) oddan v javni pregled; še NEapproved**.
User explicit submit preparedAAB;1upload/1submit,0newbuild/tests/phones/server.
Productionrelease14/100%existingcountries,managedOFF;09:02:49UTC console
Spremembevpregledu/quickchecksrunning.37active preflight,38publicNEconfirmed.
AAB102127831B SHA61675f97…d33d91 exactprepared;min24/target36/3ABI/unchanged
supporteddevices. ExistingDataStoreRELROwarning unchanged, NEruntimePASS.
Ordinaryupdate/sameaccount thenUskladizdaj1; actualA33outcomePENDING.
Docs release/ANDROID_1_11_6_2026_11_01.md; proof build/qa/android-1.11.6-20261101.

1. november — **RecordPolicy dokaz popravljen lokalno; Android1.11.6(38) pripravljen, NIoddan**.
User potrdi repro/fix/UI/test/prepare. Sol6.1high core+UI+review,rootintegracija.
Pravi directoryAt RED directory_proof_pending; exact baselinehead+signerdirectory
online:true, ostalaguardsisti.7core+4UI=11novihPASS; recipientfixtureFAIL1→RED2→
PASS3;5negativePASS1;stalesessionmatcherFAIL1→PASS2only;UI4PASS1. Pravi podpisi/
directoryreducer/AEAD, head/keyseams in synthetictransport; NEphone/HTTPPASS.
Stable diagnosticdialogcopy snapshot, sessionguard, kratkaSL/ENrazlaga.
Product3a290b8pushed.1build127.14s/verifierPASS1,1380frozen/643rootexact,
AAB102127831B SHA61675f97…7d33d91; same37cert/8permissions/native/Firebase.
DataStoreknown16KBRELROwarning unchanged; alignmentniRuntimePASS.
Owncache1973668976Bremoved;16symbols/R8/source/logs/AAB37+38preserved.
0phones/server/Playactions; istiaccount/invite/data. A33realoutcomePENDING.
Docs RECORD_POLICY_PROOF_FIX_2026_11_01.md in release/ANDROID_1_11_6_2026_11_01.md.

31. oktober — **Android1.11.5(37) oddan v javni pregled; še ne javno potrjen**.
User explicit diagnosticrelease zaistiA33sync; root1build113.15s/1upload/
1submit, productionrelease13/100%existingcountries,managedOFF. Konzola
Spremembevpregledu/quickchecksrunning;36publicconfirmedpreflight,37NEapproved.
17novihlocalPASS predgradnjo, uspešnih testov neponavljamo. Product047c5d5
pushed/remoteverified;1377frozen/643rootproductexact, same36cert/8permissions/
Firebase/nativeintents/lock/Flutterengine. AAB102122846B SHAc77603bf…efb93dd.
VerifierR1helper targetSDK37typo→R2PASSsameAABtarget36, nobenrebuild/replace.
DataStorebytesexact36/known16KBRELROwarning ostane, alignmentniRuntimePASS.
Owncache1973728839Bremoved, source/16symbols/R8/logs/AAB36+37hashpreserved.
0phone/serveractions. OriginalA33vzrokšeodprt; ordinaryupdate/istiaccount,
Uskladizdaj→Podrobnostinapake→Kopirajpodrobnosti. Docs
 docs/release/ANDROID_1_11_5_2026_10_31.md; evidence public-release-1.11.5-20261031.

31. oktober — **Jasne sync napake + dejanja + diagnostika lokalno:17novihPASS**.
User implement/localtest, prod+phones untouched. Sol6.1high data/UI/review,
root integration+serialtests. Structured immutable bounded20 syncFailures:
stage/allowlistedreason/UTCtime/local-onlyscope; safe copy JSON excludes IDs,
names/URLs/payload/keys/rawerrors. Sameaccount guards, known explicit routes,
unknown no speculative reset/upgrade. Issues above metrics; account vs scope.
9UI PASS2 (R1duplicateconstcompile);6dataPASS1+faultfixturePASS2+metadatafixture
PASS2=8data. No successful test reruns. Details/limits/attempts documented in
docs/SYNC_ACTIONABLE_ERRORS_2026_10_31.md; build/qa/sync-actionable-errors-20261031.
Source outcome/ACL/queues/keys/schema unchanged; no build/deploy/phone/Play.
OriginalA33 error unresolved; 1.11.4release logcat only touch/system, no actual
exception. Upstream pendingCryptoScopeIds still generic+stage/scope, not deeper
reason. Earlier4STOP3 explicitly reauthorized and4PASS in separate local run;
docs/INVITATION_FOUR_TESTS_2026_10_31.md preserves old history and new outcome.

31. oktober — **Android1.11.4(36) oddan v javni pregled; še ni javno potrjen**.
Po dopolnjenem Word poročilu/roadmapu: Sol6.1high UX/email/autoapproval, root
review+integracija+deploy+Play. Produkt a9fefde pushed. Krajši invite, dobesedni
vnosi, email link/explicit POST+manualcode, file explanation+verifiedemailgate,
firstvisit hint, exact retained Send auto approval+stale consumed reconciliation.
Local: UX8PASS, root5+1PASS, email17backend+6HTTPseam+10JS+3parser+2review+
1coldroutingPASS, auto14Dart+2PHPcopyPASS. 4widget STOP3 ostanejo NEPASS;
fix source reviewed, sorodne core/rootintegrationPASS niso njihov četrti tek.
Changed analyze0errors0warnings13oldinfos. Podatki/ključi/osnutki/istiinvite ohranjeni.
Server source-only7files+public operator Anže Novšak, TriparNA z.o.o. deployed
11:51:49UTC; beforebackup/privatehash+PHP8.4lint,0SQL/DDL/user/key/SMTP/cron.
Publiccapabilities sameSID+operator; realGETemailpagePASS(noactualtoken).
1Androidbuild111.06s/1upload/1submit, productionrelease12/100%existingcountries,
managedOFF; Play Spremembe v pregledu/quickchecksrunning, NEapproved/public.
AAB102007710B SHA b9214a39…afe7105;1372frozen/720rootproductexact/same35cert/
8permissions/Firebase/nativeexports. DataStoreRELROwarning ostane bytesexact35,
16KBalignment ni runtimePASS. Owncache1973359658Bremoved,16symbols/R8/artifacts/
source/logs preservedhash. Phones0actions. Ordinaryupdate, sameaccount/invite.
Docs INVITATION_SIMPLIFICATION_2026_10_31.md in release/ANDROID_1_11_4_2026_10_31.md;
evidence build/qa/invitation-release-20261031 in public-release-1.11.4-20261031.

29. oktober — **Android1.11.3(35) oddan na Google Play; pregled še teče**.
Userexplicitrelease prve prošnje za dovoljenje obvestil; product54353c7,
6newwidgetPASS prior/cleananalyze, brezponavljanj. Root1build146.90s/1upload/
1submit, productionrelease11/100%existingcountry,managedOFF. Spremembevpregledu,
quickchecks running; NEapproved/publicPASS. Play34active/public potrjen pred35;
user34FILEexport+householdcreatePASS, necelotensync/recoveryPASS.
1362frozen/718rootproductexact; AAB101889231B SHAe611f32c…940dd4b; same34cert/
8permissions/Firebase/lock/3ABI15libs/cryptoexports/10ELF64alignmentPASS.
DataStore16KBRELROwarning unchanged/bytesexact34; ni runtimecompatPASS.
Owncache1970899700Bremoved, source/16symbols/R8/logs/artifacts34+35hashpreserved.
No phone/serveractions. Nativepermissiondialog še userfollowup. Ordinaryupdate,
noreset/reinstall. docs/release/ANDROID_1_11_3_2026_10_29.md; evidence
build/qa/public-release-1.11.3-20261029. Unrelateddirtydocs ohranjeni.

29. oktober — **Android1.11.2(34) oddan na Google Play; pregled še teče**.
Userexplicitpublicrelease po9799e08 recoveryexportfix; phoneodklopljen.
Root1build152.08s/1upload/1submit, productionrelease10/100%existingcountry,
managedOFF. PlaySpremembevpregledu/quickchecks running; NEapproved/publicPASS.
AAB101870581B SHAe06da435…b33fbb3e;1359frozen/717rootproductexact; same33cert,
8permissions/Firebase/lock/3ABI15libs/cryptoexports;10ELF64alignmentPASS.
Onlyproductdiff local_vault_native+version;3newlocalcontrols priorPASS,
nativefailurecode notcaptured/userpickerafterupdatePENDING. NooldPASSrerun.
KnownDataStore16KBRELROwarning unchanged/bytesexact33; notfixed/runtimeclaim.
Owncache1970314210Bremoved;16symbols/R8/source/logs/artifacts33+34hashpreserved.
No phone/serveractions. Keepnewproductionaccount; ordinaryPlayupdate only,
no reinstall/reset/enrollment. docs/release/ANDROID_1_11_2_2026_10_29.md;
evidence build/qa/public-release-1.11.2-20261029. Existing unrelateddirtyledger
preserved separately; releaseversion/docs/header only staged forreleasecommit.

28. oktober — **Android1.11.1(33) ODDAN v javni pregled**.
User izrecno naroči freshoneFILE+IME release.1build145.55s/1upload/1submit,
productionrelease9/100%existingcountry/managedpublishingOFF. Play potrdi
»Spremembe v pregledu«, quickchecks še tečejo; NEapproval/NEpublicavailability.
AAB101870983B SHAcd5867a7…abafe; same32cert/8permissions/Firebase/3ABI15libs,
10ELF64alignment+cryptoexportsPASS;1357frozen/636rootproductexact, noQA/secrets.
DataStorearm64/x86_64 stariNDK16KBRELRO Playwarning ostane: binariesexact32,
alignmentPASS NI dokazruntimecompat. Nativepicker/Keystore/globalIME šeUNVERIFIED.
Owncache1970322958Bremoved; source/artifacts/R8/16symbols/logs preservedhash.
Ni novihfunctionalsuites/phone/serverchanges. Productionreset že končan prej.
Prvi freshračun šele po javni33 in novemadminenrollmentcode. Trajno
 docs/release/ANDROID_1_11_1_2026_10_28.md; build/qa/public-release-1.11.1-20261028.

28. oktober — **PRODUKCIJA PONASTAVLJENA po izrecni uporabnikovi zahtevi**.
Prejšnji ohranitveni migracijski načrt je za3račune opuščen. Nov SID
14fb6cbc-2670-49fe-a43f-26125fb5aba2; stari ad56910f…97cf NEVELJAVEN.
3nonadminuporabniki+vseh177FHtabel vsebine izbrisane; samo novSID/lock0 seed.
Admin/core/config/SMTP/FCM/ključi/source200/schema23/TLS/cron exact ohranjeni.
Freshbackup6156735B SHA5c022864…99d6b9; prava isolatednetworknoneMariaDB10.11.19
obnova225tabel1056vrstic+vsiizvori/datoteke/ključiPASS. HTTP503+6cronpause
22:02:06UTC→release22:06:25UTC,65sdrain presežen, apply/stage/releasePASS1.
HTTPS200newSID/crypto1/2+cutover3+invite4+decline/search/accountChangesPASS.
Backup/dokazi /Users/anzenovsak/JivieProductionSafety/20261028-fresh-reset in
hostprivate/fresh-reset23-20261028-220129 ohranjeni. Ownedrestorecontainer+volume
odstranjena. Nobene nove registracije/invitation/telefonskega posega; za novo
prvo prijavo je potreben nov admin enrollment code PO novi objavi aplikacije.
Freshapp: prazna nativebaza autoencryption, pri novem računu EN combinedFILE,
savedmarker boundroot/device in auto-init/complete, webfallback+legacy ohranjena.
14vault+14accountnewPASS; real signedHTTP setup2usersPASS3, sharingPASS2,
coldFILErecover+decryptPASS1. Nativepicker/Keychain/phone/releaseNEtestirano.
Appcommitpush7e1133d, resettools/docs d0ceee0. Freshflow ŠE NI naGooglePlay.
Prvotni syntheticcaptureSTOP3 ostaja; actualprodcapturePASS, distinctdownstream
backup/restore+13stagePASS, že uspešni testi neponovljeni. Detajli
 docs/FRESH_ONBOARDING_2026_10_28.md in server/scripts/fresh-reset/README.md.
AndroidIME pregled poresetu: centralfocusedsecret Androidhidden/paused/detached
in disable sprosti focus/client; inactive/autofill inprivacyflags ohranjeni.
7obscurefieldscovered,6newwidgetPASS,0errors/warnings3oldinfos; sourceReviewPASS.
Commit192b458, brezphone/build/Play. Samsungglobalincognitovzrok/izidUNVERIFIED;
ne trdi nativePASS. Dokazi build/qa/password-ime-lifecycle-20261028/result.json.

28. oktober — **PRODUKCIJA: popravek odkrivanja migracije sheme23 nameščen**.
User odobri diagnozo/lokalni popravek/strežnik; telefon lahko zapre. Bralno
potrjen crypto_migration_schema_unsupported, account/email pripravljena,
0migrationRows. Model allowlist manjkal5crypto tabel+2counter stolpca.
Dodani exact typed counters; inbox baseline sprejme3/4polja, ohrani stari
podpisani3field baseline in monotone guards. 14SQLite+14MariaDB synthetic
assertionsPASS,2novawidgetPASS, analyze0issues; setupfaili v dokumentu.
2PHPfile hotfix19:54:17UTC, old/newSHAverified+privatebeforebackup;0DBwrites/
0DDL/0keychange. Prvi deploySTOP execdisabled predlivechange, R2nativePHPparser
PASS. READ ONLY snapshot model Dom discoverPASS capture3/owned2/pending1/
existingMigrationfalse; schemaaccepted/noextraCols. PublicHTTPS200sameSID.
Prvi afterprobePDO zaradi FORUPDATE/READONLY, popravljen privateprobe mode;
ne štejte za novproduktniFAIL ali HTTPsignaturetest. Nativecutover/FILE še
NEPASS. UI misleading-other-owner fix samo source, prihodnjajavnaizdaja;
Play32/telefoni niso spremenjeni. Naslednjiuser isti wizard Ponovi preverjanje1,
ne novi recoveryključi/reinstall; pravi pendingcontributor ostanevarovan.
Docs server/MIGRATION_SCHEMA23_HOTFIX_2026_10_28.md; evidence
build/qa/migration-schema-20261028; originalretention30dnipoencryptedrestore.

28. oktober — **PRODUKCIJA nadgrajena na FamilyHub0.16.0/shema23**.
User potrdi javni Android32 in izrecno naroči produkcijski upgrade; ločeno
odobri accountglobal Sodium za PHP8.4. Root cPanel/izvedba, Sol6.1high
helpers/schema/runtime review. PHP8.4.27 CLI+web sodium/sign/AEAD/mysql PASS.
IstiSID/config/SMTP/FCM/ključi/HTTPS; 3računi5naprav. Resnični HTTP503+5cronpause,
>65sdrain; sveža polna kopija5028325B SHA23edf1e…7742b3, prava networknone
MariaDB10.11.19 obnova98tabel684vrstic+vsiizvori/datoteke/ključi exactPASS.
Stage/apply/releaseHTTP/releaseWorkers vsak1PASS; 98→225tabel,127novihpraznih
predrelease,2zeroštevca+3indeksi, starevrednosti exact razen schema19→23.
200sourcefiles exact; novi security-mail cron bounded50s/1, originalcronprefix
exact. PublicHTTPS200 sameSID crypto1/2+cutover3+invite4/decline/search+
accountChanges/recordpolicyPASS. Vzdrževanje~19:11–19:17UTC; released19:18UTC.
Zasebni backup/proof zunajGit in nahostu; deployment-result SHA9538f458…a464d5.
Ownrestorecontainer+anonymousvolume odstranjena, kopije/dokazi ohranjeni.
SyntheticcaptureSTOP3 ostane, downstream distinctfixtureapplyPASS2; detajli
server/scripts/upgrade-0.16.0/README.md. docs/server/UPGRADE_0_16.md končniizid.
Telefoni/poslovniCRUD/prijave0; ne trdi mobileupgrade/FILEruntimePASS. Strežnik
sam NEšifrira starih vsebin: naslednji clientwizard; 30dnihrambe začne šele
po uspešni obnovi nove šifrirane kopije. Ne izvajaj slepega rollbacka poE2EE.
Prejšnji »produkcijenetikat« v tem obsegu nadomešča izrecni userupgrade.

28. oktober — **Android1.11.0(32) oddan za JAVNO izdajo; pregled še teče**.
User izrecno apppublicfirst/serverlater in odloži zaključni nativeupgrade/FILE
preizkus (NEPASS). RootPlay+review; Sol6.1high build/compat/review.1build155.10s,
1AAB101773994B/d514ced…6ac010c,1upload1submit, prodrelease8/100%existingcountry,
0devicechanges. Play »Spremembe v pregledu«, začetniprechecks še tečejo;
NEodobreno/NEpublicavailability. ManagedpublishingOFF nespremenjeno.
Same31uploadcert/8permissions/Firebase,3ABIs15libs10x64 ELF16KiB/cryptoexports,
noQA/certs/secrets.1349frozen/716product exact, onlyproductversion32change.
Livepubliccapabilities200 brezcryptoTransportVersions, sourceconfirms newapp
oldserver syncBLOCKED crypto_reconciliation_required; localdata/pendingheld.
User obveščen predoddajo, njegov appfirstorder ohranjen; nismo dodali plaintext
fallbacka. Po serverupgrade apprestart; stariAPKnirollbackzaencryptedvault.
Serverprod0mutations (publiccapabilitiesreadonly), phones/iOS0actions.
Owncache1.835GiBremoved/net1.710, R8/native16symbols/logs/AAB/sourcepreserved.
Dokazi build/qa/public-release-20261028/{android,play-submitted.png,
play-submitted.txt,play-submission.json}. Trajno docs/release/E2EE_PUBLIC_1_11_2026_10_28.md.
Ni novih funkcionalnih testov. Naslednje po javni objavi načrtovana strežniška
nadgradnja; ne trdi da že izvedena ali da so izpuščeni testiPASS.

28. oktober — **Uporabnik naroči čiščenje preteklih gradenj pred končnimi testi**.
Odstranjeni predpomnilniki 6,070GiB/63map in stare binarne gradnje/simboli
33,840GiB/263poti. Projekt ~43→3,33GiB, disk ~56GiB prostega. To nadomesti
stare zahteve o hrambi odstranjenih binarnih artefaktov, tudi Mac C/D paketov;
zgodovinskih PASS ne ponavljati. Ohranjeni currentQA42e79db celoten sklop,
javna iOS31 z arhivom/simboli in release AAB/IPA31 za upgrade baseline;
celotne vsebine teh4sklopov pred/po hash enake. Izvor/logi/manifests/dokazi,
podatki/ključi/kopije in zunanje JivieLocalTest lokacije ohranjeni.
0nenačrtovanih sprememb/izbrisov, predhodni Git diff do tega zapisa isti.
Breztest/build/install/launch/phone/server/prod; ni nov funkcionalniPASS.
Trajno docs/BUILD_ARTIFACT_CLEANUP_2026_10_28.md; podrobni plani/rezultati
build/qa/cache-cleanup-20261028. Stare reference na odstranjene pakete niso
dokaz njihovega trenutnega obstoja; current Mac gradnje so zunaj projekta.

27. oktober — **User PASS: zavrnitev povabila, deljenje, odvzem pravic**.
User potrdi po42e79db; runtime decline ni več pending. Root+Sol6.1/high
bralni audit: Mac C FILE in legacy D upgrade že PASS, ne ponavljati. Pravi
Android31→new sameID/signature in sveža mobilna FILE obnova še odprta.
Načrt docs/RELEASE_UPGRADE_RECOVERY_2026_10_27.md. Upload key ni dokaz
Play podpisne združljivosti; dodatni profil S25 ne izolira nujno verzije APK.
FILE recover prekliče stare naprave: uporabiti nov ločen testni račun, neA/B.
RačunskaFILE ni lokalna podatkovna kopija. Samo docs, breztest/build/install/
phone/server/prod; ~20GiB prostora. Ne štejte priprave kotPASS.

27. oktober — **Testni strežnik + obeJivieTest42e79db posodobljeni**.
Userdeployall; Sol6.1high Android/iOS, rootserver+review. Server18801coldbackup,
4PHPsourceupdates/fullpluginexactHEAD,225tables+DDL/schema23exact, sameSID/TLS/
keys/config; capability200invitationDeclinetrue/recipientSearchtrue;0authbusiness
RPC/othercontainerssame. Android1install0launch20files131249490Bexact,originalPlay
APK/meta unchanged.2builds20.04+12.02s diagnosticvocabcorrection (firstsuperseded
hashrecordretained/noinstall),finalAPK9c7d55da…e44fd07,638rootinputs exact.
iOS1archive72.12s1install0launch4vault14279046Bexact,prodmeta/sign/Keychain/CA/
native same,AOT3936e861…b32e65b6,649root exact. PreflightSTOP1QArunning unknown
cause,normalSIGTERM+freshidenticalbackup+rootreview→PASS2; nofailedinstall/
restore/rebuild. QAallowlistgenerator missingconstantanalyzeFAIL1→PASS2 before
onlyarchive. Android+ios ownregenerablecache1315342895+934545571Bremoved;
artifacts/source/backupsheld. Freshdiagnosticreaders build/qa/mobile-invitation-
decline-20261027/{android,ios}/read_diagnostics.py (iOS --after-user-test).
Bothknowdeclineoperation/5timingmarkers; iOSoldHTTPcodefilter maymapnewcodetoother,
genericvocabknowscodes, noallUIerrorcaptureclaim. RuntimeDeclinePENDINGuser.
DocsUX_FOLLOWUP_2026_10_27.md lastsection/evidencefinal-result. No prodactions.

27. oktober — **Zavrni povabilo izvedeno lokalno; telefoni/strežnik še brez tega**.
User potrdi bistvenopohitritev create/accept (userreport, NEmeritev), naroči
Decline+removeContinueLocally. Sol6.1high core/UI/reviewer, rootreview+integracija.
Signedcrypto2.invitations.decline featureinvitationDecline contract4only;
recipient/exacttoken+creatorproof/currentdirectory, pending→declined, immutable
receipts/retry; accepted/consumed rejectnochange. Heads/grants/reservations/
SQLmembership unchanged; mailcancel/pendinghide, senderexplicitdeclinedlabel.
UIbothrecipientroutes: pending/cap/currentrecipientonly; noowner/accepteddecline.
Backremains, ContinueLocallyremoved. Successclearexacttoken+summary; failures
retain; confirmedcleanupfailure retrylocalonly, identity/linkbound. Bridgelegacy
missingrecipient regressioncaught/fixed viaauthenticatedIDfallback; mainaccountID
noextraread. Legacy1–3unsupportedtruthfully. NoDBschemachange.
12newDartPASS(3core+9UI),16PHPassertionsPASS signeddispatcherfreshmemorySQLite,
injectedactor/norate/HTTP. Core/backendPASS1; UI6attempt1unobserved/2fixturecompile
FAIL/3PASS; cleanup1+wizard2PASS1; no4thrun/noestablishedPASSrepeat. Final15file
analyze0errors0warnings6oldinfos;4copiedfixturewarningscleanedwithoutsemanticchange.
PHP4lint+diffcheckPASS. DocsUX_FOLLOWUP_2026_10_27.md andserveremailcontract;
evidencebuild/qa/invitation-decline-20261027. No devices/build/install/deploy/
existingserver/prod changes. Phones27d69c3/servercd80678; nextupdateboth+server
whenuserasks. Genuine decline requiresnewserverfeature; no local-onlyfake.

27. oktober — **Obe Jivie Test27d69c3 nameščeni, diagnostika povabil pripravljena**.
Userupdateboth; Sol6.1high Android+iOS, rootartifact/source/backupreview.
Each1build1install0agentlaunch. Android20noncache130273588B exact; iOS4vault
13291910B exact. SameQAIDs/sign/UID/Keychain/native/CA; originalPlayAPK+meta/
iOSprodmeta unchanged. APK7f81ab38…ac3a1c7b, iOSAOTfb08a53e…252b619.
iOSpreflightSTOP1 QA reopened beforeinstall; normalSIGTERM+freshidenticalbackup,
secondpreflightPASS; NOfailedinstall/rebuild/restore. Root638/649inputs exact.
Fresh5staticnoIDmarkers preauthorizationBegin/Ready,targetPrepareBegin/Ready,
targetOpened; namespace invitation_speed_20261027_v1 perplatform. Readers
build/qa/mobile-invitation-speed-20261027/{android,ios}/read_diagnostics.py
(iOS --after-user-test). SameDocker18801healthy/TLScapabilities200;0authbusiness
RPC/servermutations; produntouched. OwnregenerablecachesAndroid1315369537B+
iOS934458862B removed, artifacts/source/backupsheld. Narrowanalyze0errors0warn.
Nativeperf/cloudPENDINGuser; firstopenbothwait20s/noinvite/manualSyncyet.
No historical timestamp fabricated onfirstupgrade; afterfirstgenuinesuccess
nextrestartcanrestorehistory. Docs UX_FOLLOWUP_2026_10_27.md lastsection/evidence.

27. oktober — **Povabila in zgodovina oblačka: lokalno57novih+1prilagojenPASS**.
User naroči pohitriSend/Accept+cloud, localfirst, preserveguards/data/prod.
Sol6.1high send+accept+cloud, rootreview+neodvisnisourcereview. Sendfreshbounded
operacije entry/child/confirm/publication; signedwritesinvalidate/receiptsisti.
5newPASS; controlledrecipientproofseam6→4requests, NEcelotenrotation/nativeperf.
Acceptwizard+pendinglist prepareAcceptedScope samoverifiedtarget, potemselect+
nonawaitedexistingcoordinator. Contentcheckpoint+authority5s/current/session/
restorefence/epoch/lease/cursororigin+finance/markerCAS; drafts/outboxretained,
noaccountcursorack/nofullsuccess/nofinancecomplete.31newPASS SQL/cryptohelper/
UIseams, NEcelotenHTTPsignatureE2E. RootmaterializationraceRED1→PASS2; stage
statebeforepages (100/page), target-sizedmemory. MainfixturecompileFAIL1,
routingFAIL2(11PASS), PASS3(12):11newPASSunnecessarilyrepeated, explicitdeviation
recorded. PendingUIfixtureFAIL1→PASS2; nofourthrun/oldbusinessreruns.
CloudseparatepreviousSuccessfulSyncAt persistedexactpartition+device; neutral
historytick/label/time, freshgreenonlycurrent.21new+1adaptedPASS; faultfixture
FAIL1/2→PASS3. Optionalhistorycannotfailsync/noHTTP/schema change. Firstupgrade
nohistoryuntilnextsuccess. Combined25Dartanalyze0errors0warnings27oldinfos.
Docs UX_FOLLOWUP_2026_10_27.md finalsection; evidence invitation-speed-20261027,
sync-cloud-history-20261027, accepted-scope-20261027-result.json. NoGUI/build/
install/server/device/prodactions. Phones36783e2/servercd80678 unchanged.
Nativefullsend/acceptlatency remainsUNMEASURED; nextinstallonlywhenuserasks.

27. oktober — **Logo popravek 36783e2 nameščen na obe QA, čaka uporabnikov zagon**.
10newlocalPASS (6bootstrapPASS1+4shellPASS2fixture), narrowanalyze0issues.
Commitpush36783e2143d0db31c941bb6eca987ccc2302aa29 remoteverified.
Android1build32.09s1install0launch,20files128172956B parity/sameUIDsignCA/native;
APK3d79c1b3…daa008a0. iOS1archive88.16s1install0launch,4vault10285446B parity,
AOT9299b5ba…a8014fc2, samecertprofileKeychainCA/native. Originalsunchanged.
Root636/647producthash verified; no serverchange (18801stayscd80678)/prodaction.
Freshreaders build/qa/mobile-startup-logo-20261027/{android,ios}/read_diagnostics.py
(iOS --after-user-test), tags android-startup-logo-20261027-r1 / ios-startup-logo-20261027-r1.
Owncaches1315217657+934495067Bcleaned; sourceartifactsbackupretained.
Nextuseropenapps observe logo→lastspacePulse, real recovery/error still gated;
no runtimePASS claimed. docs/UX_FOLLOWUP_2026_10_27.md updated.

27. oktober — **Logo do lokalne baze/izbire, nato zadnji Utrip; lokalno10PASS**.
User naroči implement+localtest+obeQAinstall. Root bootstrap unknowninitial
busy/statusnull/errornull→JivieStartupLogo; realsetup/recovery/cleanup/error
unchanged, child never before canOpen. Sol6.1high shell initial-only gate on
organizer/localSpaces/collaboration localreads, no isSyncing/HTTPwait; initial
Pulse unchanged, existing links/errors remain. Root verifies init+pushrestore
onlylocal; backgroundcoordinator unchanged.6newbootstrapPASS1;4newshellPASS2
(firstfixture animatedsync pumpAndSettle + invitationtimer, no guardfailure).
No oldPASSrerun or data/schema/protocolchange. Builds/install next distinct
build/qa/mobile-startup-logo-20261027; docs UX_FOLLOWUP updated.

27. oktober — **Obe Jivie Test + lokalni strežnik posodobljeni na cd80678**.
User oba telefona priklopljena pripravljena; Sol6.1/high Android+iOS, root
server/review. Vsak1build1install0launch, isti QA package/sign/Keychain/CA/native.
Android20files128038724B whole noncache parity; iOS4vault10285446B parity.
OriginalPlay APK/meta in iOSprodmeta unchanged. APKbcdb3b1f…8021ef;
iOSAOT58042f6f…58d0db5. Root635/646sourcehash unchanged. Server18801 šestPHP
sourcefiles exactHEAD; coldbackup,225tables+DDL+schema23 exact; sameSID/TLSkeys,
HTTPS capabilities200 recipientSearchtrue,0authbusinessRPC,othercontainerssame.
Fresh diagnostics android-ux-20261027-r1 / ios-ux-update-20261027-r1;
readers build/qa/mobile-ux-update-20261027/{android,ios}/read_diagnostics.py
(iOS --after-user-test). Ownregenerablecaches Android1315201733+iOS934484034B
removed; artifacts/source/backupsheld. No launch/CRUD/PASSrepeat/proddeploy.
Runtime pendinguser; next Samsungopenwait20s then targetednewUX. Fullhandoff
 docs/UX_FOLLOWUP_2026_10_27.md and evidence samefolder. Productcd80678 pushed;
this installation ledger only, no productchange.

27. oktober — **Zbrani UX popravki lokalno, telefoni še nespremenjeni**.
User dovoli vse zbrane ugotovitve razen vrta, Mac zaklenjen. Sol6.1/high
navigation/search/status+draft, root finance defaults/integration/review.
Konkreten izbrani parent je create target (Vsi še chooser); task cost dropdown
predizbere own/parent unique valid account, manual/currency/old cost preserved.
Shopping DETAIL samo list menu+sync, scope actions ostanejo overview/settings;
calendar/grid toggle; task preview→explicitEdit enotno. recipients.search
capability+2–64chars/350ms/10results/authmanager/quota/minimal labels, noemail,
selected accountId checked plain+crypto+immutable draft; oldserver exactfallback.
Sync check times ločeni od transfer; unchanged cheap evidence clone z istimi
projection refs, bounded SQL, brez fullrefresh/HTTP dodatkov. Shared task draft
threeway review, explicit conflicts, samecost atomic; timer/priorposted latest;
stale/access/delete preserve draft+no baseadvance. Standalone finance/table
merge NI uveden.64 aktualnih Dart kontrol PASS (63novih+1adapted),18PHPassertions
PASS (freshmemorySQLite realdispatcher/networknone Docker, NEHTTP/cryptoE2E).
1draft newer-update STOP3: fixture substring2matches; predtem removal/0accept/
draft preservationPASS, reopenlatest afterassert UNVERIFIED. Finder corrected,
NO4thrun. Original vs current menu2oldPASS superseded, excludedfrom64.
Fullanalyze20errors2warnings in unchanged oldfakes/diagnostictemplate; targeted
lib+changedtests0errors0warnings511infos. Logs+attempts build/qa/*20261027;
trajno docs/UX_FOLLOWUP_2026_10_27.md. Finance~5s useraccepted; gardenout.
Startupflicker sourcereview no newproven cause; no gate weakened. NoGUI/phone/
install/prod/existingQA mutation. Search needs testserver+app update onreturn.
User data/keys/drafts/protocol guards retained; no oldPASS reruns withoutchange.

26. oktober — **Točen Samsung inbox finance_blocked popravek, lokalni RED→4PASS**.
Native enklik na ad06e36 ujel notification_actions157: inbox18/parentMobileE2EE,
finance_blocked1, scopevalid; read-only policygrantwrite/rev2/snapshotcomplete.
User naroči lokalni popravek, S25odklopi, namestitev PO vrnitvi. MarkInboxRead
ne zamenjuje writequeue finance_blocked z read permission; scope/session/
canRead/atomic/immutable guards isti. PredfixexactSQLFAILnaisti157, pofix4PASS
write/read z blockedfinancequeue+payload+flags nespremenjeni, dejanskafinance/
scopedenial še vedno zavrne celotno skupino. Analysis0issues. BrezoldPASSrerun/
native/build/install/server/prod. Obe napravi še ad06e36. Docs zadnja2sklopa
COORDINATOR_OPTIMIZATION_2026_10_26.md; evidence inbox-write-block-repair-20261026.

26. oktober — **Finance access recovery + inbox readiness, 6 novih lokalnih PASS**.
User ima legitimne finance pravice; finance se pojavijo po Dostop do financ,
markallread vrne lažni finance_forbidden. Lokalno potrjena obnovljeni scope+
stara finance denial+unchanged cursor vrzel. Verified access review zapiše
partition-bound finance review debt; isti koordinator ciljno policy/pull,
uspeh/freshdeny consume, failure retain; no new timer/auto-grant/fullcontent.
Inbox receipt ne zahteva finance_complete, ohrani scope/session/canRead/
finance_blocked/atomicgroup/immutable signed command. Blocked intents isti.
6novih SQL/synthetictransport PASS; fixturecursorFAIL→PASS2, resilience
missingimportFAIL→PASS2; brezPASSrerun, breznative/HTTP/build/install/prod.
Docs COORDINATOR_OPTIMIZATION_2026_10_26.md zadnji sklop; evidence
build/qa/finance-inbox-observation-20261026/. Mobilni novi ugotovitvi še
čakata posodobitev in ciljno potrditev. To ni dokaz prvotne Samsung throwvrstice.

26. oktober — **Preveri vse dostope: startup+manual, lokalni ciljni testi PASS**.
User potrdi coldstartbackground review in globalni gumb; telefon odklopi,
telefonov/prod se ne dotikaj. Nova collaboration_access_review: coordinator
onceperepoch+manualsingleflight, fresh existing verified scopes.list/group,
lease+transaction+epoch guard, parentsfirst apply, 30s unchanged ostane cheap.
Stari revoked samo ob verifiedcurrent+compatible+nondeleted+sequenceguard;
missing/pending ni revoke. E2EE projection prej spreadlocal ohranil revoked;
po veljavni glavi ga odstrani, pending/deletion ostaneta varovana.
Queues/drafts/keys/receipts ohranjeni; blocked outbox se NE auto-resubmit.
Account+space settings gumb dostopen brezvidnihprostorov, busy/result/sessionguard.
15novih+2prilagojenihkontrol PASS; fixtureFAIL in max3 ledger v
 docs/COORDINATOR_OPTIMIZATION_2026_10_26.md, build/qa/access-review-20261026/.
Samo headlessSQL/widget/projection/routerseams, ne nov native/realHTTPsigtest.
14scope en logični list ni1HTTPobljuba. Samsung stari parent/Preg1 še NE
obnovljen na napravi; naslednje install in uporabnikov coldstart+pregled.

26. oktober — **Koordinator:6implementacijskihsklopov,40novihkontrolPASS**.
User naroči isti postopni test→commit→push princip. P1 a82b01b ciljni
canonical documentbatch+queryorigin brezselfread; P5a ab3ab03 drugi inbox
samo po commandattempt; P5b 6eaa8b9 additive notification config hint,
oldcursor/oldclientfallback; P7 7d8a18d vrnjen status poemailconfirm;
P4a 9abd131 inflightfinancechoices key(epoch/scope/mode/financegeneration/
authoritygeneration), brezTTL; P3 d6ba7ba knownnonfinancialrecord opening
uporabi syncNow/account.changes namesto dodatnegascopes.list preflighta.
Vsakcommitpushremoteverified.40različnihnovihkontrol (32Dart/8PHPassertions),
fixtureFAILi/poskusi dokumentirani, brezPASSrerun. FinalchangedDartanalyze
0errors0warnings25starihinfo; diffcheckPASS. PHPdisposableDocker networknone/
read-only/tmpfs memorySQL; neHTTP/crypto/nativebenchmark. NiGUI/build/install/
deploy/phone/prod/QAdatachange. docs/COORDINATOR_OPTIMIZATION_2026_10_26.md
jeaktualniledger; MODULE_SYNC_AUDIT zgodovinskiosnutek. P2download/P6members-
invitations šeODPRTO; P4completedresultreuse neizveden; P8najprejmeritev.
Podpisi/receipts/ključi/DBschema/osnutki/legacyfallback ohranjeni.

26. oktober — **Koordinator P1: ciljni dokumentni signali;5novihPASS**.
User naroči postopne optimizacije+lokalne teste+commit/push vsakegasklopa.
P1 typed canonical table/attachment targetbatch poSQLcommitu; broadlegacy
fallback, nestedrollback, partitionguard. Queryorigin skipa samo lastni
readsignal; independent coordinator commit še sproži refresh. UI tablelist/
detailID/attachmenttarget pravilno vezani. Ni permissioncache/protocolchange.
5novihheadlessPASS1 (3gateway/1SQL/1widget), sintetičnitransport neHTTP/native.
Dokument docs/COORDINATOR_OPTIMIZATION_2026_10_26.md; P2–P7odprto/P8meritev.
Telefoni/QA/prod/podatki nedotaknjeni. BrezponavljanjaPASS.

26. oktober — **Postopno čiščenje dead code;16odstranitev, C10STOP3**.
User izrecno naroči brisanje+headless/backend kontrola in commit/push vsakega
posameznega dela. Modulni audit predhodno shranjen ed2326d. Odstranjeni U1–U5,
C1–C9,S1–S2 v13produktnihsklopih (C4/C5 router in C6/C7/C8 access vsak ensklop).
Vsak preverjen pred commit/push; natančni izidi in omejitve v
 docs/DEAD_CODE_CLEANUP_2026_10_26.md, git zgodovina daje reverttočke.
UItesti preneseni na ContactIdentityVerificationPage/InboxPreferences/
OrganizerUtripOverview/assessStartupReview/SharedContentActionsMenu.
PHPzačasni Docker networknone/read-onlysource/tmpfsfreshSQLite, brezportov;
večina realdispatcher+sodium, posebej označeni memorySQLseams/vectors.
Dartheadless, finalanalyze lib+changedtests0errors0warnings510infos.
C10resumeAllizbris RAZVELJAVLJEN: starfake manjkajoauthorityReuse/wrappers/
transport, poskus1 7PASS28FAIL, poskus2samo28FAIL, poskus3 14PASS14FAIL;
brez4teka. Originalhelper+test obnovljenaexactHEAD, patchdokaz ohranjen.
C11/S3 javni/compat kandidati inS4/S5nedosegljivivarovali ohranjeni.
Noben productguard oslabljen; keys/tables/pending/receipts/legacyformati isti.
TestfixtureS2 crypto-configFAIL→PASS2; U2backendverifiedemail/consentsetup
FAIL→PASS2; U3UIAsyncLoadingfixtureFAIL→PASS2. Nobenfailureprikrit.
Telefoni/obstoječeQA/produkcija nedotaknjeni. Ni novegaGUI/build/install/
HTTPtesta ali celotneregresije. Naslednjič neponavljajPASSbrezrazloga;
C10popravi testnimodel ločeno predodstranitvijo; druge4najdbe presodi ločeno.

26. oktober — **Popis21modulov + izvorni audit koordinatorja; brez implementacije**.
User naroči najprej popis vseh modulov, nato modulni pregled s podagenti.
Popis M01–M21+X01 shranjen pred delegacijo;3GPT6.1Sol/high content/data/account,
root X01 + preverjanje konkretnih poti. docs/MODULE_SYNC_AUDIT_2026_10_26.md
vsebuje matriko vsakega modula in prioriteteP1–P8. Baselinecfb10fc/product65373c0.
Loči networkqueue, account.changes selection in verifiedauthorityreuse:
navadniCRUD→outbox→koordinator30s/localsave/resume; nochange vrne brezfullsync.
Ni privateHTTPpoll vsakega poslovnegamodula, vendar NI vse change-gated.
P1 scopedocumentevents breztargeta + conditional ownread→trailingread;
P2 chunkdownload ponavlja contentpull, blobplaintextcache že obstaja (NE
celotennetworkdownloadvsakkos); P3 aggregate/preview odprtja freshprepare;
P4 financechoices mount/editor/taskcost ločenepoti; P5 inbox→commands→inbox
šeob0commands in vseconfigscope obcombinedinboxhint; P6 members/pending
mount/resume/summary freshreads; P7 emailconfirm dvojniaccountStatus;
P8 lokalscopeSQL/garden/ideas fanout (NEHTTP). Tableviewer lease samoREAD,
Editacquire/25srenew ostaneta; sekundniprojectiontimers nisoHTTP.
Namenskeauth/invite/recovery/migration/moderation/backup-resume kontrole,
exactrequests/receipts/policy/identity/ACL/drafts ohraniti. Izvornepotiniso
novifizičniHTTPcount/latencameritev/dokazneskončnezanke. Samodokumentacija,
brezproductedit/test/analyze/build/GUI/HTTP/Docker/phone/prod; nobenPASSrerun.
Delovniporočili+account v build/qa/module-sync-audit-20261026 (ignorirano),
ključnedokaznereference trajno v mainreportu. Naslednje izboljšave šele po
uporabnikovem naročilu, ozko in po prioritetah, ne nov celoten testni krog.

26. oktober — **Commit/push pred statičnim dead-code pregledom; brez čiščenja kode**.
User naroči najprej commit/push aplikacije+strežnika, nato pregled ob zaklenjenem
Macu; dodatno izrecno zahteva dokumentiranje. Celoten dotedanji razvoj79datotek
commit65373c0, origin/main exact hash potrjen. Strežnik že v1694c42 v istemrepo,
ni umetne nove strežniške spremembe. Sol6.1high UI/core/server, rootanaliza+
preverjanje. docs/DEAD_CODE_REVIEW_2026_10_26.md: 5UI+11core+5server ugotovitev,
stopnje gotovosti/aktivne alternative/testne pasti/compat meje. Dart analyze lib
0errors0warnings513infos, brez unused/dead diagnoz; graf564Dart/555mainreachable,
9orphanov(3UI,1v2parity,5compat/test-only). UI3orphanfile+2testonlydecl; core
operationEntries/oldchoice subgraph/wrappers; PHP2private+1publichelper,2dead
inline-deleteguardbranches (ne slepo odstraniti, drugi guardi ostanejo).
_syncNow še LIVE prekcoordinatorja; v1/migracije/coldrestore/framework/native
entrypoints ohraniti. Noben productedit/delete/test/build/GUI/Docker/phone/prod
poseg. Pregled ni dokaz popolne odsotnosti deadcode ali izboljšanja hitrosti.
Pred čiščenjem prenesi koristne teste iz opuščenih poti na dejanske vstopne točke.
Dokazi build/qa/dead-code-audit-20261026 (ignorirano); produkcijakoda ostane65373c0.

25. oktober — **Dejanski Mac r13: pravice/osnutek/predogled PASS**.
User »Ok, stestiri mac verzije«; Sol6.1high env+neodvisnipregled, rootGUI.
Isti MacSyncA/B1build+1installvsak, isti18821/identitete/CA/Keychain/podatki;
627produktnihinputsfrozen. NoviQA-AUTHORITY-25-1: AcreateassignedB, Bunsaved
osnutek, Aunassign+Save1; Bautoarrive opozorilo+ohranjentekst+lokalnotipkanje,
Savevizualnosiv. Arhiviran sintetični draft, natoCancel/freshrowREADONLYpreview
brezEditTask. Taskassignmentpolicy1, NI membershiprevoke alitable drafttest.
Prvotni avtomatiziraniviewerfixtureSTOP3ostane; noviGUIuserauthorizedPASS.
UXodprto: newerversionnoticešepravi»whenyousave«obdisabledSave; brezcodefix.
StaraQA-TABLE-ACCESS-25-1samo2readopenzameritevpravic, rev3/DRUGI-25isti,
brezCRUD/invite/accept/grant/Saveponovitev. 322physicalHTTPall200/peak111v60s,
0nativeerrors/0limits; A/Bfinalerrornull/unresolvedfalse. Tablewindow35/19HTTP,
oba0authority.snapshot/headGet/directory.status +nativeproofhits; ostalifresh
content/lifecycle/inventory/read/lease ostanejo. Različniokni, NE%proti669.
5scopes/7members/5heads beforeafterhashbe078…ecf912isti, sole newtaskrev2,
2batch200only. storeevictni accessrevoke(counterincludesadmissionreplace).
ObeappnormalQuit17:18:08UTC, procesi0; capturestopped. Telefoni/mobile18801/
produkcija/originalinedotaknjeni. TCCvaultbyteparityUNVERIFIED brezobvoda.
Dokazi build/qa/mac-authority-reuse-20261025, docs/E2EE_MOBILE_SESSION_2026_10_24.md
novuvod. NeponavljajPASS. Produktnakoda/biznisstrežniškakodanespremenjena.

25. oktober — **Optimizacija pravic izvedena; lokalno 39 PASS, 1 UI STOP3**.
Sol6.1/high podagenti, root in neodvisni izvorni pregled. Account-owned omejena
pomnilniška hramba natančnih dokaznih odgovorov; vsak porabnik znova preveri
podpise/sidrišča. account.changes razveljavi prizadeto drevo; account/reset/
session/background razveljavi celoto. Generacijski CAS velja tudi za kratki
snapshot/operation/finance lease, zato star paket ne dobi nove veljavnosti.
Sveža dostava, pending/frozen/deleted meje, podpisane zahteve in receipts ostanejo.
Povabilni acceptedAccountIds so sveži prikazni metapodatki, mimo te hrambe.
15 coordinator + 10 coreunit + 1 signedHTTP + 6 spreadsheetUI + 7 taskUI PASS.
HTTP prvi tek: ista hladna kopija/dva prostora/trije fresh access porabniki,
21→6 transportnih klicev, moduli7/7/7→6/0/0, enake6 podpisane glave/role/arm.
Ni meritev celotne aplikacije/fizičnih retryjev/mobilne hitrosti. Strežnik59777
spet ustavljen; izvirni seed+ključi hash isti; samo zasebni kopiji lokalno.
Spreadsheet izguba pravic ohrani trajni lokalni osnutek in delo, tudi po ozadju;
task samo že odprti prej dovoljeni obrazec, brez nove trajne hrambe. SharedSave/
Delete/Timer/finance dispatch blokirani; exact identity/epoch meje ostanejo.
Task začetni viewer UI STOP3 zaradi fixture AsyncLoading; vir fixture popravljen,
brez4.teka. Ne trdi PASS. Spreadsheet lifecycle PASS3 po2fixtureFAIL, druge
uspešne kontrole niso ponovljene. Ena stara taskspec namerno zamenjana z novim
dogovorom in preverjena, ne puščaj zastarelega pričakovanja zapiranja.
Analize0errors/0warnings (styleinfos so, tudi novi); final independentreviewPASS.
Telefoni/produkcija/mobile18801/MacGUI0; brez novih build/install/commit/push.
Drugi Docker state isti; imagecomparison UNVERIFIED po3format poskusih, brez
trditve o dejanski spremembi slik. Dokazi build/qa/authority-change-driven-20261025/;
docs/E2EE_MOBILE_SESSION_2026_10_24.md uvodni razdelek. Ne ponavljaj PASS.

25. oktober — **NAROČENA optimizacija pravic prek koordinatorja**.
User potrdi ponovno uporabo zadnje preverjene avtoritete in osveževanje ob
account.changes/access spremembah, namesto ponavljanja pri vsakem modulu.
Sprememba pravic ne sme prekiniti odprtega urejevalnika; uporabnik lahko
dokonča osnutek. Strežnik še vedno preveri dejanski zapis: zavrnitev ni uspešen
skupni Save, osnutek ostane lokalen. Ne uvajaj grace dovoljenja za odvzete zapise.
Sol6.1/high core+coordinator+neodvisni pregled, root orkestrira/pregleda.
Ohrani podpise/pins/ključe/receipts/immutable pending zahteve in obstoječe podatke.
Lokalno preverjanje, brez telefonov/produkcije/mobile18801; starih PASS ne
ponavljaj, največ3poskusi failingcase. Meri dejanske zahteve; 0x429 ni dokaz
učinkovitosti. Ne ponovi QA-TABLE-ACCESS-25-1 CRUD/povabila/granta.

25. oktober — **OBA POPRAVKA + dejanski Mac tabelni scenarij PASS**.
Userfixoboje; Sol6.1high implementation+independentreview, rootGUI/code.
Localdocumentcontextinvalid→document_context_changed/stalehandle, NOACLmutate/
NOdraftcache/receiptpurge; genuineAPIscopedenialstillblocks. NeutralSL/ENcopy.
6newregressionsPASS; baselineFAILretained; nooldPASSrerun. Oldblockedscopesnot
blindlyunblocked; existingexplicitfreshauthorityrecoveryrequired.
Requestfix: currentHead/currentMemberDirectory proofsubtreewithVerifiedOperation;
original5s/pins/identity/lifecycle/freshdelivery intact. Migrationpublicationguard
BEFOREwrapper (reviewfix). capabilities+resolvePreauthorization are readallowlist,
notmutationbarriers. 5newPASS; headtotal4→3 inclcap/snapshot, sparse1→1.
3fixtureoraclesFAILattempt1→filteredPASS2; onenewPASSrerunafterrelevantguardchange.
No globalresponsecache/serverlimitincrease. Analyses0errors0warnings/existinginfos.
SameMacSyncA/B r12 onebuild/install/launch each, sameID/CA/Keychain/nativecrypto;
vaultbyteparityUNVERIFIED/TCCnooverride. Same18821fixture/neworg/child/invite
preserved, norepeatsetup/invite/accept/grant. RootcreatesQA-TABLE-ACCESS-25-1,
A1PRVI-25 SaveFinish1→Saved; editDRUGI-25 SaveFinish1→Saved; Bseesrev3+DRUGI25;
AbackparentSpaceSettingsstillOwner/BMember/Accepted. ActualGUI1PASS.
669HTTP ALL200/0non200/0actual429; rolling60peak249(secondprecision).
Nativecreate616ms/acquire503,535ms/saveReturn691,747ms/localApply693,748ms,
notframebenchmark. Both0docerrors, finalsyncA4/B3 errornull/unresolvedfalse.
Aworkcap1024only; separateerror/request/UI intact. Accessbeforeafterexacthash
be078e18…ecf912 (5scopes7members5heads), oldsubsetunchanged.
BothnormalQuit/pgrepabsent; rootstopafterPASS, noCUAafterquit. Preservenewtable,
doNOTrepeatPASS. Old2026HTTPscenarioDIFFERENT no%claim. Phone/mobile18801/prod0.
Evidence build/qa/mac-table-access-fixes-20261025 + excessive-request-fix-20261025
and previousrepro/false-revocation-fix-result.json. Phonebuildsnotupdated.
ActualoriginalSamsungtriggerstillunverified; provenlocalcausefixed. No commit/push.

25. oktober — **NAROČEN POPRAVEK OBEH NAPAK: zahtevki in napačen odvzem**.
Latestuser izrecno »Preglej in popravi oboje« dovoljuje produktne popravke,
nove ciljne lokalne teste in nadaljevanje ISTEGA Mac scenarija. Prejšnji
no-productfix/no-further-test zapisi so zgodovina, ne trenutna prepoved.
Sol6.1/high implementation documentcontext + requestvolume, rootreview in
neodvisenreview. Preserve dirtywork/data/keys/receipts; mobile18801/phones/
production untouched. Neponavljaj uspešnihstarih testov ali setup/Send/accept
novega QA Table Access25; isti organizacija/podprojekt/članstvo za nadaljevanje.
Največ3poskusi posameznegafailingcase, nobenegaslepegaregrant/unblock.
Nevišajserverlimit/neugašajproofguard; ločicontextinvalidodgenuinerevoke.
Za že napačno blokirane zapise je potrebna preverjena avtoriteta.

25. oktober — **končni dnevnik Mac reprodukcije: dejanski 429 potrjeni**.
Žeobstoječi gateway+exporttails dofinalquit:2026HTTP=2022x200+3x429+1x403;
prejšnja545/407staomejenacapture, necelota. 429headGet/inventory/accountstatus,
status403invitation_invalid. directory.status488/headGet274/accountstatus174;
account.changes36. Opazovanrolling60max801(secondprecision), neprivatewindow.
0tablesops/UI: GUIreproNOTRUN, nePASS. Serverafter==table-before; začetni3scopes/
4members/3cryptoheads exactsubsetunchanged, addedorg+child+3memberships.
Bothappsclosed; no3rdcapture/relaunch. Preservefixturefornexttask.
Readonlyfinalanalysis inbuild/qa/mac-table-access-repro-20261025. Seamfalse
revocationPASSremainsvalid butSamsungtriggerUNVERIFIED; no productfixyet.

25. oktober — **Preg1: FALSE REVOCATION lokalno dokazano; Mac GUI STOP pri pripravi**.
User SamsungS25/Preg1/space sharedwithiPhone. Sol6.1high source+setup,
rootGUI/review. Newseam1PASS realDocumentContext+SQLite/synthetictransport:
save2successrev3 thenlocalvisiblefalse→localpermission_revoked→persistparent
revoked/blocked, childreadable; syntheticserverauthorityunchanged. NOTproof
actualSamsungtrigger/HTTP/E2EE/GUI. Productcodeunchanged, oldPASSnotrerun.
SameMacSyncA/B r11 updated1build1install each, sameIDs/CA/Keychain; vaultbyte
parityUNVERIFIED/TCCnobypass. Existingparenthousehold (priororgassumptionwrong),
newlocal18821 QA Table Access25 organization+QA Table Child25+ONEnewBinvite;
Bacceptonce→autonavigatePulse, AseesBmember/Accepted. NooriginalPreg1touch.
Twofinitecaptureshit400requests/60s duringfixture (545/407captured), NOtableGUI
create/saveyet. Stopnot429proof. BothnormalQuit/pgrepabsent; no3rdcapture.
CUAgetAXafterquitinadvertentlyrelaunched2ndruns, recorded, no businessactions;
finalthirdruns usedfreshdiagnosticexport. Nativeworkcap1024/errorseparate.
Continuationstatusinvitation_invalid403 notitselfrevokeproof. Phone/mobile18801/
produntouched. Preserveallnewfixture/evidence; don'trepeatSend/accept/create.
Nextseparate localcontextinvalid fromconfirmedrevoke, retainallauthguard;
actualSamsungtriggerstillunknown, fixnotyetimplemented. Sessiondoc latest.

25. oktober — **NAROČENA LOKALNA REPRODUKCIJA preglednice na dveh Mac instancah**.
Latestuser »Probi to ponardir lokalno na dveh instancah na macu« nadomesti
samo-beleženje samo za ta incident. Reuse isolatedSyncA/B + Docker18821,
currentproduct+QAfinitefirsterror diagnostics, preserveexistingdata/identities.
RootGUI; Sol6.1/high setup+sourceaudit. Phones/mobile18801/produntouched.
Scenario newsyntheticsharedtable create/save/edit/save, peerobserve; max3same
case, stopafterfirstcapturedfailure anddiagnose, nooldPASS/reinvite/regrant/
reset. No productfixauthorizedyet; QAinstrumentation/currentbuilds allowed.
Sourcecandidate documentContext localpermission_revoked can _blockScope exact
parent evenifvisibility/transientblocked, not yetruntimeproof. Capturelocalvs
API/crypto origin and membershipbeforeafter, don'tinferrealrevocationfromUI.

25. oktober — **NOV KRITIČEN REPORT: preglednica → prikaz preklicanega dostopa**.
User same sharedspace ustvari+shrani preglednico, uredi+shrani, nato app javi
»dostop preklican«; deljenprojektviden, celotenprostor ne. USERREPORTonly,
naprava/scope/table/time točnoše nepotrjeni; ni dokazrealrevoke/data loss/rootcause.
Prioritetapredrelease; ne zamenjajzprejšnjimifinanceperfPASS. Ohranisejo/data/
requests/logs; neponavljajSave/relogin/reinvite/regrant. Za poznejšodiagnozo
najprejobstoječilogi/točenaccount/scope/error, ločiparentvschild in truedenial
odmisclassifiedsyncfailure. TRENUTNO SAMO ZAPISUJ ostaja: docs+ta zapis,
ničcode/test/device/server. Sessiondoc zadnjikritičniodstavek.

25. oktober — **SAMO ZAPISUJ: uporabniški test in naslednji predlog deljenja**.
User odklopljenodkompa (NE dokazoffline) poroča uspešnoprenesene finančne
spremembe, a zelo počasi; trajanje/vzrokneizmerjena. Odprto actualfinanceperf,
prejšnjiunchangedprobePASS tega nezapre. Brezponovnegavnosa/starihPASS.
Želi naslednjonadgradnjo: poišči/izberi obstoječegauporabnikaISTEGAstrežnika,
ne le znanegasodelavca/ne poznavanjecelotnegausername. Navadnopovabilo+
izrecenprejemnikovsprejem/cryptoaccess ostaneta; searchnigrant. Predlogime/
usernamepartial, minimalnodisplay; emailprivacy/endpoint še nista preverjena.
Timinggledeobjave nedoločen, NE avtomatičnopostrelease. Izrecno brezizvedbe,
kode/testov/naprav/strežnikov/build/install; samo docs+ta zapis. Sessiondoc
razdelek »uporabnikov samostojni preizkus: počasne finance in iskanje prejemnikov«.

25. oktober — **začetna opozorila/finance pull popravek; obe QA posodobljeni, ciljni PASS**.
User scope first2+clearAddEvent; gardenpostrelease/calendar+broadernavdeferred.
Sol6.1/high agents/root+mutualreview. RetainedCopiesOnly strict completevault/
key/probe/DB/nolegacy-sensitiveprefs/scanfalse/residual>0 autoopens; noexclusions/
deletes; realcleanup/recovery/errors staygated. CompactKopije/Copies ribbon.
Explicitaccountcompletion watchesaccountSummarycounter, samepartition/device,
no duplicateFinishreturn read. Optionalreal/unknowncatalogdrift notice REMAINS.
Exactcurrentroot financialwitness canhydrateordinaryauthorproof onfinancepull;
head/epoch/access/capture/history/frozen/identity guards unchanged. 7newcorePASS,
8startupPASS,4labelPASS. Existinglabelalreadyimplemented; noeventproductedit.
Actualcoldbaseline pending reproducedlocally; 1newPASSofflineguardaccidental
repeat recorded, oldPASS0. Max3caseattempts; allanalysis0errors0warnings.
BothsameQA updated1build1install: Androidfcae2b47…83ee0/iOS5330bda7…ada972.
Android20noncachefiles122809748B/iOS4vaultfiles7664006B byteparity; sameIDs/
signing/CA/Keychain/nativecrypto, originalPlayAPKmetadata+iOSmetadataunchanged.
ROOTCUA1launch each: Samsung directgosp25/currentassessment; PersonalAddEvent
label→correctemptyform→Cancel→restoregosp25. NoSave/manualSync. gosp25button
absentbeforeafter: permissions unchanged, exactreadonlyreasonUNVERIFIED.
iPhone directMOBILE-PROJECT-1Utrip noContinue/recoverygate; AddEventlabelvisible;
retainedcopyribbon+optionalcatalogChangednotice remain, notautoacknowledged.
LatestAndroid14HTTP200/8unchanged245,107,83,108,71,124,74,80ms; iOS8HTTP200/
2unchanged62,79ms. No caughtfailures/fullsync; WARMstate NOTcoldfinanceperfproof.
Noexpense/saldo/garden/oldtransferrepeat, server/prod0changes. Cachecleanup
1299724940B Android+1190072320B iOS; packages/archive/dSYM/source/backupsheld.
iOSprep1scriptguardFAILbeforewrite→exacthunkfixPASS2,1actualbuild/install;
AndroidreaderwrongCLIargparserFAIL noaction→correctcall, noapptestfailure.
Evidence build/qa/startup-polish-20261025/{android,ios}/native-targeted-result.json;
local startup-warning-cleanup/startup-sync-duplicate/add-event-label-20261025.
Sourcehashesstable; docsupdated, no commit/push. Nextuserownphonewalkthrough.
Do not repeat thesePASS or claim allcatalogwarnings/fullcoldsyncoptimized.

25. oktober — **iPhone isti strošek in saldo native PASS; agent prevzame UI**.
User izrecno dovoli agentcontrol. DeviceHub CUA sameQA1launch/knownContinue1,
Finance MOBILE-PROJECT-1: existing test fin25/12.34EUR; Računiprostora→
Pregledračuna racunqa25 readonly987.66EUR, no incompletewarning, greencloud.
NoSave/newentry/manualSync/build/install/PASSrepeat/Samsung/prod/directserver.
2automaticcompletions code none/unresolvedfalse/retryfalse; selectedWork
13338ms+10554ms; nato6unchangedprobes61–148ms/~30s.563HTTPall200, NEperfclaim.
Caught2directory_proof_pending financeprojectionchoices1080/1347/2271 and
5crypto_record_policy_owner_pending baseline; latercompletions+balancePASS.
Not sameoldchildcoveragepath; don'tclaimzero warnings. KnownstartupContinue+
nonblockingprotectionbanner remain UXfollowup. Phoneleftreadonlyoverview.
Evidence mobile-balance-visibility-20261025/ios/native-test-result.json,
expense-visible.png,overview.png,diagnostic-read-20261025T124619386091Z.json.
SameexpensecrossphonecheckDONE, no repeat. Sessiondoc appended; codeunchanged.

25. oktober — **iPhone saldo r1 posodobljen; čaka uporabnikov pregled istega stroška**.
User naroči SAMEiPhoneQA update+diag, Samsung/produntouched/noPASSreruns.
Sol6.1/high iOSbuilder, rootidentity/source/artifactreview+devicebackup/install.
IPA41938d59…adc428/16862612B, AOT861dbfcb…13707,644inputs/27dirty/29QAoverlays;
crypto98fa917b…/finance03dd5c4e… root testedhashesexact.1archive70.095s,
analysis0errors0warnings46styleinfos. Samebundle .ios20261018/teamCXNM99632B/
profile50458f86…/cert7C313735…/Keychainservice/group/CA b9af…; strictdeep/sign
and sqlite3mc+sodium unsignedparityPASS. Profilevalid2027-10-18/cert2027-06-20.
RootnormalSIGTERM exactQA3164 once, stablefreshprivatebackup4vaultfiles7328134B,
1inplaceinstall/0launch; same4hashes beforeafter, phasecomplete; originaliOS
metadataunchanged. Containerpathchangedexpected; noKeychainread/reset/uninstall.
Freshnamespace jivie_qa_ios_balance_visibility_20261025_v1/tag
 ios-balance-visibility-20261025-r1, boundedr6diagnostic schema, directoryabsent.
Rootinitialmanifestguardcomparedroot/candidatedifferentfields; resolvedverified
both beforeanyinstall. No actualfailedinstall/rebuild/test. QAclosed.
3regenerablecachedirs1190178816B removed; archive/IPA/dSYMs/source/backupsheld.
Samsung/server/production0actions; noCRUD/manualSync/invite/PASSrepeat.
Reader: python3 build/qa/mobile-balance-visibility-20261025/ios/read_diagnostics.py
 --after-user-test (preparedNOTexecuted). NativeiOSbalance/syncUNVERIFIED.
NEXTuseropenJivieTest, knownContinueonlyifshown,wait20s→MOBILE-PROJECT-1 Finance;
inspectexisting12.34EUR, thenRačuniprostora→Pregledračuna expected987.66EUR.
No newentry/resave/Uskladi. Evidence final-bounded-summary.json inthatiosfolder.

25. oktober — **Samsung r6 saldo PASS; natančen cold-child vzrok odpravljen**.
User nadaljujvidnostsalda; Sol6.1/high causal/data+independent+Androidbuild,
rootnative/debugger/review/install. R5normalHistorycoveragefalse; breakpoint
childAuthoritycatch3784. Exactthrow directory_proof_pending1435→_verifyHead→
_currentHead→verifiedScopeDescriptor→coveragechild3744/auditancestortrue.
Childdescriptor je bil onlinefalse predonlinehead. Zdaj samochild online:true,
isti podpis/identity/parenttoken/topology/role/checkpoint/finalguards.
5newPASS+causalbaselineFAIL. Secondary cachedfalse unchanged-coordinator debt:
oneverifiedparentrecheck/stablesignature/epoch,max64,no30sloop;6newPASS+baseline.
2fixtureFAILheld,nooldPASSreruns;independentreviewsPASS,analysis0error0warning.
Debugger3captures: branchPASS,unnamedcatchreasonabsent,throw10pausebound
capturesexactchildsource (no terminalcatch in3rd). AllcleanupResume/None/0BP.
Firstcapture removal lostpauseIDs, dedicatedcleanup resumedexactownedpause.
R6APK50423761…c1d57,106385741B;1build1install-r1launchsameQA/signer/UID10292.
20noncachefiles122598218B exactbyteparity, freshprivatebackup; originalPlay
metadata/APKsame. FirstpreinstallrootguardcaughtknownQAoverlayhashdifference,
revieweddiagnostic-onlydiff;noinstalluntilreview. No reset/reinvite/newexpense.
NATIVEaccountoverview racunqa25 PASS: saldo987.66=1000−12.34, warningabsent,
selectedaccount/readOnly. Existingexpensepreserved,0Save/manualSync.
Initialautomaticselectedparentwork8181ms→completionnone/unresolvedfalse/retryfalse;
sinceDiagStart10387ms. Next30scheckunchanged258ms/no fullsync.206HTTP200,
1knowncaughtdeferred crypto_record_policy_existing_scope_upgrade_pending,
notterminal; don'tclaim0exceptions/instantfullsync/peerproof. Activity1179ms.
Evidence build/qa/mobile-balance-visibility-20261025/android/native-test-result.json;
local parent-finance-{coverage-continuation,child-authority}-20261025.
614regenerablecachefiles1299708851B removed;APK/source/keys/backupsheld.
PhoneleftPregledračuna/saldovisible. Production/backend/iPhone untouched.
Nextusercontinuestests; do NOTrepeatthisPASS oroldCRUD/transfers. No commit/push.

25. oktober — **Samsung r5 nameščen: pregled računa PASS, saldo FAIL; konkreten gate zajet**.
User update+agenttest+speed+10mintimeout. Sol6.1/high build,rootreview/install/UI.
Timeout že600000ms, potrjen/setenako;1tapHomeblank natoQAUI.1build18.4s/1install-r,
APK96127c74…fb13e,106382989B,sameQA/sign/UID10292/dataDir/native.so/TLS/vault.
20noncachefiles122529482B byteparity/coldbackup, originalPlaymeta/APKhash isti.
Root1launch Activity1125ms; newnamespace jivie_qa_mobile_parent_finance_20261025_v6
/tagandroid-parent-finance-20261025-r5. NewUI Računiprostora→PregledračunaPASS,
racunqa25 selected/readOnly, existingtestfin25/12.34EUR visible, editločen.
Parentincompletewarning remains/saldoFAIL; noSave/manualsync/newexpense/batch.
11:51:56–11:56:59UTC65HTTPall200/0caughtfailure/0fullsynccompletion;10probes
unchanged. Steady9checks66–331ms/median108ms; startupcheck1285ms inclqueue;
notcomparableto13.178sdelivery, nofullsynclatencyclaim. UIcaptureupper~1.13s
includes800mswait/screencap, notexactframelatency. UI navigation detour recorded.
ReadonlyVM newr5attempt1 getClassList2MiBbound(aftergetVMsuccess), secondonly
classlistcap16MiB→36RPCPASS; noeval/invoke/SQL/recordpayload/key. r4STOP3held.
ACTUALgate: all3 financeSnapshotComplete=true/seq1,4,2/lifecyclevalid/write;
parentpolicy organizationFinanceComplete=false, requiredIDs[]/seq{}. Mounted
parentcashAvailablefalse. NOTmissingchildsnapshot; underlying signedcoverage
false-return stillUNBOUND. No furtherretry/rebuild. Native UI passed don'trepeat.
Evidence build/qa/mobile-parent-finance-update-20261025/android/native-test-result.json
and native-gate-r5-http-state2.json. Readerread_diagnostics.py.644regenerable
cachefiles1316208313B removed; artifacts/source/backups/keysheld. Homepersonal
screenshotdeleted asunneeded. Phoneleft readonlyaccountoverview. Backend/prod/
iPhoneunmodified. NEXTlocal signedorganizationcoverage diagnosis from thisgate,
not newexpense/manualsync/blindbuild orrepeat27localPASS. No commit/push.

25. oktober — **Parent finance + pregled računa: lokalni popravki PASS; native še odprt**.
User naroči nepopolnost/skritsaldo/navigation; Sol6.1/high 2implementaciji+
neodvisnireviewer/rootreview. LokalniSQLite baseline potrdi missingunchanged
sibling po selectivechild+parent; drugbaseline unchangedcursor preskočidebt.
_syncFinance doda samo missing/behind/stalesidecar child dependencies predparent,
normalfreshguards/crypto ostanejo. Isti koordinator predunchanged zazna konkreten
lokalnidebt; once/stablesignature/parent/epoch,max64, no clocks/topologyfalseonly
trigger. Explicitmanual lahkoretry, auto30s neloopa. 14novihPASS+1fullreset
characterization;2realbaselineFAIL/4fixtureFAIL,noPASSrerun. UI Računiprostora→
Pregledračuna je readOnly/selectedaccount/sameidentity+accessgated, editločen;
5novihPASS. Sidecar complete=false prejbrisalcash+freshproof; zdajohranifacts/
intents, invalidirafreshproof+scopedsequencefloor, notifyaftercommit/pending;
oldtrue<floor denied, full>=floor clears, legacyabsentfieldunchanged.8novihPASS,
2realbaselineFAIL+1fixtureFAIL/max2failcase/noPASSrerun. Skupaj27meaningfulPASS
+1characterization; sourceanalysis0error0warning(10oldstyleinfoscore),UI/sidecar0.
Root16/16hashes+diffcheckPASS, independentreviewPASS. NativeVMSTOP3timeouts,
no state retrieved/no4th; SAME SAMSUNG BALANCE/EXACTGATE STILL UNCONFIRMED.
No build/install/UIbusiness/server/prod/commit/push. Existingrecordsheld.
Evidence build/qa/{parent-finance-fix-20261025,finance-account-overview-20261025,
finance-linked-payment-completeness-20261025}/local-results or data-local-results;
root-final-review.json inparentfolder. Docs/E2EE_MOBILE_SESSION_2026_10_24.md.
NEXTsameQAupdate after userrequest, inspect SAMEparentaccount/racunqa25 and
existingtestfin25 withoutnewexpense/save/repeattransfer. Previous13sperfOPEN.

25. oktober — **Samsung navigacija dovoljena; parent strošek viden, saldo OPEN**.
User izrecno dovoli rootpotipke za pregled. ADBinput deluje: Cancelaccounteditor
(noSave),Closeaccounts,selector,parentMobileE2EE20261018,2scroll;6UIactions,
0save/delete/manualsync. AccounteditoropeningBalance1000EUR. ParentFinance
warning »Pregled projektnih financ še ni popoln… po uskladitvi vseh dovoljenih
projektov«, greencloud; racunqa25 showscurrencyonly, saldo hidden. Allfilters,
1visibleexpense actualtitle »test fin 25«(usertestlabelTEST-FINANCE-25),12.34EUR,
Knjiženo,MOBILE-PROJECT-1,racunqa25,MobileASynthetic; totalexpense12.34.
GUIparentexpensePASS, noSQLidentity/dedupe/peerproof; BALANCE NOTPASS. Newdiag
61HTTP200(inclbackground),0newfailure/0completion,30sprobesunchanged; warning
rootcauseNOTdiagnosed. No retry tests/sync/build/server/prod. Sameexpenseheld.
Evidence mobile-finance-update-20261025/android/parent-finance-read-review.json.
NEXTtargetparentaggregatecompleteness, no expense reentry/repeatPASS.

25. oktober — **Samsung r4 finančni continuation native PASS; hitrost odprta**.
User odpre/wait/noSave/noManual; root screenFinancegreen/expense12.34EUR,
no bubblevisible. Completion11:17:09.250UTC none/unresolvedfalse/retryfalse;
0finance/innerprojectionfailure,0records.batch; retainedreceiptreads8.
Knownpolicyexisting_scope_upgrade_pending caughtdefer ni terminalnapaka.
SelectedWork→completion13178ms,firstrecorded→completion15362ms;
238HTTP200 skozi completion,287celcapture21s inclstartup/nav; ne oneexpensebenchmark.
User>10s potrjeno, performance OPEN; neopravičuj vsega kotnujnaenkripcija.
Nobennovvnos/noagentUI/sync; no peer/balance/exactplaintextbinding read.
Evidence mobile-finance-update-20261025/android/finance-native-resume-result.json.
NeponavljajPASS. NEXTreadonlyparentaccountracunqa25 pregled istegastroška/salda.

25. oktober — **Samsung QA r4 financefix nameščen; čaka user nadaljevanje istega stroška**.
User izrecno sameQAupdate/preservedata/diag. Sol6.1/highbuild+independentdiag
review,rootinstall.1build1install-r APK6a6a2f9a…46685,106374901B; istiQApackage
/sign/UID10292/dataDir/native.so/TLS/Keystore namespace.631frozen/23dirtyproduct/
28QAoverlays, testedchoicesef06852f…c0636exact;analysis0error0warning46styleinfos.
Newdiag3innerprojectioncatches;1newobserverPASS/parser4accept2reject; failures
finitecodes+8sourceframes, no rawpayload/keys/URLs. Namespace
jivie_qa_mobile_finance_20261025_v5/tagandroid-finance-fix-20261025-r4.
Rootcoldbackup20noncachefiles122420834B; entireprofile+vault exactbyteparity.
OriginalPlayAPKhash/meta unchanged, iPhone/backend/prod0actions. QAforce-stopped
fromFinanceoverview(noeditor),0launch/UI/sync, freshdiagnosticdirabsent; QA CLOSED.
644regeneratedcachefiles1316103928B removed; source/APK/backups/keysheld.
Evidence/reader build/qa/mobile-finance-update-20261025/android/read_diagnostics.py;
root-final-verification.json/profile-preservation-evidence.json. NativefixNOTYETPASS.
NEXTuser openJivieTest wait20s→MOBILE-PROJECT-1Finance→cloudonly, noSave/no
newexpense/noUskladi; continue existingTEST-FINANCE-25. Inspectfreshdiag before
requesting manual action. Do notrepeat oldPASS.

25. oktober — **Finančni parent-account ACK: lokalni root/predecessor popravek PASS**.
User nadaljuj od financeFAIL; Sol6.1/high reprodukcija+neodvisnipregled/rootreview.
verifyFinancialRecord preskočil latestmanifest: openHistoryChain(root) začne
pri expectedRevision (rev-1), zato witnessrev1/rootrev1 primerja0<1 in vrže
CryptoProjectionPending; nato terminalack_projection_pending. Pravi lokalni
baselineFAIL, incoming rootframe zdaj posebejavtenticiran predancestorchain.
Exacthash/type/head/canonical/scope/selection/finance/identityguards ostanejo.
4noviPASS: root1projekcija+ACK, napačenhashdenial, older2→1, retainedapplied
signedrequest pending→manifestarrives→settled/ista signedbody/hash/1entry/
onlypull0batch. RealSQLite/Sodium/chain/pull/project/settlement, synthetic
account/headauthority+pulltransport; appliedoutboxseeded, neHTTP/nativeproof.
Ledger5invocations: fixturecompileFAIL, expectedbaselineFAIL, PASS1,
newguardsPASS1+2fixtureFAIL, filteredPASS2; max3/case, nobenstariPASSponovljen.
Finalnarrowanalysis0issues; zadnjeformat/braces/labelbrezponovitvePASS.
2sourcehashrootverified, independentreviewPASS. Evidence
build/qa/finance-parent-ack-fix-20261025/{local-results,root-review}.json.
Nativeinnerreason/revisions niso zajeti; mobilecause confirmation šePENDING.
Samsungr3/istiTEST-FINANCE-25/production/iPhone/server untouched;0build/install.
NEXTsameSamsungQAupdate preservingdata, usercontinues SAMEpendingexpense;
neustvari/ponavljajSave. Separate source-only relocation _historicalLinks249
root→chain.authority misuse recordedOPEN, ni financefix/runtimeproof.

25. oktober — **TEST-FINANCE-25 localsave PASS, finance sync FAIL**.
User1Save12,34EUR/racunqa25; formclosed/visible. Rootreadonlyscreenredcloud,
projectexpense12.34. Fresh10:54read: financeCaught crypto_business_ack_projection_pending
10:54:09.730/31.119UTC; completions3/4 crypto_reconciliation_required unresolvedtrue.
Exact boundary frozenr3 requireExactBusinessProjection4527 via3158/3118/2189;
missing/mismatchedfield NOTlogged. HTTP373all200 interval inclidle/nav; notproof
exactexpenseapplied. Policyexisting_scope_upgrade_pending separatelycaught,
notestablishedrootcause. No retry/duplicateentry/agentUI/sync/build/install.
NEXTlocal ACK/projection reproduction preserving sameexpense/signatures; no PASS
repeats. Evidence mobile-garden-update-20261025/android/finance-expense-failure-review.json.

25. oktober — **Finance račun qa25 viden; next novstrošek**.
RootscreenMOBILE-PROJECT-1Finance/green/racunqa25EURparentaccount/Addenabled.
No separateaccountsDialogobserved; don'tclaim routePASS or creationtime.
No duplicateaccount.131intervalHTTP200/0newfailure(inclbackground/nav),efficiency
notproven45dirstatus23headGet. NEXTuserTEST-FINANCE-25expense12,34EURexisting
racunqa25/1Savewait15/noManual. Evidence mobile-garden-update-20261025/android/
finance-existing-account-review.json.0agentUI/sync.

25. oktober — **Samsung r3 garden season/cultures native PASS**.
Userworks; readonlysave10:48:14.150→batch20016.037→completionnone/unresolvedfalse/
retryfalse18.549(4.399s).0caughtfailures. No repeatgarden. Root0UI/sync.
NEXTMOBILE-PROJECT-1→Finance→Računi prostora inspectlistonly, no duplicateaccount.
Evidence mobile-garden-update-20261025/android/garden-native-result.json.

25. oktober — **Samsung QA r3 gardenfix nameščen; usertest čaka**.
UserauthorizedsameQAupdate+diag/preservedata. Sol6.1/highbuild,rootinstall.
1build1install-r,APKf2dd86f8…39a77,sameQApackage/sign/UID10292/dataDir/native.so/
vault/TLS.631frozen/22dirtyproduct,localreview10hashsame;0errors0warnings.
Cold20noncachefiles122160970B exactbyteparity;originalPlay/prod/backend/iPhone
untouched. Userallowed discardfailedinmemorygarden draft, QA stoppedwithoutsave.
0agentlaunch/UI/sync;QA CLOSED. v4namespacejivie_qa_mobile_garden_20261025_v4,
tagandroid-garden-fix-20261025-r3; originalcatches+save/completion. NativeUNVERIFIED.
645regeneratedcachefiles1.316GBremoved,artifacts/keys/backupskept.
NEXTuser gosp25/vrtaqa25 scene→season/crop1Save/wait15s; no bedredraw/manualsync.
Evidence/reader build/qa/mobile-garden-update-20261025/android/read_diagnostics.py.

25. oktober — **Garden ownACK popravek lokalno PASS; še NI na Samsungu**.
Userlocalfix+Sol6.1/high2agents/rootreview. RealSQLite/SharedGardenStorage/repo
syncfixture reproducerev3→4samepayload ownACK; phoneexactvaluesunknown.
NarrowgardenACKpreserveslocalrevision only exactliveoperation/current/canonical
payload(canonicalkeyorder), ownaccount/partition,nextserverrev,nootherqueued;
onlysuccessfulpushcallpassesprovenance.11othercallsunchanged. AllCAS/identity/
author/delete-restoreguards intact.4newdataPASS +1UIcasePASS,dedicatedSL/EN
conflictcopy(retainsopeneditor,noimport/copytext).0errors0warnings,9oldinfos;
finalUIl10n0issues. Fullinvocationledger retainsfixturefails/baselinefail/copyrerun.
Root10sourcehashesmatch; independentreview. Evidence garden-season-save-fix-20261025.
No phone/Docker/prod/server/build/install/commit/push. NativeUNVERIFIED/Samsungr2.
NEXTupdate sameQA+userretest failedseason/culturepath; userallowsdiscardtestdraft.
Don'trepeatbedSave/task/lastspacePASS. NoallconcurrentACK/pullraceclaim.

25. oktober — **Uporabnik dovoli lokalni garden fix; phone draft ni treba ohraniti**.
User zahteva lokalno reprodukcijo bedsSave→sync→season/culturesSave in popravek,
s Sol6.1/high podagenti. Izrecno dovoli poznejšo ponovitev testnega osnutka na
Samsungu; prejšnja zahteva obveznega ohranjanja živega phoneeditorja preklicana.
Ta korak je lokalna koda/testi, ne namestitev; produkcija nedotaknjena.

25. oktober — **Vrt grede PASS; sezona/kulture FAIL exactlocalguard**.
UsergredeSavePASS, nextseason/culturesFAIL. gardenSave22ms organizer_conflict,
GardenRepository._current114 (currentmissing/revision/createdAt mismatch before
storagewrite). ExactvaluesUNKNOWN; ownsave/sync stale-basecandidate, nootheruser
proof. MisleadingimportcopyOPEN. OsnutekostajaPHONEOPEN: NO close/reopen/install/
forcestop/retry. Rootreadonly. NEXTlocalreprotwoedits+sync, preserveguards;
no bedPASSrepeat. Evidence mobile-protection-ux-update-20261025/android/
garden-season-save-failure.json; sessiondoc detail.

25. oktober — **Last-space restart USER PASS: qa25 prehod ohranjen**.
User recentappsclose/reopen/nochoice→qa25prehod. No repeat; agentdeviceactions0.
NEXT openexistinggosp25/vrtaqa25, smallmoveexistingbed/1Save, preservecontent/
draft; iferrorleaveopen/noRetry. Garden-save originalfailure stillOPEN.

25. oktober — **qa25 taskedit/autosync PASS; next last-space restart**.
UserappendQA25-SYNC-OK existingtask/1Save→green/~5s. Rootreadonly:batch200+
receipt,completionseq1none/unresolvedfalse/retryfalse; save→completion4.586s,
batchresponse1.985s.1scope/content1/finance0; nootherdeviceplaintextproof.
Caught1existing_scope_upgrade_pending isexplicitexpecteddefer, notsyncerror.
No successfultaskrepeat. NEXTuser recentappsclose/reopen, verifyqa25persisted;
notpriorOsebnodefaulttest. Evidence android/task-edit-autosync-result.json under
mobile-protection-ux-update-20261025.0agentUI/sync.

25. oktober — **Ročni sync unchanged uspešen; status UX OPEN**.
Userreport1click; rootreadonly2interactivechanges200→unchanged (no inferclickcount).
Screenunconfirmed/neverattempt/0queues/noerror. Sourceunchangedbranch return
beforeperformSync/no timestamps→no feedback; dialogwatchcurrent. No content
transfer/fullsyncPASS claim. NEXTuseredit EXISTING Novo opravilo s25 vqa25,
appendQA25-SYNC-OKnotes+1Save preserveoldtext, let autosync; no manualretry.
Evidence mobile-protection-ux-update-20261025/android/manual-sync-noop-review.json.

25. oktober — **Samsung r2 Finish PASS; qa25 oblaček še unconfirmed**.
UserFinish/selectqa25/openbubble/noManual. Rootread-only assessmentcurrentnone,
protectionReady+receipt200. Screen0/0/0,noerror,noattempt/nosuccessrecorded.
ProbeverifiedJournalOnly→unchanged→cursorACK, NO fullsynccompletion proof.
NEXTuser Uskladi zdajONCE/leaveopen, continueoldqa25syncfailure; noWizardrerun.
Evidence mobile-protection-ux-update-20261025/android/protection-completed-project-sync.json.

25. oktober — **r2 Preglej: finalUI PASS, loadingflicker OPEN**.
UserPreglejONLY→karticeprikaz/izginjanje. Rootread-onlyfinalscreen:
enabledFinish+Back+collapsedDetails,0capturederrors. Source_discover publishes
candidatesbeforesequentialinspect; nullstatevisible→committedcollapsed explains
flicker (nointermediatevideo). OpenUX stableloading/grouping; nofixthisturn.
26reviewHTTP200~2s,6catalog5account5head8dirstatus2dirread; repeatedcontextreads
recordedforlateroptimization, no guardbypass. Noendlessloopproof; afterward
normalchangesonly. NEXTuserPreveriinkončajONCE; completionUNVERIFIED.
Evidence mobile-protection-ux-update-20261025/android/manual-review-observation.json.

25. oktober — **Samsung r2 neobvezni startup native PASS**.
UserOPENwait/noactions; root screenshot+reader10:10:51UTC Osebno/Utrip+
kratkoPreglej, noforcedwizard. catalogChanged1058msloggerrelative(notcoldstart).
8HTTP200,1catalog,2account.changes~30sapart/unchanged;0capturedfailure,
no fullsync/write/readinessclaim. OsebnomatchesStored=preupdateexpected,
notlastspacebugrepro.0agentUI/sync. Evidence mobile-protection-ux-update-20261025/
android/first-startup-review.json. NEXTuserPreglejONCE, leaveopen/noFinish;
checkcollapsedmanualreview then open saveissues. Don'trepeatstartupPASS.

25. oktober — **Zaščita startup poenostavljena; Samsung QA r2 nameščen**.
User potrdi predlog. Sol6.1/high core/UI/independentreview, rootinstall.
Catalog-only drift→kratko optionalPreglej, ne fullwizard. Actualsetup/recovery/
missingcompletion/devicechange ostanejo required; unknownpending ni uspeh.
Sharedassessment peridentity, no newscopesweep/sign/complete/rotation/grant;
writeguards isti. Manualdetailscollapsed, pendingactionsvisible; accountchange/
notice-dispose exactownedreviewcleanup, return1refreshsameidentity.
11core+12UI novihPASS (pre/additiveguards coverage limits v evidence),2QAadapter
smokePASS; nooldPASSreruns. Independent12sourcehashreviewPASS.
1build1install-r r2 APK00e9c354…aa96,631frozenfiles, QAanalyze0errors0warnings.
SameSamsungQApackage/signer/UID10292/dataDir/native.so. Freshcold20noncachefiles
121854426B exactbyteparity; Keystore untouched; backup20261025-protection-ux-update.
OriginalPlay/prod/backend/iPhone untouched.0agentlaunch/UI/sync,QA CLOSED.
645regenerablecachefiles1.316GBremoved, artifacts/source/keys/backupskept.
Newnamespace jivie_qa_mobile_protection_20261025_v3; assessmentstatus/reason+
originalfailures; boundedrings. Nativebehavior/performance NOTYETPASS.
NEXTuserOPENwait15s/noPreglej/nosync; readonly reader in
build/qa/mobile-protection-ux-update-20261025/android/read_diagnostics.py.
Sessiondoc final25Octsection; evidence samefolder +startup-protection-ux core.
No commit thisturn. Prior finance/garden save/lastspace/layout failures remainopen.

25. oktober — **Novstartupdiag: catalog mismatch potrjen, UX preobremenjen**.
UserodpreQA/confusingzaščita. Rootreadonlyscreenshot+reader,0buttons/sync.
09:33:12UTC ready/incompletefalse/cachedCompletiontrue/catalogMatchfalse→
showMigrationWizard. ExactcatalogdifferenceNIinspected; noreencryptclaim,
notallscope-readyproof. UI noadditionalsteps but multiplefinance/keyreview
controls: simplifyactualaction+secondarydetails proposed, NOTimplemented.
34HTTP200/0capturedfailure/NOcompletionevent, nofullsyncPASS. local selection
matchesStored/expectedOsebno preupdate, notlastspacebugrepro. Evidence new
mobile-diagnostic-update20261025/android/first-startup-review.json.

25. oktober — **Samsung QA r1 diagnosticupdate nameščen; userlaunch čaka**.
User izrecno diagnostics+sameSamsungupdate, noPASS/prod. Sol6.1/high3agenti,
rootreview/install. 1build1install-r; APKf0d65765…a4ff, samepackage/sign/UID10292/
dataDir/vaultnamespace/TLS. Cold noncache20files121789474B byteparityPASS,
privatebackup20261025-mobile-diagnostic-update/Android. Beforeclose screenshot
Osebno→Planer/tasklist/noopenform; don'tclaimrecoveryofearlierdiscardeddraft.
Newcache jivie_qa_mobile_issues_20261025_v2/tagandroid-mobile-fixes-20261025-r1:
originalgarden/account/formcaught, startupdecisions, selectionreason+storedmatch,
layoutmetrics; failures/decisions each3x256KiB independentmetrics3x1MiB/6000.
No rawpayload/IDs/keys; processsalt tokens notcrossrestart; boundedqueuescanlose.
4newdiagnostic+5parser+1roundtripPASS; QAanalyze0errors0warnings505styleinfos.
630manifest currentdirty10included, root hashes reviewed. Agentlaunch/UI/sync0,
QA CLOSED/freshnamespaceabsent; nativeproof NOTYET. OriginalGooglePlaymeta same,
prod/serveruntouched. 646thisbuildcachefiles1.316GBremoved, artifacts/keys/backups
kept. NEXTuserOPEN+wait15s/nochoice, then newandroid/read_diagnostics.py.
FirstOsebno expectedbaselineNOTbugproof; later explicitlastspace testneeded.
See sessiondoc finalOct25section +build/qa/mobile-diagnostic-update-20261025/.

25. oktober — **Prvi mobilni popravki lokalno; 20 novih PASS, native še NE**.
User odobri fix + Sol6.1/high; 3agenti, root/crossreview. FreshAndroidlog
13directory_proof_pending pri unconditional task-cost dependency preflight;
now localcandidatefirst, realcandidate normalonline signedhead/financewrite.
Completionfailure prevents changecursorACK; guards unchanged, no429savingsproof.
Projectcreate nečaka dodatnegafullsync, controller _edit schedulesautomatic.
Accountslink→guardedlist+Add, project-only sanitizedchoices; sharedcalendar
monthgrid/timeline, visibleAddEvent. Gardenpolicy exactcapturedworkspace,
typederrors retain draft; original09:50savecause UNKNOWN. FinanceSave locally
PASS/no runtimepatch because originalcauseUNKNOWN. 20newdistinctPASS=4sync+
6save+10UI, noPASSreruns. Androidlayout test STOP3 fixturecleanupFAIL (asserts
passed, cleanupfixed/notrerun), NOTPASS; clippingrootUNKNOWN. Analyses0errors/
0warnings, preexistinginfos. Lastspacepersistalreadyexists/noresetfound;
startupcatalog mismatchcandidate, no unsafecompletion/skipguards. Remaining
nativeSavecauses/startup/lastspace/clipping/requestvolume explicitlyopen.
Phone READONLY retaineddiagnostics+1boundedlogcat(noexception), noUI/lifecycle/
build/install/servermutations/prod. Drafts/keys/data kept. NewQA save/startup/
selectionfailure diagnostics proposed NOTimplemented. See sessiondoc final
Oct25 section, build/qa/mobile-manual-fixes-20261025/{sync,saves},
build/qa/mobile-navigation-fixes-20261025. No commit/push of thisbatch.

25. oktober — **Userauthorizes independentanalysis; firstsourceaudit done**.
No productedit/test/phoneactions. Confirmed projectcreate awaits fullsync;
accountslabel directlycallscreateform; sharedCalendar routes timeline
listcomponent(no monthgrid). Startupcompletioncataloghash sensitive to
newscopes plausiblewizardrecurrence, notruntimeproven. selected_space
alreadypersisted/read; investigateoverride notinventmissingstorage.
GardenUI genericcatch obscures nonCollaborationException, currentQAsync/
financehooks maynotcapturegardenerror. LayoutrootcauseUNKNOWN.
Collector43360DONE/configrestored:4576POST4564x200/8x429/4x409 allclients
max274ms,08:24:44–08:54:23UTC. Don'tattribute409tospecificbugwithoutproof.
Evidence today'smobile-update/first-source-review.json+server/manual-captures/
20261025T085443Z. NEXTexistingSamsunglogs whenconnected noSave/retest;
prioritize sync/save/requestvolume, no unsavedgardenclose.

25. oktober — **Restart returnslocal instead of lastspace USERfinding**.
S25userreport appreopen selects localspace notlastopened. Expectrestore
lastspace onlyifstillaccessible/currentaccount; otherwiseclearfallback.
CauseUNKNOWN(persist/restore/startupredirect), noagentreopen/repro/code.
Preserveunsavedgarden; recordedtodaymobile-update/ux-observations+sessiondoc.

25. oktober — **Householdgarden saveFAIL + userrequestsUXredesign**.
S25screenshot1000012444/09:50local vrtaqa25/Sezona2026/2beds; redgeneric
savefailed/draftstillopen and Neshranjenespremembe. ExacterrorUNKNOWN,
notprovenstale/network/dataloss; visiblecanvasNOTpersistedproof. User
finds drawing/viewnavigationconfusing. UXproposalrecordedinpostrelease
doc (timingunconfirmed), saveFAILCURRENT notimplicitlydeferred.
KEEPDRAFTOPEN/no retry/close/reopen/reset; inspectexistinglogsafterUSB,
UIcatchmightnotinstrumented acknowledgeifso. Noagentactions/fix.
Evidence today'smobile-update/ux-observations.json+sessiondoc.

25. oktober — **Finance accounts navigation UX + newaccountSaveFAIL user**.
Screenshot1000012442/09:48local Finance selectedMOBILE-PR…truncated
(notconfirmedhousehold/QA25). Računiprostora clickopensDodajračun; user
wantsaccountslist+emptyifconfirmedempty+separateAdd. Visibleunavailable
accounts text/disabledDodajzapis/redcloud; unavailableNOTzeroaccounts.
Separatesaveaccountunsuccessful userreport, exacterror/attemptsUNKNOWN.
RecordfunctionalFAIL/balancetestblocked; preserveanydraft,no retry/recreate.
NEXTretainedphone logs afterreconnect09:48window. Noagentactions/fix.
Evidence today'smobile-update/ux-observations.json+sessiondoc.

25. oktober — **User householdcreate much faster than sharedprojectcreate**.
S25userqualitative: newhouseholdcreation significantlyfaster than shared
qa25prehodproject (~≥20s earlier). Noexacthouseholdduration/samemembership
proof/causalclaim;retaincomparisonforlogs,no rerun. Usermoves shoppingtest
tohousehold because absentinproject, considersappropriate; notbugrequest.
Recordedtoday'smobile-update/ux-observations.json+sessiondoc. Noagentactions.

25. oktober — **Calendar hidden/no discoverable return USER UX finding**.
S25screenshot1000012440/09:44 qa25prehod Planer/Koledar selected, heading
Časovnica with event/task/project list, no calendargrid/clearreturncontrol.
Usercan'trestorecalendar;recordnavUX, not provenrenderbug or lostevents.
Onlyrecord/noagentUI/retest/fix. today'smobile-update/ux-observations.json
and sessiondoc updated.

25. oktober — **Samsungreopen accountprotectionwizard reappears USER**.
Screenshot1000012438/09:43local Zaščitapovezanihpodatkov afterclose/reopen.
Textnoadditionalpreparationsteps;Preveriinkončaj/Nadaljujlokalno;
MobileE2EEnewchangesencrypted/oldcopiesretained/deletiondatenotconfirmed.
NotiOSrestorewarning; exactgatecauseUNKNOWN, no lostkey/plaintextclaim.
Earlierfleetingstartup identityNOTproven. Retention30daysafterrestore
prioragreement unchanged. Useronlyrecord/noagentUI/reset/rekey/cleanup.
Recordedtoday'smobile-update/ux-observations.json +sessiondoc.

25. oktober — **UserS25Utrip clipped layout + eventaction unclear**.
Screenshot1000012436/09:42local qa25prehod: Todayeventscard clipped at
Koledar, largeblankbelow, bottomnavlabels obscured/systemnavigationarea.
SourcecauseUNKNOWN(singleimage), no data loss/synccausality claim. User
plusaloneunclear; proposedvisibleDodajdogodek notjusttooltip. Currenttest
UIissue recorded in mobile-update20261025/ux-observations.json+sessiondoc.
Noimplementation/phoneactions/reproattempt. Continue collecting exploratory
findings, no rereun/create/reset/manualsync.

25. oktober — **QA25 newtask autosyncFAIL+manualretryFAIL; rootcauseUNKNOWN**.
User screenshot09:40local qa25prehod: lastsuccess09:38/attempt09:40,
queues0/0/0,errorcryptoConnectionPending. Samecopy maps3codes incl
reconciliation_required; noexactnativecode yet (Samsungunplugged).
Serverreadonly08:39–08:41:58UTC201POSTall200/max94ms/0x429; don'tattribute
to earlier08:37burst2x429 or claimHTTP200/queues0=taskdelivered.
Serveralready1694c42/schema23; don'ttelluserrekey/reinstall/upgradebasedcopy.
Preserveproject/task; automatic+oneuserretry recorded, NO furtherretry.
NEXTreadexistingSamsungcachewhenUSBreturns, correlateoriginalcaught+frames
with08:40, noSave/recreate/retest. Noagentphone/businessRPC/fix. Evidence
today'smobile-update/server/task-create-sync-observation.

25. oktober — **Exploratory S25 projectcreate≥20s USER, serverburst429**.
Userqa25prehod vMobileE2EE20261018 Save spinner≥20s thenSUCCESS, screenshot
09:38local. Readonlyactivecapture window08:37–08:39UTC1029POST(691/329/9
perminute),2x42908:37:47,rest200,maxPOST86ms. ALLclientscombined, no
operation/accountIDs; don'tattributeallrequeststoonecreate or claimrootcause.
SourceOrganizationWorkspace._create awaitcreateScope+awaitsyncNow before
formfinish confirmed; UIblockingdependency, exactelapsedcausalitypending
phone log after reconnect. CurrenttestperfbugNOTpostreleasedeferral.
Noagentphone/mutation/businessRPC/fix/rebuild. Snapshot today'smobile-update/
server/project-create-observation. NEXTusersamecreatedprojecttasks, no
recreate/manualsync. Collector43360continues until~08:54:50UTC autorestores.

25. oktober — **User accepts stale-editor UX for release; exploratory S25 next**.
Userexplicitlydefers compare/mergeUIpostrelease; doNOTblockcurrenttesting
onmanualcopy/reopen. docs/POST_RELEASE_IMPROVEMENTS.md created. Safety
guards remain; oldscopepolicy/upgrade/restore gapsNOTimplicitlydeferred.
NextusersoloS25unplugUSB/keepLANWiFi;MacDockeronline; resolveknownDRAFT-25
viaCancel/reopenlatest+appendmissingDRAFT/Save thenclose/reopenQA forfresh
boundedlog. NewQA25objects only in retainedsharedspace +privatecase;
CRUD task/event/shopping/finance/docs/ideas/garden; deleteonlynewfixtures.
Finance proposed100−12.34+20=107.66;expense15→105;deleteincome→85.
AfterreturniPhonecontentcheck+rootmetadatareview (E2EEnoplaintextserver).
Server/exploratory_capture.py bounded30min1MiBmetadatafinallyrestore;
phonecache6000events/1MiBperrunmaycap, don'tpromiseexhaustivelogs.
Noagentbusinessactions. User can report abnormalitieswhiletesting.

25. oktober — **StaleSave SAFETY PASS; dogovorjena editor razrešitev GAP**.
SamsungSave1ob08:17:11.947UTC shows sharingStaleEditor(copy/reopen),
DRAFT-25heldopen/userconfirmed. Native1Save/0records.batch, onlyprobe
200unchanged. Source_put expectedLocalRevision→stale_edit beforeenqueue.
No silentoverwrite; no payloadreads/agentappactions. Outboxmerge ne pokrije
stale editor; comparison/mergechoice UXmissing, NOT conflictresolutionPASS.
Evidence today'smobile-update/stale-save-25-summary.json +Androidread081758Z.
NEXTrecommendlocal editorconflictreview; don'trepeatSave/discard/reset.
SamsungdraftKEEPopen; iPhoneREMOTE-25canonical. Noimplementationthisturn.

25. oktober — **Dirtydraft preserved+newversionnotice USERPASS**.
SamsungDRAFT-25unsaved; iPhoneREMOTE-25Save1. Userdraftheld+notice.
Newnative52A/83BHTTPall200;Acompletion6clean08:15:05.833UTC,
Bcompletion6/7clean,scope1/content1/finance0,knownowner_pendinghandled.
NoSamsungSave/agentactions. Evidence today'smobile-update/dirty-draft-25-summary.
NEXTSamsungSaveONCE leaveoutcome/report exactmessage, noRetry/overwrite.
SourceupdateTask→_put expectedLocalRevision stale_editguard beforeenqueue;
outboxmerge ne editorconflictUXproof. Don'tpromiseautomaticmergeddialog.

25. oktober — **Reverse iPhone→Samsung USERPASS; next dirtydraft**.
UserappendTEST-IPHONE-25/oldnotesheld/Save1/Samsungauto-update. iOS
08:09:47.870save→onebatch20048.901→cleancompletion51.170; Samsung
08:10:01.223clean(~13.35s). Bothscope1/content1/finance0,newHTTPall200;
knowniOSowner_pendinghandled. Nativeevidence today'smobile-update/
ios-to-samsung-25-summary.json;noagentappactions/repeatedPASS.
NEXTSamsungappendDRAFT-25withoutSave; iPhoneappendREMOTE-25Saveonce;
wait30s checkSamsungdraftpreserved/newer-versionnotice, DO NOTSaveSamsung
yet. No repeats basictransfer/opening; new dirtydraft scenario.

25. oktober — **Nov Samsung→iPhone sync in odprt editor auto-refresh USER PASS**.
TEST-SYNC-25 append/oldtextheld/Save1; useriPhonepristineopenauto-updated.
AndroidSave08:05:21.357→onebatch20022.763→cleancompletion24.644UTC.
iPhonehint48.308→cleancompletion51.200 (~29.84s afterSave, neGUIlatency).
Bothselectedscope1/content1/finance0;allnewHTTP200/0x429. Aowncatchupclean
thenunchanged;Bjournalcheckunchanged. KnownBowner_pendinghandled remains.
NoagentUI/sync/payloadreads. Evidence today'smobile-update/
samsung-to-ios-25-summary.json and freshplatformread08:06:46.
NEXTreverseiPhoneappendTEST-IPHONE-25 preservingalltext/Saveonce,
Samsungpristineopen wait30s/report. Don'trepeatforwardPASS/openingPASS.

25. oktober — **Samsung preview74/45ms in editor73ms PASS; UI poti različne**.
Userinstant/previewthenUredi; iPhone directeditor. NewAndroidcapture
20261025T080327Z:2previews74/45ms, finaltaskEntered→postframe73ms,
69newHTTPall200/0newcaught/noSave; previousunboundeditor124msnotattributed.
SourceAllSpacesalwayspreview vs SharedActions.openTask editable→editor;
noOScondition, exactnav/permission snapshotUNKNOWN. UXinconsistencyrecorded.
NoagentUI/sync, nofix. NEXTuserSamsungexistingeditorappendTEST-SYNC-25
tooldnote/Saveonce, iPhoneexistingpristineeditorleaveopen,wait30s/report;
thenreadnewlogs+checkarrivalwithoutreopen. New changed-only/pristine-update
scenario; noinvite/keys/manualsync orrepeatopening. Evidence today's
mobile-update/android/task-opening-summary.json.

25. oktober — **iPhone istoopravilo odpiranje42ms PASS**.
UserMOBILE-SHARED-1 open/noedit/save; feelsinstant. Newnative UI markers
08:00:07UTC taskEntered→editorEntered18ms→postframe24ms=42ms;0HTTP
vopeninginterval/0newfailures. Nearbyonly30saccount.changes→unchanged.
Handler-toFlutterpostframe ni physicaltap/compositor benchmark; old~20s
userestimate ne matchedspeedup. AgentUI/sync/save0. Evidence today's
mobile-update/ios/task-opening-summary.json +native-read/20261025T080046412525Z.
NEXTuserSamsungsameMOBILE-PROJECT-1/MOBILE-SHARED-1 openonce/noedit/save,
reportresponsiveness; iPhoneleaveopen. No repeat iOSopening or oldtransferPASS.

25. oktober — **iPhone Continue in sync PASS; naslednje odzivnost opravila**.
Userknownrestorewarning→Continue, wait. Readonlynative1572events
07:57:28–07:58:47UTC/388HTTPall200/0x429;2completionnone/unresolvedfalse/
retryfalse;4handledowner_pending (2scopesx2initialcycles), existingpolicy
transition šeodprt. Natoaccount.changes→unchanged/66msHTTP, niidlebenchmark.
WarningcauseNOTremeasured. AgentUI/sync/save0; SamsungPASSneponovljen.
Evidence build/qa/jivie-mobile-update-20261025/ios/first-user-launch-summary.json
in native-read/20261025T075905154486Z.json. NEXTuseriPhoneenkratodpre
MOBILE-PROJECT-1/MOBILE-SHARED-1, ničedit/save, reportlatency/pustiopen;
preverinoveUImarkerje, neponavljajprenosa/invite/ključi aliSamsungzagona.

25. oktober — **Samsung user startup/sync PASS, existing policy deferred**.
UserpromptUtrip, briefunidentifiedconsentscreen disappeared; UXcauseUNKNOWN.
Readonlycache1/2034events07:50:25–07:51:51UTC;504HTTPall200/0x429.
Completion1/2 codeNone/unresolvedFalse/retryFalse; legacycachedcapability
thenmissingcursor/reset broadinitialwork; nextaccount.changes→unchanged.
Twohandled existing_scope_upgrade_pending sourcebaseline206 intentional
existing-scope deferral, not fatal; newoldspacepermissions NOTverified.
NoagentUI/sync/retest. Old180scapture ended beforeuserlaunch, configrestored;
evidence android/diagnostic-read-20261025T075213Z.json +first-user-launch-summary
in build/qa/jivie-mobile-update-20261025. NEXTuseriPhoneopen wait30s report,
onwarningstop, noSamsungrelaunch/manualsync/edits.

25. oktober — **Obe mobilni QA na1694c42; čaka prvi USER zagon**.
Sol6.1/high ločena Android/iOS +serveragent, rootartifact/installreview.
Android1build1install-r/launch0; ista.android20261018/signature/UID10292/dataDir,
vault4files3338630B in noncacheprofile20files116482376B byteparity; prodPlay
APK/meta isti. iOS2archives/1install/launch0; prvinenameščen zaradi dopolnitve
caught-error diagnostike, isti.ios20261018/profile/cert/Keychainservicegroup,
vault4files4698502B byteparity, containerpathchangednormal, prodmetaisti.
Isti18801 schema21→23/34sourcechanges;221olddata tables exact oldcolumns,
newcounters0/3emptytables/5indexes, sameSID/TLSkeys/config/4ownedIDshealthy.
Coldbackups retained;1publiccapability200/0businessRPC/otherDockeruntouched.
QAonlynewcache namespace jivie_qa_mobile_sync_20261025_v1,3x1MiB/6000events,
work/probe/completion/HTTP/UI/29caught; noIDs/payload/keys. Runtime sink proof
PENDING userlaunch;AOTframesmayempty/firstcaughtnotnecessarilyrootcause;
iOS HTTP account.changes mayother but coordinator exact. Nativepushdisabled.
Evidence build/qa/jivie-mobile-update-20261025/root-results.json andplatform/
serverfolders;readers android/read_diagnostics.py,ios/read_diagnostics.py
--after-user-test. NEXTuseropens ONLY SamsungJivieTest wait30s report screen,
noedit/manualsync; thenreadnewlogs andguideiPhone. Bothclosed, oldPASS0rerun,
productionuntouched. Report appended docs/E2EE_MOBILE_SESSION_2026_10_24.md.

24. oktober — **Omejena Mac B r10 meritev odpiranja PASS; ne ponavljaj**.
User odobri eno instanco in isti task preview/editor brez Save; Sol6.1/high
app/collector podagenta, root GUI in neodvisni pregled. B1build+1install+1launch,
A ostaja r9/zaprt. Source621prod/622QA fingerprint5ce57d48…,10odobrenihlibdelt,
isti bundle/team/Keychain/entitlements/CA, noreset. Nova QA diag namespace in
standard SavePanel export, fresh nativeReady+validatedACK+exportReady PASS.
Isti SHARED-A-ASSIGNED-B-24 en preview izAllTasks, nato en Edit task; original
note+ASSIGNEE-B-MEASURED-24/creatorA/assigneeB vidni v obeh. Costexpand0/Save0/
manualSync0. Cancel+Close+normalQuit, A/Bprocesaodsotna; oba zbiralnika končana.
Widgetpostframe markerji preview32ms/editor14ms; to ni compositor/interactivity
benchmark. Prava AX+screenshot content vidna v540/457ms vključno zCUA.
Preview23requests brez globalcatalog; širši previewinterval24incl1ordinaryprobe.
EditorEntered→previewClosed0requests. Celoten188.076s zajem47HTTPall200,
nativeophistidentičen,0actual429/highwater25. Work47queued/47started/47completed,
0error/quota.6probe→unchanged/0selectedWork/completion; ni fullsync testa.
PREVIDNO stari preview24 je drugoSHARED-B-TASK-24, ne matchedbenchmark!
Stari editor49 je isti task, a route/cache različni; ne trdi49avoided/odstotka.
Oldledger/STOP3/rootresults hashidentični; product+test source nespremenjen.
Ni telefonov/produkcije/Docker mutacij/poslovnih testponovitev/reset/cleanup/
commit/push. Data vaultbyteparityUNVERIFIED/TCC brezobvoda, no protectedreads.
Bostane r10; viewpreferences All/collapsedsidebar, poslovnipodatki isti.
Report docs/SYNC_DIAGNOSTICS_RESULTS_2026_10_24.md; evidence
build/qa/sync-opening-measurement-20261024/{root-results.json,root-ui-result.json,
b/final-install-verification.json,diagnostics/}. Ta omejeni sklop ZAKLJUČEN,
naslednje uporabnikov dogovorjeni mobiletest; ne ponovno odpiranje/idle/invite.
Ostali mobile/upgrade/restore gaps niso zaprti in ni productionready trditve.

24. oktober — **Odobreni popravki merjenega synca: 23 novih lokalnih kontrol PASS**.
User: implementiraj predlagane popravke. GPT-6.1 Sol/high podagenti in root
pregled. Plain task brez stroška ne pripravi finance choices do odprtja
Strošek; ena priprava/editor, ordinary Save in draft ostaneta ob napaki.
Known-write/incomplete snapshot ima nevtralni prep trigger brez cachedvalues;
choices success ne pomeni complete snapshot. Existing cost auto prep ostane,
canWriteCost/FinanceAccessGuard/paired save ista. UI 8 PASS1 + 2 novi cold-state
PASS1, prvih osmih po dopolnitvi ni reruna; končna source review PASS.
Visible task typed metadata hint šele po session/restore/floor fences;
target-only shared scope projection helpers, signed parent match ali encrypted
full fallback. Original 5s/singleflight, scoped local refresh; pending ni revoke.
Metadata read context se zapre PRED običajnim pull; write/receipt guards isti.
Preview 7 novih PASS: helper3 PASS2 po compile fixture FAIL1; repo3 PASS1 in
late matrix PASS2 po napačnem logout capabilities pričakovanju. Starih PASS nič.
Coordinator 16 bounded enum reasons, 6 novih PASS1; selection/cursor/server
behavior nespremenjen. Semantični stamp transition je možen upravičen vzrok
A initial broad sync, exact historical cursor absent, NE trdi runtime proof.
Root combined analysis 0errors/0warnings, style infos; source reviews PASS.
Ni live HTTP, nativebuild/install/launch, telefonov, produkcije, resetov,
commit/push ali cleanup. QA ostaja r9; runtime prihranek še NEIZMERJEN.
Old ledgers/STOP3 isti. Report docs/SYNC_DIAGNOSTICS_RESULTS_2026_10_24.md;
dokazi build/qa/sync-proposed-fixes-20261024/. Naslednje omejena lokalna
meritev vpliva novih popravkov, ne ponovi starih poslovnih PASS/povabil.

24. oktober — **Zanesljiva QA diagnostika +isti nedokončani prenosi PASS**.
User izrecno diagnostika/rerun/analiza/predlogi, Sol6.1/high agents+rootGUI/review.
SamoistiMacA/B+18821, sameaccounts/keys/invite/data. QA r8 po1build/installoba;
Blaunch1 brezbusiness: NativeTemp→containerData/tmp ordinaryreadPermissionError,
TCCnobypass,24HTTP200/STOPdiag1. Nativefixture compile1FAIL/compile2noexec/
compile3PASS; completionextensionstaticpotemactualproof, no4fixture.
QA r9 po1build/installoba ONLYnativeSavePanel/export; istiDart/entitlements/
team/bundle/Keychain/CA. CmdShiftD→standardNSSavePanel existinguserselectedRW,
rootizbere exports/A,B freshrunfilename. Kopijaverified→livehandleswitch,
originalkept, seq/run/quota isti, failureoldhandleintact. ActualfreshNativeReady+
DartvalidatedACK+exportReady obaPASS, no privatecontainerreadbypass. A1/B2
launchesthisturn; total2build/installperapp. WholeAOThashesdiffer, Dartinputsisti.
OwnerAoldedit readB PASSsameSHARED-B-TASK-24/originalnote+OwnerAreviewed.
AssignedBedit SAME SHARED-A-ASSIGNED-B-24 oneSave addsASSIGNEE-B-MEASURED-24,
originalnote/creatorA/assigneeBpreserved; ApreviewseesbothPASS, ASave0.
AXbodyclicknoUIevent; coordinatebody→previewPASS/no guarddenial. AXsetValue
alsoonlyAXvalue, screenshotcaught; actualtypingBEFOREonlySave, no duplicateedit.
BSave selectedcontent1/finance0,1records.batch, completion1clean thenoneown
catchupcompletion2clean. IdleB85.423s (Aclosed/noUI)3onlyaccount.changes→unchanged
~30s,0otherrequests/selectedWork/error.65ssubwindow2samepairsPASS.
Attempt2native516=328A+188B HTTP516all200/0actual429/highwaterALLHTTP298,
622.037s/78574BHTTP+503209Bnative.0errors/quotaLimit; finalA1/B2completions
errornull/unresolvedfalse/retryfalse. Bpreview24req/editorpostframe49req/Save51req;
Ainitial295inclsettled(293tocompletion), selectedcontent3/finance3 reasonUNKNOWN.
CurrentHead/memberDirectory sites dominate, selectorsnotlogged andAOTframes[],
so sameop/site isNOTsameparams/allsavingsclaim. ProposedONLY:1lazyfinancechoices
whenplaincostcollapsed (49coincident notallavoidable);2boundedverifiedreadprep
reuse;3diagnoseAinitialselectionbefore narrowing. ProductfixesNOTimplemented.
OldPASS/STOP3/attempt1hashesunchanged, productionruntimebaselineidentical.
BothnormalQuit/collectorsstopped/gatewayrunningunpaused; othercontainerssame;
schema/config/TLSsame. No phones/prod/reset/reinvite/manualSync/cleanup/commit/
push. VaultbyteparityUNVERIFIED; realoldnotesvisible. Mainreport
 docs/SYNC_DIAGNOSTICS_RESULTS_2026_10_24.md; evidence
 build/qa/sync-diagnostics-reliable-20261024/{root-results.json,source-analysis.md,
 idle-observation.json,attempt2/diagnostics/final-summary.json}. Next userdecision
whichproposedfix; don'trepeatthesePASS. Mobile/upgrade/restoreothermatrixopen.

24. oktober — **Merjeni r7 zagon B: 249 HTTP/0×429; diagnostika STOP1**.
User potrdi omejeni naslednji merjeni korak. GPT6.1Sol/high app/server/review,
rootGUI. Isti A/B r7, vsak1build1install, source620/frozen621, podpis/identity/
Keychain/CA isti; vaultbyteparityUNVERIFIED, brez reset. Server18821 samo
NativeAccountChanges.php atomicdelta, konsistentniSQLbackup in alltables/schema
hashparity, brezrestarta. B1launch, A0; ContinueLocally brezprotectionretry.
Assigned SHARED-A-ASSIGNED-B-24 readPASS (creatorA/assigneeB/originalnote),
projecteditor action→AX518ms vključujeCUA, nimobile/perfframebenchmark.
SHARED-B-TASK-24 owneredit ostaneUNVERIFIED: rowbody nochange1, sourcearrow
nochange1; arrowodpiraizvor, needitor, zatodrugi niistiFAIL. Sourcepreview
current/visibilityguardreasonunknown. Save0/manualSync0/reinvite0. Zaradi
consolecaptureProoffalse STOPprednovimeditom. Streamživ+boundedlogshow0prefix,
ni noerrorsproof. Sourcecallback/channel/Swift/binarywiringPASS, exactdropunknown.
HTTP249all200/0actual429/maxrolling60ALLHTTP247; initial246, potem3samo
account.changes probes30s, ne fullsynccompletion/isolatedidle/949comparison.
179.751scapture/38030B,350warn/400stopni dosežen, gatewaynikolipaused.
BnormalQuit, exactA/Bprocessabsent; gatewayrunningunpaused, othercontainers
state/image/ID isti; oldledger/r6hashesisti, nohistoryrewrite. QA-onlyloggerfixture1compile/run0, NSLog stderrmarkerPASS, OSstream0events;
prazensinkreproducedneodvisnoodapp, exactcauseUNKNOWN; selectedOSenvunset/
pathnoalias. Noattempt2withoutcause. Predlogboundedfilesink+channelACKšeNE.
Runtimeappretry/rebuildne. Docs/SYNC_MEASURED_CONTINUATION_2026_10_24.md
in build/qa/sync-measured-continuation-20261024/. Telefoni/prod nedotaknjeni,
productionDartbaselineisti, brezcleanup/commit/push. Naslednje diagnostičniprejem
proof, potem istiowneredit/assigneeeditdelivery; žeuspešnihneponavljaj.

24. oktober — **Omejena priprava dokazov in ciljni pending izbor; 13 novih lokalnih PASS**.
User nadaljuje prvo naslednjo točko; Sol6.1/high crypto/pending +independentreview,
root pregled. CryptoVerifiedDispatchReads ima internaltyped origin API; public
allowlist ostaja scopes.list/members. Metadata→isti selectedunion→cursororigin
znotrajoriginal5sphase, končapredfinanceDeps/outbox/pull. Routerorigin exact
currentHead/descriptor/recoveredGenesis/catch ostanejo, SessionAccess/proofs
nespremenjeni. Startupmissingmarker korist, NEsteady-state949claim.
Nov CollaborationPendingSyncSelection: max64pending/1MiB, samo supportedplain
contentrecords.batch, sameownserver/account/device/requesthash, completeclaims,
exactcurrentlocalopHash/businessmapping ineligiblereplayoutbox. Samebatchfixed
 taskDerivationIntent proof/id/revision companion; exactknownrefVersions union
scope/domain z remotehints/localoutbox. Izborniadmission; nespremenjeni savedpush,
receipt-first/podpisi/claims/cursorCAS. Unknown/malformed/limit/orphan/paused/
pair/financeprimary/blob/docs/payment fallback s bounded enumreason. Task s
parentSpaceId pravtakofallback: poznafinanceparentclosure ni tu razrešena.
No generic orphan delivery fix; fallbackniobljubauspešneobnove.
Crypto5NEWPASS1: actualsigneddir/scopeverification, synthetic4→2transportcalls,
original5.1s expiry/write-beforedelegate/freshreceipts/invalidation+forgedproof/
identity/unknown/overlap/error. Lifecycle/descriptor/nativeorigin explicitseam,
positive migrationpublicationanchor notnewruntimeproof. Pending8NEWPASS:
7PASS2+eligibilitymatrixPASS3; first8fixtureFAIL typedfeatures, second1FAIL
JSONarchivedinteger1vsbooltrue. Samofailedrerun, stariPASSnič/no4th. Actual
repo+SQLite+BusinessSession.push->_writeRaw exactsavedrequest; authority/queue/
receipt syntheticseams. Target3contentA/C/D,0finance/0catalog,1receiptseam;
unrelatedBgrantedledgerheld. Paymentfull4content+4finance+1catalog, reasonpayments.
Failureoldcursorheld/invalidationCAS verified. Runtimeunchangedthroughattempts.
Finalroot+independentSOURCEPASS; analysis0error0warning, styleinfosinclude5new
cryptofixtureinfos. Noserverchanges/liveHTTP/nativeQA/phones/prod/build/install/
cleanup/commit/push. 30s isti. Stari rate/upgrade/restoreSTOP3 ostajajo; ni četrte
nativeponovitve. Naslednje ločen dogovorjen omejen merjen lokalni scenarij.
Poročilo docs/SYNC_PHASE_REUSE_2026_10_24.md; dokazi
build/qa/sync-phase-reuse-20261024/ in
build/qa/targeted-pending-sync-20261024/local-selection/.

24. oktober — **Lokalni prikaz preostalih zaslonov; 17 novih lokalnih kontrol PASS**.
User nadaljuje tretjo točko; GPT6.1Sol/high finance/docs in independent source
review, root pregled. Finance normal entry takoj iz lokalnega stanja; en
postframe selector, stabilni controllers/draft/selection, ghostunavailable cilj
ne dovoljuje Save, originalunchangedaccount izjema ostane. Linkedtask/occurrence
ne kliče unusedselector. Additive sharingform updates/fieldsBuilder/canSubmit,
recheck po policyconfirm, identity/device/FinanceAccessGuard ostanejo.
Root najde postframepolicyrefresh→newrevision→resetprojection→popdraft regresijo.
Editorselector ima zaseben fresh TARGETpolicy-only check: sameownauthorization
brezstore; newrevision sameownrights defer, actualownrightschange store+scoped
refresh+STOP. Revocation/write→read ne ohrani starihpravic. Scope_read_forbidden
iz selectorja največ1targetpolicyrecheck, ne sklepa denializparenta. Epoch+
generationCAS, exactchoicesrevision, defaultpublicrefreshPolicy=true isti.
Docs optional UI localpreview: cachedsame-server knownfeature odpre lokalno,
unknown/cold originalfresh. Tables/list/attachmentmetadata, nebytes/lease;
draftpredfresh in dirty/staleguard, knowncanonicalparent/itemtombstoneswin.
Firstactualcall freshsingleflightcapabilities+authority; failedmemo reset za
explicitretry, prepdenial obstoječhide/purge, draftprefixostane. NonUI defaults
remote-first, breznovihpoll/signalloops. SQLperitemtombstonecost ni izmerjen.
Finance8widgetPASS1 +1repo/widgetrevCASPASS1 +2finaltargetdenialPASS1. Prvih9
sepozadnjemhelperjuNIponovilo; adapter/expectedpolicycall source-onlyupdated,
manifesti ohranjeni, ne trdi vseh11tekovnaidentičnemfinalsource. Docs3widget
PASS1+3gatewayPASS2 po typedmapfixtureFAIL1; runtime meddocstestiisti. Skupaj17
distinctnewPASS. LocalSQLite/mock/widget, NE nativeperformance/liveHTTP/crypto
admission. Sourcefinalroot+independentPASS, analyses0errors0warnings/stariinfos.
Drugi project/event/shopping/ideas/garden staleopeneditorji ostanejo pozneje;
inbox targetauthorization neobiden. Ne ponavljaj taskPASS ali starihSTOP3.
Telefoni/produkcija/obstoječeQA/Docker/podatki nedotaknjeni, brezbuild/install/
schema/protocol/cleanup/commit/push. 30sinterval isti. Poročilo
 docs/SYNC_LOCAL_FIRST_SCREENS_2026_10_24.md; dokazi
 build/qa/local-first-screens-20261024/{finance,documents,review}/.

24. oktober — **Skupni nadzor zahtevkov in signali po commitu; 22 novih lokalnih PASS**.
User naroči naslednjo točko; GPT6.1Sol/high core/direct/local-write podagenti,
root pregled ter neodvisna izvorna pregleda. CollaborationRepository uporablja
en AccountWorkCoordinator/oviti transport, vključno s preview in business crypto
factoryji. Neposredna povabila/protection/docs/FILE/migration/scope postopki imajo
nezaklepajoče oznake opravil; directory actual _callDirect in legacy imata fallback.
99 izrecnih read operacij: največ2 hkrati, pending64/512KiB, prednost interaktivnim
z vmesnim background. Writes/unknown/signed immediate, NE globalni2HTTP limit.
Samo capabilities/account.changes same-owner/same-job/generation/prvotnih5s
in-flight merge; crypto proofs/status/receipts ne združuje, ni completedcache.
Observed429 cooldown je skupen za server v tem repo/procesu; localreject ne
podaljša roka. Http per-attempt gate spusti pred obstoječim izrecnim pause;
ni novih avtomatskih retryjev ali novih crypto guard loops. Owner veže
epoch/server/account/device/bearer; expiry/display renewal ista authority.
Stare queued/inflight rezultate zavrne, omejeni auth.revoke/push.unregister
cleanup po localclear ostane. Brez novih workflow mutexov ali signed sprememb.
Diagnostika128 dogodkov v RAM: kind/jobordinal/op/time/queuewait/counts, brez
skrivnosti/payloadov. Del direct contribution/access branj je generic account,
anon/prelogin lahko unspecified; OS SDK/fileIO ni collaboration RPC.
Ideas/garden/connected personal storage oddajo koalesciran signal šele po
outercommit dejanskega outbox INSERT; rollback/noop/read/draft/local-only nič.
Obstoječi active provider ohrani busy/background demand; brez novega timerja.
Signal RAM/outbox durable; startup odkrije delo brez poslušalca. 30s ostane.
22 različnih novih lokalnih PASS: localwork8 (1PASS2+7PASS3 po importercompile1
in typedfeatures fixture2), core9PASS1, actualrepo identity2 (cleanupPASS1,
renewalPASS2 po missing account.status fixture1), direct attribution3PASS1.
Uspešnih ni rerun, ni četrtega poskusa. Synthetic/SQLite/Http MockClient;
ne actualserver/native/phone/performance/full invitation/FILE dokaz.
Analize0error0warning, stare styleinfos. Root in independent source review PASS;
36 starih teles metod ohranjenih v delegates (parity pomoč, ne formalni dokaz).
Telefoni/produkcija/obstoječi QA/Docker/podatki nedotaknjeni; ni build/install/
liveHTTP/schema/cleanup/commit/push. Ne trdi rešenih vseh949HTTP/native429.
Stari STOP3 upgrade/restore/rate in drugi pending scenariji ostanejo.
Dokazi build/qa/account-work-coordinator-20261024/{core,local-work,direct-work}/;
poročilo docs/SYNC_ACCOUNT_WORK_COORDINATOR_2026_10_24.md, audit kaže nanj.
Naslednji dogovorjeni korak: preostali zasloni naj najprej prikažejo lokalne
podatke; širša ponovna uporaba preverjenih odvisnosti ostaja ločen predlog.

24. oktober — **Prvi korak semantičnih sync namigov implementiran; lokalni PASS**.
User odobri samo prvo točko iz audita, z ozko diagnostiko in lokalnimi kontrolami.
Sol6.1/high server/core + neodvisni review, root review. NativeAccountChanges
members access stamp uporablja snapshot_hash/device_snapshot_hash/identity epoch
namesto journal generation/head; own directory hint ostaja, own access vključuje
semantic metadata. Additive directoryHintsVersion1; old/future/absent fallback
konservativen. Client speciallane samo knownflag brez reset/actualaccess:
cachedVerifiedDirectory→requireFresh/activeDevice, brez resume/sign/observe.
Drugi hints/pendingdata ostanejo. Exactprobe cursor ACK po durableverify z istim
identity/generationCAS; failure brezACK. Optional diagnostics64enum/count,
nič občutljivih podatkov ali samodejnih datotek. Brez sprememb podpisov/receiptov/
ključev/poslovnihpodatkov/schema/rate limita. Oldcursor konservativen1accessrefresh.
Server46novihkontrolPASS1 (31+15), PHPsyntax5PASS. Client7novihscenarijev:
main3PASS3 po2fixtureFAIL (preširokfixtureadapter/manjkajočgenesisanchor);
guard2PASS1+2PASS2 pofixture/assertion popravkih, exactfailedfilter, brezPASSrerun.
Actual directory signatures/reducer/activeDevice; task business in clientlegacy
seam in servercountertransaction, NEfullnative/E2EEtask/HTTP dokaz. Analiza
0error0warning/20styleinfos; diagnostic-only enumclarification dodatnoanalyzed,
brezponovitvePASS. Driftfixturewarning2ločeni memoryDB, ne ista baza.
Stari boundaryassertion initialdirectory zdaj directory+access, sourceonly/norerun.
Telefoni/produkcija/obstoječi QAstrežniki/aplikacije nedotaknjeni. Novi PHP
vsebniki --rm/networknone/read-only/memorySQL, noben nativebuild/launch/install.
Prejšnji r6rateSTOP3, upgrade/restoreSTOP3/relocationpending ostajajo; ni trditve
odprave vseh949HTTP ali productionready. Nobencommit/push/cleanup. Dokazi:
build/qa/sync-semantic-hints-20261024/{server,client}/summary.json;
docs/SYNC_SEMANTIC_HINTS_2026_10_24.md. Naslednji korak po dogovoru: pokritost
koordinatorja; tega ne mešaj s tem zaključenim korakom ali novim native retryjem.

24. oktober — **Pregled vseh sync poti; dokumentacija brez izvedbe**.
Uporabnik naroči izvorni audit kot podlago prenove. Sol6.1/high podagenti
UI/core/crypto-server, root sinteza in pregled. Glavni dokument:
docs/SYNC_PATHS_AUDIT_2026_10_24.md; podrobnosti docs/audits/SYNC_PATHS_*.md.
Potrjena sourceveriga: novo scopeObserve premakne directory generation/head;
NativeAccountChanges ju vključuje v members/parent access stamp; scope access
izbere content+finance. Account directory hint sam izbere metadata, ne vseh
domen. Exactknown observation/reusable checkpoint varovala ostanejo; ni dokaz
neskončne zanke ali atribucije vseh949HTTP. Koordinator ni univerzalen za
wizard/invite/doc/recovery; pending crypto/payment lahko izbere širši sync;
UI ideje/vrt lahko zapišeta outbox brez takojšnjega controller demand signala.
Dokument loči lokalno osvežitev od HTTP, izvorne vzroke od meritev in predlaga
sled vzrokov, semantične change hints, koordinirane faze ter ciljno nadaljevanje.
Brez runtime popravkov/testov/buildov/launch/HTTP/Docker/telefonov/produkcije,
brez cleanup/commita/pusha. Prejšnji PASS in r6rate/upgrade/restore STOP3
ostajajo; audit ne dovoli četrtega testa ali potrdi produkcijske pripravljenosti.

24. oktober — **r6 lokalni request-limit STOP3; brez četrtega kroga**.
R6 istiMacA/B stage/build/install vsak1PASS,615inputs/8libdeltas, podpisi+
bundle/Keychainidentiteti preverjeni; appcontainerbyteparityUNVERIFIED/TCC,
brezobvoda ali resetov. Root+2independentreviewsPASS: exactfallback4PASS1,
protectionread3PASS2, metadata-onlylist/membergroup3PASS1, wizardcheckpoint
2PASS2. Pri zaščiti legacyinspect PRED freshmembercheck; signedrequests/
receipts/5soriginalclock isti. Metadatareuse ne zajema pull/finance/outbox.
Native rateattempt3 FAIL:949requests/946x200+3x429 v75slogged,601/602/603crypto2
ordinals po600crypto200; log15:22:07directory.status/08authoritysnapshot/
24account.status. Ne trdi odpravljeno ali prihranka; workloadnewchild ni
primerljiv z r5. B poContinue kaže Project A shared (ime/prenosPASS), task
vsebina/assignededit in AownereditBtask šeNEPREVERJENO. Anewchildprotection
Checkfinishfails v429oknu; Binitialwizardgenericerror exactthrowUNKNOWN.
ObeappNORMALQUIT, nativetestSTOP3/no4th. Naslednji odvisni sync testi skipped,
breznovihSend/accept/grant/recreate. OldQAcleanup odložen, vsi podatki/ključi
ostanejo. 177serverhashes parityPASS čezidleupdate; po runtime so legitimne
spremembe, ne trdi celotne runtimeparity. Ownconsole76421 ustavljenprejr6,
boundedlogshowr6 count0; nativefailurestackni dokaz. Telefoni/produntouched.
Dokazi build/qa/sync-redesign-20261024/r6-continuation-final.json +ledger;
docs/SYNC_REDESIGN_IMPLEMENTATION_2026_10_24.md. CentralupgradeSTOP3UNWIRED/
restoreSTOP3partial/relocationpending ostanejo releaseblockers. Nobencommit/
push/release. Nadaljnja diagnoza mora biti nov dogovorjen merjen načrt, ne
ponovitev istega testa pod novim imenom.

24. oktober — **Po odklepu r5: grant + B dostop + prvi prenos PASS; rate limit odprt**.
Isti sveži QA A/B in loopback18821; telefoni/prod/oldQA nedotaknjeni.
B1accept14:27:31UTC, A auto FAIL1 rawreviewpull409; missingpolicy negotiation
sourcepopravek3newPASS. R5 auto grantPASS2 ob14:50:05:1activate200/Bactive/
consumed, originalinvite+acceptancetable samo statechanged/allotherhashesisti.
B alone po cooldown PASS2: dešifriran Sync Space A, Aclosed; selektorB samo
Personal+SpaceA, nobenprivateB. Staleinvitationinput+pendingnotice kljubaccess
je UXbug vpopravilu, neponavljajaccept/grant. PrivateA SpaceB/ProjectB/task/
event/idea/finance100−12.34=87.66PASS lokalno+metadokazi, key/dataisti.
Bsharedtask SHARED-B-TASK-24 ->AactualGUIcontent/CreatedbySyncB PASS1 zBclosed.
Aowneredit istegataska Saved, Bdelivery šePENDING. AProject A — shared in
SHARED-A-ASSIGNED-B-24 assignedB Saved; Bdelivery šePENDING. Prazen eventform
cancelled brezSave. Obeapp normalQuit po429, nobenreset/recreate/manualSync.
Rateburst14:50:37 2x429; ponovitevAalone15:03:40/15:04:27 rate_limited.
Ni hitripoll:30saccount.changes; fragmentedauthoritycontexts. Novo exactfallback
memo4PASS1 +protectionreadphase3PASS2; zdaj group integration+wizardUX vdelu,
prednovobuild rootreview. Max3/issue; noben4.STOP3restore/upgrade test.
Native r5 A/B installed, updatermax5, šeNEstage6 doklerpatchreview. Zbiralnik
nativeconsole PID76421 exactpredicate/JIVIE_SYNC_QA, publicr4-native-console
večinaprazen, neclaimcapturedstack. PHPQAallopboundedcode logger vownedserver.
Aktualniledger build/qa/sync-redesign-20261024/native-scenario-ledger.json in
r5-shared-crud-metadata.json; docs/SYNC_REDESIGN_IMPLEMENTATION_2026_10_24.md.
Obstoječi nonempty policyupgrade STOP3/UNWIRED, explicitrestore STOP3/partial,
relocation pending; NEproductionready. Brezcommita/pusha ali oldQAcleanup.

24. oktober — **Po r3: lokalni pregled, Mac še čaka odklep; brez nove namestitve**.
Po r3 so v izvoru sharingcopy+wizardreturn (2+3novi UI PASS), explicitrestore
in taskcostpravice. Rootfull `dart analyze lib` 0errors/0warnings/502styleinfos,
brez trditve, da so vsi infos stari. Restore server24PASS/clientprotocol2PASS;
repo3poskusi in historicalhelper3poskusi STOP3_UNVERIFIED, brez4.teka. Core
taskcostnova SQLkontrola tudi STOP3fixture, niappFAIL; 2novi UIkontroliPASS
(viewercreator owncost/financewrite; assignee foreigncost task-only). Popravek
vmesne razlage: costChanged veja JE že izločala nedotaknjenstrošek, ne trdi
da je app vedno pošiljal tujcost. CoreallowRecordPolicy+UIgate ohranita
taskauthor/assignee in ločen financeauthor/write guard. Restore samoexplicit
owner/creator, exacttombstone/nearestlive, originalrequestreceipt archiveisti.
Pending PREDpublish/archive za unsupportedcandidate: velika>90KB/imageidea/
table; taskrestore vscope sfinancekey pending, standalonefinancerestore še
NIwired. Ne dodajaj financeodvisnosti običajnim taskedit/pull. Serverreview
našel P1upload-beforeguard in P2historybound63vs64, obapopravka finalsource
pregledPASS; consentGeneration immediate tombstone pravilen. Editorfinal
13source/test analysis0errors0warnings75styleinfos. Restoreevidence
build/qa/local-diagnostics/record-restore-20261024/summary.json. Celotenrestore
NIpotrjen; signedidea/garden terminalclassifier še pending. Ownconsolelog
collector8469 exactpredicate preverjen/ustavljen, nobenapp kill ali stop.
Centralupgrade STOP3/UNWIRED nespremenjen. Vsi novi nativeCRUD/grant testi
čakajo Macunlock (vprašanje že poslano), ista povabila/računa/ključi, brez
resend/register. Ne dotikajse telefonov/prod/oldQA in ne briši starihokolij.
Končni rezultati v docs/SYNC_REDESIGN_IMPLEMENTATION_2026_10_24.md in
build/qa/sync-redesign-20261024/client-core/summary.json. Brezcommita/pusha.

24. oktober — **Prenova synca v izvedbi; sveža Mac A/B r3, čaka odklep**.
Izrecno novo naročilo dovoljuje kodo/lokalne teste/nove QA, ne telefonov ali
produkcije. GPT6.1Sol/high podagenti, root pregled. Novi loopback Docker
jivie-sync-redesign-20261024 (18821HTTPS/18822Mailpit), dve ločeni identiteti
synca20261024/syncb20261024, brez starih baz. Oba vault wizard GUI PASS,
računa A/B registrirana+emailverified+accountrecoveryfiles, ključi ohranjeni.
A Sync Space A id78b36a24-f323-4fc5-98d2-d855f2b53177 policy1; prvoCreate
PASS brezretry (začasno unconfirmed besedilo NI FAIL, popravljeno medbusy).
Scopeprotection FAIL1 strict14catalog zaradi3novihdescriptorfields; r3PASS2:
original14/hash ohranjen, outerrecordPolicyVersions hints. account.changes
metadata-routing gap popravljen2actualrouterPASS, r2HTTP200. Rootone-shot
30sdeadlinePASS1 real200msprobe, r3 vidni30sprobeintervali; r2 prej60s
quantization. Scope/data/policy hashes obPHPupdate isti, nativevaultbyte
parityUNVERIFIED/TCC brezobvoda. A1Send na novBemail PRED Bidentity; isto
pending povabilo ec4c7869-98f1-4cda-b474-b9f37a3faf7b, recipientnull.
Mac sezaklene predBaccept: CUAactionni potrjen, SQLpending/0acceptHTTP.
Uservprašanzaodklep; neponoviSend/register/vault/ključi/protectionPASS.
NadaljujISTIpovabilo po odklepu, Avidnoodprt zaautomatskigrant. SharedCRUD,
privateSpaceB/ProjectB, konflikti/nativeautoapproval šeNOTSTARTED.
StariQA/telefoni/prod nedotaknjeni, starih okolij šeNEbriši. Max3/test.
Centralni crossdevicepolicy-upgrade naslednik STOP3/UNWIRED, obstoječih
nonempty prostorov neaktiviraj; relocationpolicy pending. Blobtargetsource
+server25/client3/SemanticMAC1 PASS, r3 vključeno, realHTTPblobNEpreverjen.
Po r3 nastajajo samo še ciljna copy/return-from-wizard in explicitrestore
izboljšava (owner/author, exacttombstonehistory, nobroadrevive); ne trdi še
končaneizdaje. Rootlog docs/SYNC_REDESIGN_IMPLEMENTATION_2026_10_24.md,
ledger build/qa/sync-redesign-20261024/native-scenario-ledger.json.
Zasebnepoverilnice/datoteke Library/Application Support/JivieLocalTest/
20261024-sync-redesign, neizpisuj. Trenutna veja main, brezcommita.

# Navodila za delo na projektu

24. oktober — **Prenova IZRECNO ODOBRENA; lokalna izvedba v teku**.
Najnovejše uporabnikovo naročilo nadomesti spodnji zgodovinski prepovedi
izvedbe med razpravo. Sol6.1/high podagenti: redesign_server (metadata probe,
nato permission protokol), redesign_coordinator (30s coordinator/delta),
redesign_editor (local-first taskeditor, nato avtorstvo/prava admission pravila).
Root pregleduje in ureja domenske UI invalidacije ter sveže izolirano okolje.
Nič telefonov ali produkcije. Starih QA/baz/ključev/PASS ne ponavljaj ali briši.
Nov QA jivie-sync-redesign-20261024, loopback18820/18821/18822; pripravljeno,
še NE zagnano. Dva NOVA Mac bundle/Keychain/storage, nova A/B po zaključeni
izvorni prenovi; A foreground ob sprejemu povabila, shared prostor A in
zasebni prostor B/projekt B. Stara okolja očistimo šele po preverjanju novega,
ohranimo potrebne podatke/ključe/dokaze; brez global prune. Max3poskusi/težavo.
Izvedbeni zapis docs/SYNC_REDESIGN_IMPLEMENTATION_2026_10_24.md. Ne trdi,
da faza1 že implementira celoten načrt/authorpolicy/merge/native rezultate.


24. oktober — **Potrjen 30s pregled sprememb; Firebase samo uporabniška obvestila**.
User naroči samo popravek načrta, BREZ KODE. En koordinator med aktivno
uporabo vsakih30s preveri samo stanje sprememb računa, nato prenese samo
spremenjene podatke/obsege/domene in potrebne odvisnosti. Nochange pomeni
brez contentpull/financepriprave/fullrefreshLocal/module reload. Atomarna
strežniška evidenca sprememb, perdevice cursor, napredek po verifieddurable
apply; deletes/accesschanges vključeni. Save pošlje takoj v ozadju, startup/
resume/reconnect/manual skozi isti coalescing. Brez prekrivanja timertekov,
napakebackoff, nobeno jamstvo background/closed izvajanja. Firebase za
DEJANSKA uporabniška push obvestila, ni syncchannel/pogoj/tihsignal.
To NADOMESTI stare predloge60s/push-driven sync; interval ni več odprt.
Plansection4+merila posodobljena v docs/E2EE_MOBILE_SESSION_2026_10_24.md.
Brez runtime/test/build/install/HTTP/VM/phone/server/prod dejanj. Čakaj na
izrecen začetek kode; druge nepotrjene permission/perf podrobnosti ostanejo.

24. oktober — **Načrt poenostavljen: obstoječe avtorstvo, brez novega postopka**.
User izrecno potrdi uporabo obstoječega avtorstva. Izvor javne30/6c8a2fc in
podlage31/5fe4fdf ima generic+finance created_by/updated_by, tables created_by,
attachments owner_account_id; update ohrani creator. UI fieldabsence ni
dokaz manjkajočega avtorja. Plansection7 popravljen: ohrani obstoječe avtorstvo
skozi E2EE migracijo/projekcijo, brez wizard/rekonstrukcije za vse/owner-only
omejitve starih vnosov. Konkretne manjkajoče podatke obravnavaj šele ob dokazu.
To ni več odprta produktna odločitev. Samo docs+ta navodila, brez kode/testov/
naprav/strežnikov. Ostali predlogi (60s, assignee delete/reassign, attachments)
še niso s tem izrecno potrjeni. Počakaj na uporabnikov začetek izvedbe.

24. oktober — **Dogovor prenove sinhronizacije; samo načrt, BREZ KODE**.
Userpotrdi owner vsevprostoru/author svoje/taskassignee task; nakupcheckbox
vsičlanizdostopom, deletecelotestujimizapisi samoowner. Owner ni hostadmin
in ne dobi zasebnihprostorovčlanov. Celovit načrt je v
docs/E2EE_MOBILE_SESSION_2026_10_24.md razdelek »Načrt prenove
sinhronizacije celotne aplikacije — dogovor 24. oktobra«. Local-first
open/save, enkoordinator, scopedchanged-only refresh, read ni localEdit,
client3waymergeE2EE, konfliktnezadrži drugih zapisov, ohranitev exactsigned
requests/receipts/ključi/drafts. Moduleposebnosti+upgradecompat+faze+merila.
60sforegroundpoll/300msopen/1ssave so PREDLOGI ne potrjeneobljube.
Odprto assignee delete/reassign, attachmentrights,
tehničnirolemappingbrezspremembedogovora, intervali/perfbudget. Authorpolicy trenutno NI
implementirana; ni dovolj skriti gumba. Brez runtime/test/build/install/
HTTP/VM/phone/server/prod dejanj. Ne začni izvedbe med dogovarjanjem.

24. oktober — **Izvorni pregled prepletanja osvežitev; brez novih testov**.
User zahteva širši audit pred nadaljevanjem. 3GPT6.1Sol/high UI/core/crypto,
root synthesis/review. Docs/E2EE_MOBILE_SESSION_2026_10_24.md razdelek
Raziskava prepletanja osvežitev vsebuje graf, inventar UI in naslednje delo.
Potrjeno taskopen→await finance choices tudi brezstroška; choices uporablja
_edit→async sync demand. Timer3s local refreshLocal+syncWork, NE3sHTTP;
drained fullsync next60s/backoff15/30/60. refreshLocal vse nonrevoked scopes,
vedno state+personalChanged→organizer/localspaces/ideas/garden/payments
reload fanout; sharedideas2signals, payments2invalidations NI exact2HTTP.
Ni dokazane neskončne zanke; busy/sync/lease/schedule guardi ostanejo.
UI choices brez combined finance context; ensure lahko vzdržuje podpisan
selector, crypto perpartition queue; lokalno branje ni vedno cheap/no-write.
Fast Vsi preview ostaja, Uredi težja pot; taskdata zajeta pred await ostane
v draftu. Testfinance refresh no-op, firstframe preview test ni editorperf.
20s/timeout/429/cryptoCPU/DBčas/transienterror vzroki NEIZMERJENI.
Predlog: meritev ozkih faz, read/edit ločitev, local-first taskdialog,
scoped/coalesced changed-only projekcije, ohrani identity/revoke/finance
access/receipts/pairedcost. Brez runtimeedit/test/build/install/HTTP/VM/
phone/server/prod dejanj ali ponovitve PASS. Mobilni testi čakajo odzivnost.

24. oktober — **Oba mobilna prenosa USER PASS; odpiranje opravila ~20s**.
User iPhone freshreopen vidi oba dodatka: reverse Samsung→iPhone GUI PASS,
ne ponavljaj obeh prenosov. User poroča Samsung slowopen in iPhone~20s
(prej≥3s), ocena ne meritev. Naslednji cilj lokalna diagnoza taskopen,
novi mobilni scenariji začasno počakajo. Sourceconfirmed shared task await
refreshFinanceAccountChoices pred dialogom tudi brez stroška; policy/choices/
refreshLocal pot, ne še runtime20s proof. Transient sync vzrok še UNKNOWN.
Brez phoneactions/VM/HTTP/rebuild/runtimefix ali starihPASS. Podatki isti,
produkcija nedotaknjena. docs/E2EE_MOBILE_SESSION_2026_10_24.md.

24. oktober — **Samsung reverseSave: transienterror→synced; Awrite200**.
UserSamsungSaveclosedthenerror. RootMacAndroidmirrorONLY, fresh10:27
USKLAJENO/lastsuccess10:27/attempt10:26/0queues; nophonebutton. NEWreverse
readonlyVM1 at08:28:23: fullseq19 08:28:16 errornull/unresolvedfalse/queues0,
exacttaskwire/model41chars updated08:26:31 (prior30), iPhonemarkerretained.
Noeval/invoke/business/UI/sync. Server1querysnapshotexacttaskAwrite200
08:26:32/expectedRevision2→rev3/sequence9/ownAdevice;7recentAreceiptsall200.
PrevioustransientreasonUNVERIFIED; oldstartup3budgetexhausted, latestVMerror
cleared. No guessed429/conflict/network. No newbuild/retrySave/manualsync.
NEXTuseriPhonefreshreopen task (oldeditorPreklicibezSave), confirmbothlines.
iPhonereadreverseNOTYETPASS. Evidence mobile-update-20261024/android/
reverse-edit-20261024 and reverse-edit/server. Laterdiagnosticimprovement:
boundednewfailurehistory beyondfirst3startupcycles. Docsupdated.

24. oktober — **iPhone→Android prikaz po reopen USER PASS; naslednje obratna smer**.
UserSamsungPrekliči/reopen vidiTest iPhone24, prvi prenosPASS tudiGUI.
BrezponovnegaSave/manualSync. Staleopeneditor je potrjenaUXugotovitev;
arrival/open timingneizmerjen. Zapisana izboljšava: pristineauto-refresh,
dirtynewversionnotice+preserveunsaved; neimplementirano. iPhoneopen≥3s
userobservation šeundianosed. NEXT: iPhone stari obrazecPrekliči brezSave;
SamsungistemutaskuDODAJTest Samsung24 obohranjenihopombah,1Save, nato
reopeniPhonepreveriobevrstici. ReverseprenosšeNEPREVERJEN. Nobenreinvite/
grant/register/FILE/manualSync/repeatPASS. Docs/E2EE_MOBILE_SESSION_2026_10_24.md.

24. oktober — **iPhone→Android opomba v modelu PASS; stari odprti osnutek**.
UseriPhoneSaveclosed, S25editor markerabsent. ExactserverBtaskwrite200
08:16:27UTC rev1→2. AndroidreadonlyVM3boundedattempts (1endpointfixtureFAIL,
2literalread,3normalized+wirebinding): currentmodel30chars hasFROM-A+
normalizedtestiphone24; activeeditordraft15chars old/noTest. ActualiPhone
screenshottext »Test iPhone 24«, literalTEST-iPhone-24firstcheckfalse ni
prenosFAIL. Modelwirebindingexact, syncseq13 08:22:39UTC errornull/unresolved
false/queues0. NoVM eval/invoke/businesscalls/UI/sync/save; forwardsremoved;
no4VMread. Evidence mobile-update-20261024/android/first-edit-20261024/
current-state-attempt3.json + first-edit/server/*.json. NEXTuserSamsung
Prekliči(brezSave), reopenistoopravilo preveriTest iPhone24. Don'tredoSend/
Save/sync. OpenUX staleeditor needs visible newerdata indication preserving
unsavededits; exactarrival/open timingUNVERIFIED. UseriPhoneopen≥3s observed,
separateresponsiveness issue recorded/notmeasured/notdiagnosed. Docsupdated.

24. oktober — **user Preveri in končaj → Utrip na obeh PASS**.
User potrdi zaključekaccountprotectiončarovnika naiPhonu inAndroidu.
PredhodninativeautosyncPASS ostane; brezagentUI/sync/rerun. NEXTnovtest:
iPhoneistiMOBILE-PROJECT-1/MOBILE-SHARED-1, kstariopombi DODA vrstico
TEST-iPhone-24 in1Save, potem report/preverinovprenosnaAndroid. Ne prepiši
stareopombe, nepovabi/regrant/register/FILE. Novedit/prenosšeNEPREVERJEN.

24. oktober — **iPhone po Continue autosync PASS; čaka Preveri in končaj**.
UserContinue→Zaščitapovezanihpodatkov, freshDeviceHub canFinishtrue,
MobileE2EE20261018/MOBILE-PROJECT-1 committedtext. Freshiosnative-read/
20261024T081203461838Z.json startup1 08:11:46–56UTC completedtrue/code none/
leaseClaimedtrue/workUnresolvedfalse. Prvi actualiOSfullsyncPASS po popravkih;
agent UI0/sync0/build0, AndroidprejšnjiPASS neponovljen. NEXTuserSAMO
Preveri in končaj na iPhonu, report; nefinance/ključi/invite/grant/FILE.
IzidaccountcompletionšeNEPREVERJEN. Dnevniki v mobile-update-20261024.

24. oktober — **prvi ročni zagon: Android autosync PASS; iPhone KnownContinue**.
User odpreobeQA, S25 kažeZaščitapovezanihpodatkov. SvežiAndroid20261024v1
startup1/2 completedtrue/errornone/leaseClaimedtrue/unresolvedfalse,
08:07:14–28 in08:08:29–41UTC; agent ni sprožilSync/UI. NativeAndroidautosync
PASS, necompletewizard/dvosmerniprenos. Dokaz android/diagnostic-read-
20261024T080904Z.json. Readerfixedexec-out→shell-T zaradi missingfile
falseexit0/JSONparse, noappchange. iPhone DeviceHub screenshotshowsknown
cleanupwarning/staredatoteke/Poskusiznova/Nadaljujvlokalnepodatke. iOS
newnamespaceinventoryCoreDeviceerror, records[] ni dokazsynca aliodsotnosti.
NASLEDNJE userklikne SAMO Nadaljuj v lokalne podatke naiPhonu in poroča;
Android ne ponavljajsync. Breznovihbuild/install/reset/invite/grant/prod.

24. oktober — **oba ločena mobilna QA posodobljena; čaka uporabnikov prvi sync**.
User priklopi S25/iPhone11 istiWiFi in naroči vzporedna Android/iOS agenta;
Sol6.1/high, rootreview. HEAD149ed06 v obeh ISTIH QAworkspace, brez fullcopy.
Android si.triparna.jivie.e2eetest.android20261018 APKbbdcdbbb…1build1install-r,
isti signer/UID10292/dataDir,4vaultfiles2.941.318B byteparity, prodGooglePlay
si.triparna.jivie APK/meta/process untouched. iOS isti .ios20261018
IPA070388ae…/AOT3503bf81…/616inputs,1archive1actualinstall, isti profile/cert/
Keychainservice/group,4vaultfiles4.157.830B byteparity. Containerpathchanged,
noKeychainread/TCCbypass. QA reopenedPID2783: guardstopBEFOREinstall,
normalstop+freshcurrentbackup (samehashes), no rollback; oldguard retained.
Oba closed/agentlaunch0/UI0/sync0. QA-onlyfreshdiagnostic namespace
jivie_qa_mobile_sync_20261024_v1 v ApplicationSupport,3startup+3manualfull,
18filesmax8KiB, firstCAUGHTcode/phase/allowedframes in samecyclecompletion;
firstcaught ni nujno rootcause. Newlogger smokePASS1, scoped0error0warning/
1preexistingfinanceinfo. Nativeactualsync UNVERIFIED, uspešnih testov ni ponovitev.
Localmobile18801 sameSID/LAN/renewedCA b9af…valid20Nov, deployed17PHP/186files,
schema21 additive2emptytables,219olddata tables+alloldDDL exact/versionrowonly.
Privatecoldbackup retained; config/TLS/keys/4ownedIDsimages isti running.
Preparation1inactiveportfixtureFAIL,2privateWALsnapshotfixtureFAIL before
livechange;3targetchecksPASS then externalothercontainerparityFAIL due
observedaidiagramerrollout. No4th, readonlyfinalreadytrue; othercontainers
untouched, NEtrdi globalparity. 1publicstrictTLS200/0authbusinessRPC.
FCMserverdisabled/0registrations, QAappsnoFirebase/iOSnoaps: OS push šeNI
nastavljen; inapp/foregroundtest mogoča. StrežniškizajempreparedINACTIVE.
Android16cache1.420.058.624B+iOS5cache1.189.871.616B removed;
packages/source/dSYM/evidence/backups held.
Naslednje: uporabnik odpre samo iPhoneJivieTest, po potrebi knownContinue,
isti skupniprojekt/oblaček, report; neponavljajinvite/grant/register/FILE.
Read `python3 build/qa/jivie-mobile-update-20261024/ios/read_diagnostics.py --after-user-test`;
Android reader v isti androidmapi. docs/E2EE_MOBILE_SESSION_2026_10_24.md;
dokazi build/qa/jivie-mobile-update-20261024/. Produkcija nedotaknjena.

24. oktober — **isti čakajoči podprostor in štiri odprte kontrole PASS**.
Novo uporabnikovo naročilo dovoli nadaljevanje; Sol6.1/high podagenti,
root/neodvisni pregled. Nov datiran max3 proračun, prvotni STOP3 in hash obeh
zgodovinskih ledgerjev ostaneta nespremenjena. Brez runtime popravkov.
Isti owned59780, računa/ključi/povabilo/shrambi; HTTP continuation PASS1,
131,761s/6korakov/sourceb830a768…/733inputs. Baseline/izvirni3podpisi PASS;
isti child foreground completed1/pending0, recipient offline0calls. Recipient
nadaljuje istiaccept, navadni sync errornull/unresolvedfalse; oba ohranjena
projekta vidna v repo, plaintext/proofhash enaka. Consumednotice hidden/open
expected403. Parenthead/epoch2/receipt200/Send/accept/activateproofs isti;
child zdaj epoch2/2člana. Ni novegaSend/register/accept/parentmembershipmutacije,
lostACK/stariPASS niso ponovljeni. 865HTTP/864x200+1expected403/0actual429;
pacing, NI speedbenchmark. Pushreferenca cancelled0attempts.
Odprte4kontrole PASS: manual3 prvi dejanski tek, queuedread drugi. Prvi filter
manual imen ni izbral zaradi leadingblank; queuefixtureFAIL zaradi privzetega
crypto cursor adapterja brez identitete. Test-only failclosed legacyrouter,
ni fakekeys/odstranitve produkcijskega varovala. Queue dejansko inbox.read→
notification_missing, preservedcommand čez displayrefresh, potem inbox0/
commands0/errornull/scopenotblocked-notrevoked. Manualmismatch trust0/grant0.
Meja: sintetični notification/widget/SQLtest, ne crypto/nativeproof.
Scopedanalysis0issues; zgodovinski FAIL ostanejo. Owned59780 spet ustavljen,
freshotherContainerStateOrImageChanges[], isti3volumi ohranjeni. Telefoni,
produkcija/stareQA/18811/59779 nedotaknjeni, brez build/install. NativeAPNs/FCM
in mobilni prikaz še NEPREVERJENI; naslednje testnapaketa in uporabnikov ročni
pregled. Ne ponavljaj teh PASS. docs/E2EE_INVITATION_FOREGROUND_APPROVAL.md;
dokazi invitation-approval-continuation-20261024 in
invitation-foreground-approval-20261024/ui v build/qa/local-diagnostics.

23. oktober — **obvestilo po sprejemu in foreground dokončanje; HTTP DELNO/STOP3**.
Uporabnik izbere običajno email povabilo za nov račun; neodvisna skrivnost
spodaj ZAVRNJENA. Sol6.1/high server/core/UI, root in neodvisni pregledi.
Prejemnik izrecno sprejme, originalni pošiljatelj dobi exact obvestilo; nov
potrjen Send na isti napravi lahko v resumed/current account samodejno
preda ključe. Brez background workerja/pollinga/autoaccept/starih grantov.
Same rights/policy/identity, verifiedCheckpoint, exact parent+child reviewID,
receipt-only consumed continuation, foreground guard tik pred pošiljanjem;
generic resume preskoči auto provenance. Wire invitation.accepted (interno
crypto2 prefix); notice ni authority, fresh exact open/proof binding.
Consumed/revoked prekliče unsent push; lastni stale read ob še veljavnem scope
vrne notification_missing namesto false revocation. Inbox refresh display-only,
bounded5pages, pending read orchestration ohranjena; brez novega fullsync.
59različnih novih ozkihPASS:19PHP+20core+11UI/data+9canonicaljournal.
FixtureFAILi ohranjeni;1core uspešen primer se je pomotoma ponovil zaradi
filtra in ni štet ponovno.3manualpage+1queuedread continuation UNVERIFIED/
STOP3, explicit skip z razlogom; brez4.tekov. Scopedanalysis0error0warning,
UI0issues, core1stariinfo+testinfo. Native/APNs/FCM/produkcija NEPREVERJENI.
Lastni novi127.0.0.1:59780/owner+registriran recipient. HTTP3zagoni: prvi2
fixtureFAIL(deliveryQueuedv4/publicURL), istiSend/mail ohranjen brez ponovitve.
PASS setup,parent+child/history,Send,realregister/confirm/ownkeys,explicitaccept
owneroffline,exactnotice/crossaccountdenial,backgroundnogrant,realparent200
lostACK. Restart parent originalreceipt confirmed/sameproof/1activate0resend;
childjournal nato crypto_key: UUIDmapkeys kršijo CryptoJson. Popravljeno v
sortedlist{scopeId,reviewId};9novih lokalnihPASS2, brez4.HTTP. MainSTOP3
ostane, childcompletion/recipientread NEPREVERJENA. Parent2člana/epoch2,
child1član/epoch1, pendingjournal/podatki/ključi/volumi isti; pushcancelled0attempts.
0actual429 s pacing, ni speedbenchmark. Lastni59780ustavljen, freshother
ContainerStateOrImageChanges[]. Telefoni/prod/stariQA/59779 nedotaknjeni.
Poročilo docs/E2EE_INVITATION_FOREGROUND_APPROVAL.md; dokazi lokalno v
invitation-approval-20261023 in invitation-foreground-approval-20261023.
Nadaljevanje samo po novem dogovoru: ISTI child pending in recipientread,
ne ponovi Send/register/accept/parentactivation/starihPASS/ne ustvari novega para.

23. oktober — **nov račun brez čakanja: predlog, izbira kanala PENDING**.
Obstoječi v5 je zaključen v b4648a7. Samo izvorni pregled in dokumentacija:
docs/E2EE_NEW_ACCOUNT_INVITATION_DESIGN.md. Osebno poslana pošta/sistemsko
deljenje neodvisne skrivnosti še čaka uporabnikovo izbiro UX; ta pot še ni
izvedena. Omejeni principal in nova različica sprejemnega protokola sta predlog,
točna podpisana semantika še v analizi. Lastnik ne ustvarja računskih korenov
prejemnika; skrivnost ne sme skozi host SMTP ali host HTTPS JavaScript.
Brez runtime sprememb/testov/native/telefonov/QA/strežnikov/produkcije;
stari podatki/podpisi/ključi in PASS ostanejo, nič ponovitev ali commita.

23. oktober — **obstoječi E2EE račun sprejme brez lastnika; lokalni HTTP PASS**.
Novo naročilo brez čakanja nadomesti spodnje odprto vprašanje. Sol6.1/high
implementacija in root/neodvisni pregled. Send podpiše točnega prejemnika in
pravice, pripravi encrypted grants celotnega grafa, šele objava sprosti email.
Obstoječa prijava in ključi zadostujejo za dodaten prostor; en podpisan sprejem
in exact receipt odpreta prostor brez owner-online/grant/relogin. Send je že
kriptografska odobritev prejemnika, host vodi consent/SQL lifecycle; marker
ni crypto consent overlay. acceptedAccountIds je display-only. Host nima
berljivih ključev; first-use directory trust ostane, ne trdi malicious-host
identity proof. Nov neobstoječ račun ostaja v4/owner-grant; brezčakalna pot
zanj NI izvedena. Stari app potrebuje nadgradnjo za novo podpisano glavo.
Schema21 je additive/two tables, stara povabila/podatki/podpisi ohranjeni.
Explicit sameSend po restartu najprej read-only izbere en exact unfinished
draft; dvoumnost ne pošilja, nato receipt-first isti request/token/keys.
Brez startup workerja/timerja. Odpravljena prava checkpoint napaka: applied
publish invalidira outer authority memo pred fresh signed reconcile; pending
se ne šteje completed. 35 novih lokalnih kontrol PASS: UI7/PHP24/checkpoint2/
retryselector2; fixtureFAIL in superseded17 PHP dokazov ohranjeni, ne štejejo.
Lastni localhost59779/4 sintetični računi: mainSTOP3 ohranjen (dva dejanska
checkpointFAIL popravljena, SendPASS3 nato malformedprobe422/fixtureFAIL).
Ni main4. ACKPASS3 uporabi isto povabilo in po dropped200/restart samo exact
receipt: skupaj1accept/0resend, owneroffline0requests, B oldspace/session isti.
RevokePASS1; tamperPASS3:1wrongaccept/409, falseconsumed brez lastnega podpisa
zavrnjen pred ključi. GraphSendRestartPASS1/313,012s: parent+existingchild
policy3, outage predpublish/heldmail, ownerrestart/newUIid exactsameSend in
vsi originalni hashes isti, mailpending, oba preaccept403, enaccept/readboth
owneroffline0HTTP/0attempts; B oldspace/session ohranjen. 11HTTP zagonov,
0actual429 s pacing300/61s, NE speedbenchmark. Končni sourcebcb372de…726inputs
unchanged. Ni native/mobile/financeplaintext/4click oziroma productionready
dokaza. Telefoni/produkcija/stari MacA/B/Docker18811 nedotaknjeni.
Lastni59779ustavljen; freshotherContainerStateOrImageChanges[]. Vsi klienti,
ključi/volumi ostanejo; private10.189.018B/public361.688B pred finalsummary,
serverdata4.669.440B. Scopedanalysis0error0warning/UI5starihinfo/protocol1.
Končni metapodatki final-bounded-summary.json/source final-source-manifest.json.
Dokazi local-diagnostics/invitation-preauthorization-20261023; pogodba
docs/E2EE_PREAUTHORIZED_INVITATIONS_V5.md in končni sklop
docs/UX_SHARING_REVIEW_2026_10_23.md. Starih PASS ne ponavljaj.

23. oktober — **priprava enotnega soglasja; samodejna odobritev še NI izvedena**.
Po uporabnikovem »izvedi« Sol6.1/high podagenti ter root/neodvisni pregled
pripravijo neodvisni del: Send ostane pri prostoru; prejemnik vidi en končni
»Strinjam se in sprejmi«, podpisano vlogo/prejemnika/rok in razlago vidnosti.
Review je vezan na exact invitation/scope/creator/account/device/token/server;
zamenjan ali napačen odgovor ne omogoči sprejema. Pošiljateljev email je
trenutni verified email istega creator account, host display, ne identityproof;
final sender je iz istega verified response, ne starega preview. Stari host
ima fallback. Recipient ne zaupa vstavljenemu proposedMember. Final accept
uporabi pregledan proof in obstoječi fresh verifier, brez dodatnih duplicate
inspect/trust klicev. 31 novih lokalnih kontrol PASS (18 metadata+13 UI),
3 fixtureFAIL ohranjeni; starih PASS ni ponovljenih. UI začetnih8 pred zadnjo
binding utrditvijo, nato5 novih; zaključna copy samo source/genl10n/analyze.
Analiza0errors/0warnings/5starihinfo. Brez build/install/GUI/real invite/HTTP;
en ephemeral readonly/network-none PHP container, samo memorySQL, odstranjen.
Telefoni, obstoječe QA in produkcija nedotaknjeni. Stari manual grant/policy
in ključi ostajajo; NE trdi celotnega 4-click toka ali offline sprejema.
Odprto vprašanje uporabniku: ali je dovolj avtomatski grant, ko se lastnikova
aplikacija poveže? Novi račun ob pošiljanju še nima ključev, fhi4 pozna SMTP
host; token ni skrivnost za key escrow. Brez odgovora ne spreminjaj te meje.
Dokazi invitation-email-display-20261023 in invitation-review-20261023 v
local-diagnostics; stanje in nadaljevanje docs/UX_SHARING_REVIEW_2026_10_23.md.

23. oktober — **r20: povabila in projektni UX; lokalni in ozki Mac pregled PASS**.
Novo naročilo za preostale ugotovitve; Sol6.1/high implementacija ter root/
neodvisni pregled. V4 kartica je kratek povzetek→Preglej povabilo, končni
pregled kaže preverjena dovoljenja; brez trditve o manj klikih celotnega
deljenja. Naslov pred grantom ostaja šifriran/neznan; jasen fallback in
account-bound host display pošiljatelj, ne identityproof. Viden pending/
Potrdi dostop; lifecycle/return osvežitev5s/currentroute/account/singleflight,
brez polling/autoaccept/grant. Manjkajoč linkcheckpoint uporabi previewID
samo za status; exact signed intent še obvezen pred aktivacijo. Notranji
števci skriti; exact sole canonicalproject odpre detail, ambiguous ostane
list; categoryfilter ne skrije dedicatedroot. Meniji poenoteni/lokalna
kopija pravilno poimenovana.33novihkontrolPASS(13metadata+10nav+10UI),
fixtureFAIL ohranjeni; zadnji reloadAfterBusy clear samo source-review,
ni34.PASS. Native r20 A/B:1build+1install vsak,1novGUI pregled vsak:
Projects→isti projekt neposredno, en Sharingandmembers, pričakovani meniji.
Brez clickmembership/CRUD/manualSync/reinvite/accept/grant/oldPASS.
224HTTP200/0actual429, ne speedbenchmark. KnownContinue oba; začetni
AX stale click A nedostavljen, ne appFAIL. NormalQuit oba/procesaodsotna.
Backend samo1PHPdisplaydelta,183files/schema20/config/TLS isti; fresh
otherContainerStateOrImageChanges[],4drugeappmetapodatki isti. Vaultbyte
parity UNVERIFIED/TCC brezobvoda.8cachemap3.328.540.209B odstranjenih;
592sourceinputs/instanco, paketi/ključi/podatki/dokazi ohranjeni. AOT
A40a7ad52…/Bc8a4d331…; nativepovabilo/mobile/produkcijskaizdaja še NE.
Poročilo docs/UX_SHARING_REVIEW_2026_10_23.md; dokazi sharing-followup-,
sharing-ux-fixes- in project-navigation-ux-20261023 v local-diagnostics.
Final environment e7400ecf… v zasebnem share-20261019/r20-final-environment-metadata.json.

23. oktober — **Mac: prenos, imena in neposredni člani PASS**.
Novo naročilo: najprej429, nato projectroot/članstvo in imena; Sol6.1/high
implementacija ter glavni/neodvisni pregled PASS. Samo isti Mac A/B in
lokalni18811, brez telefonov/produkcije/resetov/ponovitev starihPASS.
Točne observations/inventory strani se združijo le znotraj istega5s lease,
64vnosov/512KiB; dohiten observationcursor najprej preveri svež podpisan
lastni imenik. Mutation/pin/account/lifecycle/napake varovala ostanejo,
600/60s omejitev ista. Imena so account-bound strežniški displaymetadata,
ne identitetni dokaz; podpisane vloge iste, največ100imen/izrecenfallback.
R18 isti task UX26 deljenje – dokaz A v B pri B PASSposkus2; A/B imena
prekSpaceSettings PASS,505HTTP200/0actual429. B stari pending1/blocked1
ostane, ne trdi cleanqueues. Nova neposredna pot na obeh FAIL1 zaradi
wireUUIDv8 namesto canonicalUUID; SQLaddress/projection binding popravek
po3SQL+1actualscopes novihPASS1. Skupaj49različnih novihlokalnihPASS,
prejšnjiFAIL/fixtureizidi ohranjeni; brez ponovitve uspešnihkontrol.
R19 istiProjectdetails→Sharingandmembers ENklik PASSposkus2 na A in B:
točen naslovprojekta/člana/Owner/Member/prvotnosprejetopovabilo. Noben
manualSync/CRUD/reinvite/grant ali ponovitev prenosa.287HTTP200/0actual429,
ne speedbenchmark/stalnojamstvo429. ObeappnormalQuit/procesaodsotna;
vaultbyteparity ostaneUNVERIFIED/TCC, brezobvoda. Odstranjenih8obnovljivih
cachemap,3.397.356.145B; paketi/izvori/dokazi/podatki ostanejo. R19AOT
A514eea67…/B991b3637…, oba1build+1install; backendr18/183datotek,
config/TLS isti, freshotherContainerStateOrImageChanges[]. DrugiUX (povabiloEncryptedspace,
dvojniJoin/skritočakanje/podvojenimeniji/listasamegasebe) nespremenjen.
Poročilo docs/UX_SHARING_REVIEW_2026_10_23.md; dokazi v
build/qa/local-diagnostics/{request-volume-fix,project-members-labels}-20261023/
in sharing-ux-20261023/*r18*public.json ter *r19*public.json.
PrvotniSTOP429 in r18 neposredniFAIL ostajata ohranjena zgodovina.

23. oktober — **dve aktualni Mac instanci: deljenje PASS, nov prenos STOP429**.
Uporabnik naroči UX pregled deljenja/klikov/menijev; Sol6.1/high okolje in
izvorni pregled, root GUI. Brez runtime sprememb, telefonov ali produkcije.
A r16/B r17 uporabljata logiko1bbc4fd; B1build+1install na isti shrambi/
Keychain/CA. Vaultbyteparity UNVERIFIED/TCC, brezobvoda. Novi projekt
UX26 Projekt A – deljenje, isto A/B, parentMAC-SHARE-SPACE; stari B revoked/
pending1/blocked1 ostanejo. Inviteusername1/accept1/ownergrant1/Bresume1
PASS; brez ročnihkartic. Izbrana pot10navigacijskih/potrditvenihklikov,
neglobalniminimum. ProjektEdit→Members FAIL1 napačno zunanjelink opozorilo;
source rootIdgap kandidat, liveNULL ni prebran. Space settings pot PASS.
Drugičlan je Jivie/Jivie, recipient Encryptedspace brezimena, dvojniJoin,
pendingkey skrit brezstatusa, podvojeniprojektmeniji/listasamegasebe.
A novoopravilo UX26 deljenje – dokaz A v B shranjeno1/Synced12:47/0/0/0;
read-only appliedreceipt10:46:57UTC task+intentrev1 potrjen. B prikaz še
FAIL/STOP po1manualSync Too many attempts; NE ponovi povabila/granta/
vnosa/starihPASS, nadaljuj istoopravilo. Pasivno10:38:42–10:48:59UTC3275HTTP:
3269x200/4x429/1x403/1x499;429inventory/observations/inbox/snapshot.
SkupniIP600/60s, trailing60s694/602/608/602 zaoba; točenhistbucketinference.
ObeappnormalQuit/procesaodsotna.4Bcache1.664.419.659B odstranjeni;
paketi/izvori/dokazi/podatki ostanejo. Ni novefullsourcekopije.
Poročilo docs/UX_SHARING_REVIEW_2026_10_23.md; pasivnidokazi
build/qa/local-diagnostics/sharing-ux-20261023/ in zasebnicandidate-b-r17/.
Naslednji predlog:429izvor, projectrootčlanstvo/imenauporabnikov, potemUX.

23. oktober — **Mac sync po dokumentih, iskanje in čitljivost popravljeni**.
Izrecno naročilo: Sol6.1/high podagenti, root/neodvisni pregled PASS;
samo ista Mac Share A in lokalni18811, brez telefonov/produkcije/starihPASS.
Diagnostična r15 originalni autosync09:53:59UTC: content_canonical/table/
ArgumentError→invalid_response, frames[]; native throwline ni neposredno
prebran. Pravi SQL+repo baselinePASS2 pofixtureFAIL1 potrdi enum byName.
Crypto pull zdaj strani po100preverjenih vrstic, typebinding in eksplicitno
content table/attachment prepusti obstoječemu documentadapterju; cursor po
zadnji pregledani vrstici, unknownfailclosed, brez reset/brisanja/ključnih
sprememb.8novih routing/seam kontrolPASS1, vključnofinance, ne proof/HTTPtest.
Iskanje vključi open+done prek isteprojekcije/dedup/accessguard;4noviPASS1.
Ideje render-onlyhalo pri nizkemkontrastu, barve/model isti; SL/ENcopy loči
pripravo/verify, policyunknown, nedostopneračune/netospremembo/začetnostanje,
pravoscope/no-project in lokalno invalidresponse odredirecta.15aktualnih
novihUXPASS;4protectionPASS2 pofixtureUUIDFAIL;2whitecanvasPASS superseded.
Skupaj27novihkontrolpopravkovPASS, scopedanalize0issues, genl10n/diffPASS.
R15inr16 vsak1build+1install, istaQAidentiteta/Keychain/CA; vaultbyteparity
UNVERIFIEDzaradiTCC, brezobvoda. Končnir16AOT97c91a9a…dbde3f,588inputov,
8QAoverlays, diagnosticodstranjen. NativeGUI: Synced12:01lokalno,0/0/0,
brezerror; searchUX26najde8vključnoodprtoopravilo; staraidejaberljiva in
novacopyvidna. Ni manualSync/novihvnosov/Save. AppnormalQuit,A/Bodsotna.
Po predaji4obnovljivicachi1.698.377.933B odstranjeni; source/paketi/dokazi isti.
Mobilna/produkcijskaodobritev še sledi. Dokazi in omejitve:
docs/UX_SYNC_FIXES_2026_10_23.md in build/qa/local-diagnostics/
document-content-sync-20261023/, desktop-search-task-fix-20261023/,
ux-clarity-20261023/. Spodnji r14odprtiproblem je zgodovina predpopravkom.

23. oktober — **aktualni Mac GUI pregled r14, nova sync meja odprta**.
Po izrecnem naročilu uporabnika stari r12 ni več podlaga za aktualni pregled.
Share A r14 in lokalni Docker18811 sta posodobljena na e2910f9; Sol6.1/high
priprava in neodvisni pregled, root upravlja GUI. Ista QA identiteta/Keychain,
brez reset/uninstall; vault byte parity UNVERIFIED zaradi TCC. Strežniških
220 table hashov čez nadgradnjo istih; nato novi sintetični GUI vnosi UX26.
Lokalni CRUD, finance100−12,34=87,66, tabela7×2=14/save/reopen in56B
priloga/upload/export byte equality PASS. Novo account-wide sync opozorilo:
zadnji uspeh11:07lokalno, poskus11:16,0/0/0, generic invalid_response/redirect
besedilo. Točna koda/throw še neznana; SOURCE-ONLY kandidat table/attachment
iz crypto pull doseže ordinary SharedRecordType.byName brez teh tipov.
Ni manualSync/retry/popravka. Globalno iskanje izpusti samostojno odprto
opravilo; showCompleted:true pomeni samo completed. Temno besedilo idej,
zastarela E2EEcopy, zavajajoče scope/empty/policy oznake potrjene.2482HTTP200,
0actual429; ne cleanfullsync/speedbenchmark. OSmonitor le5,982s/bytecap,
poznejše napake ni zajel. Appnormalquit/PID74963odsoten; vsi podatki ostanejo.
Telefoni/produkcija nedotaknjeni, stari PASS niso ponovljeni. Naslednje delo
po dogovoru: ozka lokalna diagnoza dokumentnega synca, ne slepi nov UI krog.
Končni neodvisni izvorni/strežniški pregled poročila PASS. Štirje obnovljivi
r14cache imeniki1.664.277.212B odstranjeni; končni paketi/izvori/dokazi isti.
Poročilo: docs/UX_LATEST_MAC_REVIEW_2026_10_23.md; dokazi v
build/qa/mac-exploratory-latest-20261023/. Stari UX report je označen zgodovinski.

23. oktober — **paired task/cost popravek in isti L2 PASS2**.
Novo izrecno naročilo; Sol6.1/high implementacija ter glavni/neodvisni pregled.
Samo preverjeni pre-staging revision mismatch v pushTaskWithCost vrne paired
CollaborationApiException/conflict z obema trenutnima projekcijama; binding
id/type/revision/deleted in current-account guard. Saved exact zahteva ostane
prednostna, proof/access/claims/financeReview varovala ista.7novih seamkontrol
PASSposkus2 po compilefixtureFAIL1; prvotni Flutter done.success/7PASS dokaz,
naknadni parser popravljen brez reruna, procesnirc ni shranjen. Analiza0issues.
Isti L2 realHTTP zagon2 PASS72,331s/sourceeb72dc81…; paired_conflictPASS2,
financial_reviewPASS1, vseh7starihPASS števci1. Generic keepLocal zavrnjen,
pravi resolveFinanceConflict nato oba klienta na istem15€strošku/saldo85€,
brez podvojitev, enaki canonical/revisions/proofs, prazne vrste/pairmarkerji,
zaključni sync error=null/unresolved=false. Stari errorType/frames konflikta
so zgodovina, ne nova napaka. Actual429=0,pacing,ne speedtest. Brez L1/L3/
ACK/restart ponovitev ali novihidentitet. Telefoni/produkcija/oldQA nedotaknjeni,
brez nativebuild/install. Vsi stari podpisani requesti/namere/11claims isti;
član4noviclaim pri expectedRevision2,1novbatch200,nič resend/ACKdrop.
L1 istebaze/76servertabel, staraL2history11podmnožica15. Samo59778ustavljen,
klienti/ključi/volumi ohranjeni, fresh otherContainerStateOrImageChanges[].
Dokazi: docs/E2EE_PRE_MOBILE_GAPS_2026_10_22.md,
build/qa/local-diagnostics/paired-task-cost-conflict-20261023/ in
sync-resolution-cost-20261022/corrections-20261023/. Mobilni ročni test še sledi.

22. oktober — **trije novi lokalni sklopi: L1/L3 PASS, L2 DELNO/STOP1**.
Uporabnik naroči samo ciljne teste pred telefoni; Sol6.1/high podagenti in
glavni/neodvisni pregled. Novi izolirani Docker59778 `jivie-sync-gaps-lab-20261022`,
štiri nove sintetične identitete/dva neodvisna para. Stari59777/H4/H7/QA/
telefoni/produkcija nedotaknjeni. L1 PASS1: oba dejanska409, keepremote rev2,
keeplocal rev3, oba klienta usklajena, stare podpisane zahteve/namere/claims
ohranjene; lokalna izbira doda2noviclaim pri expectedRevision2. L3 UI3PASS
v2tekih, ponovljen samo fixturefinderFAIL za prekrit exportgumb; sintetični
controller/retry/export/login, ne pravi sync/auth/file dokaz. L2 lostappliedACK
in restartPASS1: pravo receipt200, nič resend, isti podpis/hash/claims/10€vnos.
Nato lokalni `sync6.pushTaskWithCost` vrže CollaborationException/stale_edit
v crypto_business_router.dart2098; paired handler lovi CollaborationApiException.
Član ohrani15€draft/task pending1+finance pending1/pairmarker1/conflicts0,
lastnik ima20€/rev2, en zapis brez podvojitev. Ni novega batch409 za ta osnutek.
STOP po1 brez slepega retry; finančna razrešitev in saldo85€ NEPREVERJENA.
Naslednje ločeno delo: ozek pairedconflict popravek in nadaljevanje ISTEGA
L2 podkoraka, ne ponavljaj PASS/ACK/prekinitev/L1/L3/ne ustvari novega para.
Runtime ni spremenjen, analiza0issues, actual429=0 (pacing, ne speedtest).
Samo novi59778 ustavljen, klienti/volumi ohranjeni; zasebno9,3MB/javno228kB.
Zaznana zunanja sprememba aidiagramer vsebnika, brez dejanj te naloge;
ne trdi popolne parity drugihvsebnikov. Dokazi/omejitve:
docs/E2EE_PRE_MOBILE_GAPS_2026_10_22.md ter build/qa/local-diagnostics/
sync-resolution-cost-20261022/ in pre-mobile-gaps-20261022/ui/.

22. oktober — **ponovno odpiranje povabil popravljeno v neobjavljeni nadgradnji**.
Uporabnik izrecno zahteva vključitev v skupno izdajo šele po zaključnem testu.
Sol6.1/high implementacija/neodvisni pregled in glavni pregled PASS. Nazaj
trajno odloži samodejni prikaz, ohrani capability/accepted ID/račun/izvor.
Secure store pred brisanjem shrani največ32 SHA256 odtisov; napaka ohrani
izvirni zapis, odtisi niso članstveni dokaz. Začetni native dogodki se združijo,
late initial ne prepiše novejše povezave; timeout2s/echo1s sta navigacijski meji.
Samodejna objava/restore ponovno preverita svež zapis in račun. Preview med
čakanjem ne prepiše novejšega acceptance checkpointa; mismatch se zavrne.
Uspešen konec počisti matching origin/token route hint po zadnjem await,
novejši signal ostane. session_changed ima ločeno SL/EN besedilo od expiry.
28 novih lokalnih testov PASS: routing/storage13 in preview3 prvi tek;
UI7 prvi tek +2 locale po fixtureoverflow popravku drugi tek, nato3 novi
success-signal prvi tek. Uspešni niso ponovljeni; stari audit3badbehaviors
ostane zgodovina. Analiza0error0warning/5starihUIinfo. Stari failed-delete
test prilagojen novi dodatni hash hrambi brez ponovitve, nova kontrola PASS.
Dokazi v build/qa/local-diagnostics/invitation-startup-fix-20261022/ in
invitation-upgrade-20261022/; podrobnosti docs/EMAIL_INVITATIONS.md.
Samo sintetični Dart/widget/secure-channel testi, ne native/HTTP/realaccept
dokaz. Za stare že končane povezave brez odtisa ni retroaktivnega dokaza;
Nazaj odloži ohranjeni zapis. Telefonov/produkcije/QA/Dockerja se nismo
dotikali, brez gradnje/namestitve/objave. Mobilni zaključni preizkus še sledi.

22. oktober — **H4/H7 lokalna popravka PASS na istem ohranjenem stanju**.
Novo izrecno naročilo je dovolilo omejena popravka; stari STOP, števci in
dokazi ostajajo isti. Sol6.1/high podagenti, glavni/neodvisni pregled PASS.
H4 correction zunanji poskus3 PASS: prva dva sta fixtureFAIL pred odprtjem
klienta (notificationState/reminderState). Ena dejanska B sinhronizacija
označi isti draft kot conflict/remoteNULL; točen terminalni409, originalni
podpisani task+reserved intent, zahteva in dva claima so vezani. Brez resend.
Lokalna klasifikacija pred scopeupsert ohrani konflikt tudi ob odvzemu.
H7 correction poskus2 PASS: prvi je evidencehash fixtureFAIL pred sync/HTTP;
že uspešne parser/session kontrole niso ponovljene. Ena navadna B sinhronizacija,
en notice-only scopes.list200 za2IDs: oba scopes revoked/blocked, selector in
scope_reconciliation odstranjena. Zahteve/claims/crypto records/checkpoints,
H4 draft/conflict in vault datoteke ostajajo isti; lastnikove finance iste.
Notice je authenticated account denial, NE podpisan članstveni dokaz ali
dovoljenje za branje. Katalogodsotnost/oldserver/malformed sami ne odvzamejo
dostopa. Dedicated read ohrani sejo/TLS in ne invalidira authority snapshot.
PHP20kontrol PASSposkus2 (prvi samo fixturepathFAIL, brez model/SQL).
Oba correction synca error=null, workUnresolved=true zaradi ohranjenega
konflikta/pending; NE trdi cleanqueues ali uspeha razrešitve konflikta.
Končna scoped analiza0error/0warning/1stariinfo, source09af6958…717inputs.
Samo namenski Docker59777 je spet ustavljen; otherContainerStateChanges[].
Volumi/klienti/stari ledgers ohranjeni;0actual429, ni speedbenchmark.
Ni novega CAS/opravila, odvzema, probe403, povabila/regranta ali starihPASS.
Telefoni/produkcija/stareQA nedotaknjeni, brez nativebuild/install; telefoni
še nimajo teh popravkov. Dokazi/omejitve v docs/E2EE_FULL_SYNC_LOCAL_2026_10_21.md
in build/qa/local-diagnostics/full-sync-lab-20261021/corrections-20261022/.
Starih ali novih PASS ne ponavljaj. Naslednji korak po dogovoru: priprava
paketov in uporabnikov ozki ročni preizkus na telefonih.

21. oktober — **lokalni celotni sync: H1/H2/H3/H5/H6 PASS; H4/H7 STOP**.
Izrecno naročilo uporabnika: resnični lokalni HTTP/dva odjemalca, brez
telefonov/produkcije/ponovitve uspešnih testov; Sol6.1/high podagenti in
glavni/neodvisni pregled. Samo novi Docker jivie-fullsync-lab-20261021 na
127.0.0.1:59777, nove lastne volumes in dve sintetični identiteti. Zasebni
fixture /tmp/jivie-fullsync-lab-20261021 (0700/0600), javni metapodatki v
build/qa/local-diagnostics/full-sync-lab-20261021/. Brez native gradenj.
Vsaka faza ima največ3 zunanje poskuse pred kompilacijo; pretekli FAIL in
isto stanje ohranjeni. PASS faze in podkoraki se NE ponavljajo.
H2 izgubljeni applied odgovor: realni pending-receipt gap popravljen,
isti restartPASS2 z enim receiptom/nič resend/nespremenjenimi claims.
H3 current projection proof gap popravljen, isti B FINAL3PASS; nov izoliran
controlPASS3 po2fixtureoracleFAIL, brez ponovitve starega controltesta.
H5 pre-send outage/restartPASS1+1, ista originalna zahteva sprejeta enkrat.
H6 cold current-read proof gap popravljen; FINAL3PASS, realni same-base
owner200/member409, oba navadna synca do iste rev5, finance33,33/12,34 iste.
H4 cold outgoing descriptor gap popravljen (spletni dokaz samo writeRaw,
FILE/frozen/deleted/default varovala ista); baseupload/catchupPASS2.
H4FINAL3 nato pravi CAS owner200/member409, vendar B wire6 draft ostane
pending namesto conflict; crypto zahteva rejected409/claims isti. Dejanska
napaka: _writeRaw non-applied outcome pretvori v delivery_pending in s tem
ne doseže app conflict handlerja. STOP po3, BREZ četrtega testa/popravljanja
ali novega opravila; vnos ni izgubljen. H7 ohrani ta draft in staging opravi
prek dejanskega scoped accountChoices API, ker H4 blokira polni sync.
H7FAIL1 je pričakovana outage izjema napačne vrste v fixture. H7poskus2
signed parent/child revoke in exactrequest403 permission_revoked PASS,
navadni recovery0batch/isti podpis+claim+H4draft; lokalno revokedfalse,
selector1 in2scope_reconciliation=missing. FAIL/STOP po2, brez slepega3.
Catalogodsotnost ni podpisanodokazilo odvzema; runtime scopes vrača revokedIds[].
Potrebna explicitdenial/revocation pot, ne unsafe odsotnost→revoked. Sync
completionerror/work ni bil shranjen, zato no-send ni cleanfullsyncPASS.
NE ponovi odstranitev/probe/uspešnihfaz, NE odstrani pendingpodatkov.
Podrobnosti in omejitve: [poročilo](docs/E2EE_FULL_SYNC_LOCAL_2026_10_21.md).
Scenariji zaključeni. Glavni/neodvisni pregled PASS za izvedene popravke;
scoped analyze0error/0warning/69starihinfo, sourcea4c3ae3e…. Samo novi
Docker ustavljen, otherContainerStateChanges[]; volumes/clients ohranjeni.
23ohranjenihHTTPattemptsets imajo0actual429 (testpacing, ne speedbenchmark).
Javni dokazi777.107B/zasebni16.314.524B/serverdata5.894.144B. Ni nativebuildov.
H4/H7 odprti meji sta prednost pred naslednjimi telefonskimi testi.
Telefoni, obstoječe QA in produkcija nedotaknjeni; native uspeh ni trjen.

21. oktober — **lokalni popravek zastarelega seznama PASS; telefoni še stari**.
Uporabnik zahteva nadaljnje eksperimente lokalno in obvestilo ob zaključku;
S25 bo odklopljen, ne zahtevaj priklopa za lokalno delo. Sol6.1/high
implementacija/pregled, po samodejni content blokadi implementacijskega
podagenta dokonča test drugi Sol6.1/high; glavni pregled obeh delov PASS.
Ordinary stale winner je samo podpisana fizična podlaga za novo revizijo,
ne uporaben trenutni seznam. Historical snapshot verifier in točen napredek
row/wire/record; nato fresh incoming verify, stabilen revision/proofhash in
nova objava ZNOTRAJ iste fresh boundary. Captured/unknown/claim varovala
ostanejo; stara zahteva/potrdilo/claim se ne spreminjajo.
Isti scenario account-choice-production-path FINALposkus3 PASS4/3,298s:
409stale/200stale nova podpisana staged zahteva pri expectedRevision2;
novi headchange/baseproofchange kontroli zavrneta objavo. Stara pending/
matchinghead PASS nista ponovljena. Ni poskusa4/resetov. Source47a03940…,
glavni/neodvisni reviewPASS, scopedanalyze0issues. Dokaz:
`build/qa/local-diagnostics/account-choice-production-path/attempt-3/result.json`.
Test uporablja pravi verifier/queue/claims, publication boundary je nadzorovan
in ni HTTP ACK/celotni syncNow/native dokaz. Runtime popravek še NI v paketih.
Telefoni/QA server/produkcija nedotaknjeni, brez build/install/UI/Sync.
Naslednje: po dogovoru pripraviti posodobitev QA paketov in uporabnikov
ozki telefonski preizkus; ne trditi, da je že nameščeno ali celotni sync PASS.

21. oktober — **lokalno diagnostično okolje ponovi head_changed brez iPhona**.
Po uporabnikovem naročilu Sol6.1/high pripravi nov in-memory sintetični
`crypto_account_choice_diagnostic_harness_test.dart` in
`tools/diagnostics/local_crypto_runner.py`. Pravi nespremenjeni choices/
verifier, SQL/queue/podpisi/commitment/dešifriranje; nadzorovani trust/head/
directory/pull/transport odgovori, NE replay iPhone baze ali celotni syncNow.
Poskus1 fixtureFAIL4 (Access.account za parentToken manjka), poskus2 PASS4:
terminal409stale in200stale ponovita dejanski _verifyManager1037 → _verify1333
→ _currentManifest2656 → _reconcileMaterializationClaim1769 → materialize1672;
pendingunknown original exact replay/guard PASS, matchinghead kontrola PASS.
Stare zahteve/claim/journal ostanejo enaki. To je dokaz skupnega Dart
scenarija na Macu, NE dokaz točne nativev4 veje ali popravljenega synca.
Glavni/neodvisni pregled PASS. Ni poskusa3, ponovitve starihPASS, runtime
spremembe/phonebuild/UI/server/prod dejanja. Rezultat:
`build/qa/local-diagnostics/account-choice-production-path/attempt-2/result.json`.
Runner shrani finite faze in točne source stackframes, source/SDK manifest,
ločene expectedfailure/control/pending izide; brez ključev/payloadov/rawstdout,
180s/2MiB meje in trajni max3 brez samodejnih retry. README ima navodila.
Naslednji popravek se preverja lokalno na tej podlagi; uspešnih diagnostičnih
scenarijev brez relevantne spremembe ne ponavljaj. Native sync ostaja FAIL.

21. oktober — **v4 ročni sync še FAIL: crypto_account_choices_head_changed**.
Sveži uporabnikov manual poskus17:44:04–18UTC na isti IPAd0bb1685…;
read17:44:36UTC potrdi finance_choices/finance_authority,
lastChoiceCheckpoint=choice_manifest_verify, CryptoAuthorityPending/
crypto_account_choices_head_changed. completed=true pomeni končan cikel,
NE uspeh: outcome=failed, finalCode=crypto_reconciliation_required.
Prejšnji crypto_local_revision_claimed ni prvi zabeleženi razlog; uspeh
nadaljevanja stare zahteve in točen throw/caller s tem še nista dokazana.
Checkpoint je zgodovinski; head_changed ima več throw mest. Celotni sync
ostaja FAIL, varovala se ne sproščajo. Dokaz:
`build/qa/jivie-mobile-readiness-20261020/ios/claim-continuation-fix-20261021/native/latest-durable-result.json`.
Samo read/source analiza; brez nove gradnje, Sync/UI ali ponovitve PASS.
Spodnji »čaka ročni sync« je zgodovina; v4 je zdaj porabljen, ne resetiraj.

21. oktober — **nadaljevanje obstoječe revizijske zahteve popravljeno; čaka ročni sync**.
Sol6.1/high implementacija in glavni/neodvisni source pregled PASS. Ordinary
financeAccountChoice preveri točnega lastnika revizije, pending nadaljuje
samo izvirni requestId; terminalni vezani409/conflict ali200 ter sveže
preverjen napredovan manifest omogočijo nadaljevanje. Claim/journal/podpisi
ostanejo; generic guard in policy popravek nespremenjena. Ciljni tek kot
celota FAIL:16PASS/3UNVERIFIED po treh poskusih; tri fixture napake statično
popravljene brez četrtega teka. Scoped analyze0issues. Native uspeh še NI
potrjen. Podrobnosti in omejitve: [aktualni zapis](docs/E2EE_MOBILE_READINESS_2026_10_20.md).
En arhiv in ena in-place namestitev IPAd0bb1685… PASS17:35:20UTC;
isti QA/podpis/Keychain/CA/native knjižnici. PID1750 normalno ustavljen,
fresh4vault datoteke1.986.950B pred/po bajtno enake; iOS spremeni pot
vsebnika, ne trdimo iste poti. Produkcijski metapodatki isti. Ni launch/UI/
Sync/read s strani agenta. V4 cache dokazano odsoten17:35:27UTC, stari
v3 dokazi ohranjeni.5cachemap1.188.970.496B odstranjenih; potrebni paketi/
izvori/diffi/dokazi/zasebne kopije ostanejo. Android/server/produkcija isti.
NASLEDNJE: uporabnik odpre isto Jivie Test, po potrebi znani Continue,
isti projekt/oblaček in ENKRAT »Uskladi zdaj«, nato sporoči izid.
Potem `python3 build/qa/jivie-mobile-readiness-20261020/ios/claim-continuation-fix-20261021/pipeline.py read`.
Ne ponavljaj PASS/povabila/granta/FILE/pravil in ne briši rezervacij.

21. oktober — **v3 zajel točno lokalno napako crypto_local_revision_claimed**.
Uporabnikov ročni sync17:03:26–31UTC, manual=true, finance_choices,
unexpected_catch, lastChoiceCheckpoint=choice_publish, FormatException/
crypto_local_revision_claimed; končni invalid_response/failed, veljavna
seja/lease, completed=false. Guard v crypto_sync_store.dart claimRecord
zavrne drug requestId za isto partition/scope/domain/record/expectedRevision
brez dovoljene eksplicitne zamenjave rejected zahtevka. To je dokaz lokalne
kolizije pri pripravi zahteve, NE strežniškega parserja ali redirecta.
Identiteta/stanje starega lastnika claim in povezava s prej prebranim409
še nista neposredno potrjena. Ne briši claimov in ne sproščaj varovala.
Dokaz: `build/qa/jivie-mobile-readiness-20261020/ios/manual-sync-diagnostic-20261021/native/latest-durable-result.json`.
Samo branje/izvorni pregled; brez novega sync/gradnje/UI/poslovnega testa.
Pravila ostajajo PASS; celotni sync FAIL. Produkcija nespremenjena.

21. oktober — **v3 diagnostika nameščena; čaka uporabnikov ročni sync**.
Po novem naročilu QA-only logger zajame samo prvi manual&&full cikel;
startup/partial ga ne porabi. Nova namespace/tag v3 ohranita stare dokaze.
Finite1811staticFormat kod, type in lastChoiceCheckpoint (zadnja dosežena
oznaka, NE točen callsite) ter parseroriginal pred genericpretvorbo.
3nove kontrole PASSposkus1/analyze0issues, glavni/neodvisni pregled PASS;
stari PASS niso ponovljeni. En arhiv PASS pred prekinitvijo, nadaljevanje
uporabi isti paket brez nove gradnje. IPAc9bd6b7e… nameščena enkrat
16:59:43UTC; isto QA/podpis/Keychain/CA/policyfix. PID1737 normalno ustavljen,
fresh4vault datoteke1.986.950B pred/po bajtno enake; iOS spremeni pot
vsebnika, preverjena vsebina ostane. Produkcijski metapodatki isti.
V3 cache dokazano odsoten16:59:47UTC, nič launch/UI/Sync/read s straniagenta.
NASLEDNJE: uporabnik odpre Jivie Test, znani Continue po potrebi, isti
skupni projekt/oblaček, ENKRAT »Uskladi zdaj« in sporoči izid.
Potem `python3 build/qa/jivie-mobile-readiness-20261020/ios/manual-sync-diagnostic-20261021/pipeline.py read`.
Stare v2datoteke niso nov dokaz. Vzrok nove napake in uspešen sync še
nista potrjena.5dovoljenih cachemap1.236.070.400B odstranjenih; paketi/
izvori/diffi/dokazi/zasebne kopije ohranjeni. Android/server/prod isti.
Podrobnosti: [aktualni zapis](docs/E2EE_MOBILE_READINESS_2026_10_20.md).

21. oktober — **uporabnik potrdil pravila; nova sync napaka še ni diagnosticirana**.
Na isti IPA2621b85d… uporabnik potrdi pravila in sproži sync. Root fresh
Device Hub prikaz: MOBILE-PROJECT-1, zadnji poskus18:40lokalno, uspešen
sync še ni potrjen,0/0/0, sharingInvalidResponse; gumba pravil ni več.
Besedilo združuje invalid_response in redirect_rejected, ne loči kode.
En bounded read-only SELECT16:41:12UTC potrdi policyv1 accepted=true ter
eno matching B originalchild financeAccountChoice potrdilo16:39:28UTC,
409conflict/expectedRevision1, brez appliedACK. To ne dokazuje točne
klientove izjeme ali korelacije tega requesta s prikazanim poskusom.
Ne predstavljaj 409 kot že dokazan vzrok invalid_response ali kot izgubo
podatkov. V2 logger je one-shot/zgodovinski, ni svež zapis te napake.
Agent ni sprožil Sync/UI, resetiral loggerja ali gradil novega paketa.
Dokaz: `build/qa/jivie-mobile-manual-20261021/server/b-policy-and-choice-after-manual-sync-20261021T1640Z.json`.
Pravila PASS; celotni sync ostaja FAIL/odprt. Produkcija nedotaknjena.

21. oktober — **policy opozorilo popravljeno in ista iPhone QA posodobljena**.
Sol6.1/high implementacija, glavni/neodvisni pregled PASS. Send catch
ponovno vrže SAMO policy_acceptance_required; pending podpis/ID/claims
ostanejo, druge napake ohranijo exact receipt pot. Finance/outer sync
ohranita kodo do obstoječega gumba »Pravila sodelovanja«. Tri nove kontrole
PASS poskus2 po pričakovanem starem FAIL1; analiza0error/0warning/4stariinfo.
Main sprememba6vrstic, QA samo4dodane po ohranjenem loggerju. En arhiv in
ena in-place namestitev IPA2621b85d… PASS16:27:54UTC; isti podpis/Keychain/
shramba/CA/native knjižnici. QA PID1732 normalno ustavljen; fresh4vault
datoteke1.896.838B pred/po bajtno enake, produkcijski metapodatki isti.
Nič launch/UI/Sync/FILE/povabila/sprejema pravil. Stari v2 dnevnik je
ZGODOVINSKI, ni ponastavljen in ne dokazuje izida novega paketa.
NASLEDNJE: uporabnik odpre Jivie Test, po potrebi znani Continue, v istem
skupnem prostoru/projektu odpre oblaček in »Pravila sodelovanja« ter jih
sam pregleda/potrdi. Native prikaz in nadaljnji sync še nista preverjena;
ne ponavljaj PASS, granta ali povabila. Android/server/produkcija isti.
Dokazi: [aktualni zapis](docs/E2EE_MOBILE_READINESS_2026_10_20.md),
`build/qa/jivie-mobile-readiness-20261020/ios/policy-acceptance-fix-20261021/`.

21. oktober — **v2 potrdil pravi vzrok sync opozorila: nepotrjena pravila**.
Uporabnik odpre isto Jivie Test in Continue. Sveži v2 zapis16:19:37–42UTC
(native poskus2) potrdi finance_choices → delivery pending/response absent,
send/CollaborationException/policy_acceptance_required. Končna splošna
crypto_reconciliation_required je napačna predstavitev zavrnitve; prej
domnevna policy meja je zdaj neposredno potrjena v native pošiljanju.
Ni novega Sync/Save/povabila ali ponovitve PASS. Funkcionalni popravek še
ni izveden: ohraniti isto čakajočo zahtevo in prenesti actionable policy
napako do obstoječega UI za pravila; ne potrjuj pravil namesto uporabnika.
Dokaz: `build/qa/jivie-mobile-readiness-20261020/ios/sync-warning-detail-20261021/native/latest-durable-result.json`.
Spodnji v2 »čaka zagon« je zgodovina. Produkcija/Android nespremenjena.

21. oktober — **sync napaka zožena na finančno dostavo; v2 diagnostika nameščena**.
Uporabnikov prvi nov samodejni sync16:00:40–16:00:45UTC zajame
finance_choices/finance_authority/crypto_business_delivery_pending;
končna splošna koda crypto_reconciliation_required skrije prvotni razlog.
Read-only testni SELECT potrdi B brez sprejetih pravilv1 in skupni child;
ni ohranjenega matching financeAccountChoice potrdila. Policy403 je zato
možen vzrok ob dosegu send, NE še potrjena native zavrnitev. Pravil ne
potrjuj namesto uporabnika. V2 beleži le finite stanje/odgovor/izvorno napako
točne obstoječe dostave, brez ID/teles/ključev ali spremembe kontrolnega toka.
3nove kontrole PASS poskus2 (prvi compileFAIL ohranjen), analiza0issues,
glavni/neodvisni pregled PASS. En arhiv in ena in-place namestitev
IPAb2ec0e0a… PASS16:17:03UTC; isti podpis/shramba/CA/native knjižnici,
fresh4vault datoteke1.896.838B pred/po bajtno enake, produkcijski metapodatki
isti. QA PID1727 normalno ustavljen, nič launch/UI. V2 cache dokazano
odsoten16:17:15UTC. NASLEDNJE: uporabnik odpre Jivie Test, po potrebi znani
Continue; agent prebere `python3 build/qa/jivie-mobile-readiness-20261020/ios/sync-warning-detail-20261021/pipeline.py read`.
Native števec te diagnostike1; v2 bo poskus2. Funkcionalnega popravka še ni.
Ne ponavljaj PASS/povabila/granta/FILE/Sync. Android/produkcija nedotaknjena.
Podrobnosti v [aktualnem zapisu](docs/E2EE_MOBILE_READINESS_2026_10_20.md).
Spodnji v1 »čaka zagon« je zgodovina; njegov prebrani dokaz je ohranjen.

21. oktober — **iPhone bere skupno opravilo; opozorilo sync čaka nov diagnostični zapis**.
Uporabnikov prikaz MOBILE-SHARED-1/FROM-A-20261018 PASS, brez urejanja.
Oblaček kaže 0/0/0 in uspešen sync še ni potrjen. Generično opozorilo združi
več razlogov; ordinary sync izgubi prvotno CryptoAuthorityPending.reason.
Stari v4 zajema le povabilo; današnja konzola0NET ni dokaz povezave, štirje
POST403 niso pripisani operaciji. Ni dokaza za zastarel strežnik. Glej
[aktualni zapis](docs/E2EE_MOBILE_READINESS_2026_10_20.md).
Sol6.1/high pripravi QA-only first-original-error logger v istem iOS izvoru,
5novih kontrol PASS poskus1, analiza0error/0warning/1oldinfo, glavni in
neodvisni pregled PASS. En arhiv in ena namestitev IPA569b4626… PASS;
isti podpis/CA/shramba, fresh4vault datoteke1.896.838B pred/po enake.
PID1718 normalno ustavljen, aplikacija ni zagnana z orodji. Novi v1 cache
ob15:58:52UTC dokazano odsoten, bralnik pripravljen v
`build/qa/jivie-mobile-readiness-20261020/ios/sync-warning-diagnostic-20261021/native/read-durable.py`.
NASLEDNJE: uporabnik odpre isto Jivie Test, po potrebi znani Continue;
agent prebere tri trajne metapodatke prvega synca. Ne ponavljaj povabila,
granta ali PASS prikaza; ne proži Sync/UI sam. Native vzrok še NI dokazan
in funkcionalnega popravka ni. Produkcija/Android/server nespremenjeni.

21. oktober popoldne — **oba TLS paketa nameščena; uporabnik izvaja UI teste**.
Po vrnitvi uporabnika en install-r Android982d6893… in ena in-place iOS
be48d130… namestitev PASS. Ista QA ID/podpisa/shrambi, fresh kopiji štirih
šifriranih datotek (Android2.941.318B/iOS1.847.686B) pred/po bajtno enaki.
Produkcijski metapodatki isti. Android ni tekel; iOS obstoječi QA proces
normalno ustavljen pred kopijo. Nobenega zagona aplikacij/UI scenarija.
Obe QA aplikaciji po posodobitvi zaprti; brez uninstall/reset/prijave/FILE.
Strežnik18801/newCA/strictHTTPS200 isti. Diagnostika pripravljena za omejeni
ročno sproženi zagon iPhona; Android zajem počaka na njegov korak.
Stari v4 resumeCompleted je zgodovinski dokaz, ne rezultat novega zagona.
Prvi uporabnikov korak: odpre Jivie Test na iPhonu, po potrebi znani
»Nadaljuj v lokalne podatke«, nato sporoči zaslon; brez Retry/Join/granta.

21. oktober — **uporabnik prevzame ročno testiranje; obnova testnega TLS je odobrena**.
Od zdaj uporabnik upravlja testni aplikaciji. Agent pripravlja okolje/paketa,
spremlja diagnostiko, beleži izide in popravlja napake; brez samostojnega
ponavljanja UI scenarijev. Uporabnik izrecno naroči obnovo certifikata pred
popoldanskim prihodom. To nadomesti prejšnjo mejo »ne podaljšujemo zaupanja«
za isti mobilni QA18801. Obnova vključuje vgrajeni javni CA v obeh QA
paketih, brez izklopa TLS preverjanja, novega sistemskega zaupanja ali
sprememb produkcije. Trenutne prijave, podatki, FILE in povabilo ostanejo.
Obnova zaključena: [dokazi in paketi](docs/E2EE_MOBILE_READINESS_2026_10_20.md).
CA/leaf veljata do20.11.2026 07:23:22UTC (08:23 lokalno), isti ključi in
točen IP192.168.132.29. Končni gateway PASS v3.poskusu, nov streženi leaf
in strictHTTPS200; samo nginx reload, vsebniki/config/worker stanja isti.
Prva dva izida in razlika loadedNEW/filesOLD dokumentirani. Novi CA PEM
b9af2a77… v obeh pripravljenih paketih: Android982d6893… in iOSbe48d130…,
oba prvi buildPASS, vsak samoPEMdelta ob istem SDK/locks/podpisu/shrambi.
Funkcionalni osnovi Android56fbc372…/iOSbbc61dc6… ostaneta. PAKETA ŠE
NISTA NAMEŠČENA; ob vrnitvi uporabnika najprej posodobitev istega Jivie Test
brez uninstall/reset. Stari vgrajeni CA po21.10.12:25:42UTC ne zadošča.
Ni dejanj na napravah/UI ali novih poslovnih testov. Produkcija nedotaknjena.

20. oktober — **iPhone directory_proof_pending natančno diagnosticiran in popravljen**.
[Dokaz in meje](docs/E2EE_MOBILE_SESSION_2026_10_20.md): po novem izrecnem
naročilu ena diagnostična gradnja ea9d6805… in isti Continue zajameta
resumeAccepted→observe→verifyDomainCheckpoint→directoryAt, dp_033.
Zahtevanega podpisnikovega zapisa ni lokalno, trenutna veriga pa ustreza
varnemu sidru; online=false. Vrstni red manjkajočega zapisa glede na sidro
ni dokazan. Ozek opt-in onlineAuthorDirectory samo za observe; drugi
klicatelji/offline/frozen/deleted in podpisna varovala ostanejo.
Baseline isti FAIL v prvem izvornem poskusu; sedem novih kontrol PASS v
drugem, analiza0error0warning86starihinfo, glavni/neodvisni pregled PASS.
Druga namenska IPA bbc61dc6… nameščena na isti iPhone/QA/Keychain/TLS,
štiri šifrirane datoteke pred/po enake. En zagon17:40:34UTC/PID1192 in
Continue: sveži v4 zapis17:41:21UTC resumeCompleted=true/outcome=resumed.
Native nadaljevanje PASS; ne ponavljaj povabila/accept/owner granta/FILE
ali starih PASS. Skupna vsebina in preostali fizični testi/P0/P8 so še
odprti. Produkcija/Android/server nedotaknjeni; ni nove polne izvorne
kopije. Spodnji trije FAIL/STOP so zgodovina pred novim naročilom.
QA proces1192 normalno ustavljen17:41:54UTC; uspeh temelji na trajnem
zaključnem zapisu, ne konzoli (0NET/connected ni potrjen). Po predaji
odstranjenih pet obnovljivih cache map istega QA izvora,1.190.924.288B;
paketi/izvori/dokazi/zasebne kopije ostanejo.

20. oktober — **selektivno čiščenje Dockerja**.
Odstranjenih16 starih ustavljenih documents/moderation/lifecycle testnih
vsebnikov,15 dokazano praznih pripadajočih volumes,8 praznih projektnih
omrežij,2 neuporabljeni tokenizer/FCM testni sliki in en tokenizer cache
zapis. Vseh52 drugih vsebnikov ohrani status/image/mounts; vsi neprazni
volumes ostanejo, tudi pri odstranjenih starih vsebnikih. Aktualni mobilni,
Mac/legacy/benchmark testi, obnovljene kopije in drugi projekti ohranjeni.
Ni global prune; iPhone težave nismo nadaljevali. Dokaz:
`build/qa/cleanup-20261020/docker-cleanup-manifest.json`; majhne zasebne
konfiguracije odstranjenih vsebnikov so v JivieLocalTest/docker-cleanup-20261020.

20. oktober — **čiščenje prostora po izrecnem naročilu uporabnika**.
Odstranjenih 284 regenerabilnih map prevajanja iz repozitorijevih
`build`/`.dart_tool` in zasebnih `share-20261019/source-a,b`: Xcode
intermediates/module/index caches, Dart flutter_build/hooks_runner in
Gradle intermediates. Prosti prostor približno30→75GiB; manifest je
`build/qa/cleanup-20261020/cache-cleanup-manifest.json`. Izvorne kopije,
končni paketi/arhivi, dnevniki, podatki, FILE/ključi in Docker volumes
ostanejo; APK56fbc372…/IPAa08bfa24… SHA256 po čiščenju ista. iPhone
težave nismo nadaljevali. Manjkajoči build cache se obnovi ob naslednji
gradnji; ne obnavljaj ga samo zaradi starega dokaznega manifesta.
**Za nadaljnje delo:** ponovno uporabi obstoječi QA source/build imenik.
Novo polno kopijo naredi samo za potrebno vzporedno ali baseline primerjavo.
Po preverjeni predaji paketa odstrani odvečne vmesne rezultate; ohrani
potrebne končne pakete, majhen izvorni diff/manifest in dokaze. Zaradi
čiščenja ne ustvarjaj novih kopij build cachev in ne ponavljaj PASS testov.

20. oktober — **obe testni aplikaciji nameščeni; mobilna odobritev prostora in projekta potrjena**.
[Aktualna skupna seja](docs/E2EE_MOBILE_SESSION_2026_10_20.md):
isti Sol6.1/high podagenti in glavni/neodvisni pregled. Android prvi QA APK
ni vseboval GeneratedPluginRegistrant; originalna VM izjema channel-error
PathProviderApi je potrjena. Generator ob istem SDK/lockih in nov APK56fbc372…
odpravita pakirno napako v drugem poskusu; isti podpis/storage, štiri vault
datoteke pred/po enake, bootstrap ready in uporabnikov običajni zaslon PASS.
S25 je imel Wi-Fi izklopljen; po uporabnikovi povezavi samodejni sync PASS,
vrste0/0/0 in lastError null. iOS ista IPA51a42425…/shramba; stari QA
diagnostični mapi povzročita znano opozorilo, fizični Continue ohrani prijavo.
En dejansko dostavljen owner Confirm aktivira parent in child epoch2;
isti prvotni sprejem je consumed, B ima članstvo in ključe. NE PONAVLJAJ
Confirm/accept/povabila. CUA prikaza uporabljaj v glavnih oknih Android
Studia/Device Huba, ne v ločenih kompaktnih oknih z nezanesljivim klikom.
iOS prvo nadaljevanje po odobritvi FAIL s splošno napako; diagnostični
drugi in tretji poskus zajameta preview_resume_accepted /
CryptoAuthorityPending / directory_proof_pending. Po tretjem STOP/SKIP,
brez četrtega Retry, novega povabila ali novega kroga diagnostike.
Ozek izvorni popravek prenese obstoječi online parameter v preverjanje
sidra povabila; offline/frozen in varovala ostanejo ista. Štiri nove
kontrole PASS v tretjem izvornem teku (prvi fixture FAIL, drugi stara koda
z isto pending napako); pozitivna kontrola doseže headGet, ni celotni
resume. Glavni/neodvisni pregled PASS, analiza0error/0warning/65starihinfo.
Končna iOS IPAa08bfa24… vsebuje ta popravek in spodnji callback popravek;
ista QA shramba/podpis/TLS, štiri vault datoteke pred/po namestitvi enake.
Kljub temu native nadaljevanje ostane FAIL, točno notranje mesto napake
še ni dokazano. Dvosmerno urejanje/offline/finančna meja/odvzem so BLOCKED
za B-jevim še nepotrjenim branjem. Ločena debug napaka setState callback returned
Future po vrnitvi iz odobritve je popravljena v izvoru; en ciljni widget PASS
v tretjem poskusu po fixture popravkih, analiza brez error/warning in
glavni/neodvisni pregled PASS. Android ostaja na APK56fbc372… brez poznejših
izvornih popravkov; uspešnega granta nismo ponovili. Produkcija/trgovinski aplikaciji/Mac18811/benchmark59776
nedotaknjeni, aktivni QA podatki ohranjeni. Mobile/P0/P8/N7 ostajajo odprti.
Spodnje navedbe »brez namestitve« opisujejo prejšnjo pripravo.

20. oktober — **iOS podpisovanje popravljeno po novem izrecnem naročilu; oba paketa pripravljena**.
[Aktualno nadaljevanje](docs/E2EE_MOBILE_READINESS_2026_10_20.md):
isti Sol6.1/high podagent in neodvisni/glavni pregled. Odstranjeni podvojeni
Runner ključi; prvi novi arhiv pokaže nezdružljivost Manual z Xcode-managed
profilom. Končno single Automatic/Apple Development samo Runner, brez
globalnega profila/certifikata ali provisioning/device flags. Učinkovite
nastavitve 3 Runner/43 odvisnosti pregledane pred arhivom. Drugi novi arhiv
PASS, isti že lokalni profil/certifikat in QA ID/service/Keychain. IPA51a42425…
16.460.353 B, strictdeep/profile/entitlements PASS. sqlite3mc unsigned isti;
sodium vseh14 code/data sekcij in exports isti, razlikuje se LC_UUID16B in
podpis; ne trdimo wholebyte parity. Stari3FAIL in novi prviFAIL ohranjeni.
SDK/locks/glavni izvor cf97e2d isti, Android/server v tem nadaljevanju isti.
Ni naprav/namestitev/zagonov/scenarijev/konzole; čakamo uporabnikovo vrnitev.
Spodnji iOS BLOCKED je zgodovina, ne trenutno stanje. CA še vedno velja do
21.10.2026 12:25:42UTC; ne podaljšujemo zaupanja. P0/mobile/P8/N7 odprti.

20. oktober — **priprava telefonov delno zaključena; iOS BLOCKED po treh gradnjah**.
[Priprava in nadaljevanje](docs/E2EE_MOBILE_READINESS_2026_10_20.md):
uporabnik naroči pripravo, skupni testi šele po vrnitvi domov. Sol6.1/high
podagenti, glavni pregled. Izvor cf97e2d zamrznjen (1560 vhodov,
7756cdb9…); main runtime/SDK/locks isti. Android APK 7fef105a… pripravljen,
isti QA ID/podpis/storage, vseh 7 native knjižnic enakih, brez namestitve.
Isti mobilni Docker18801 posodobljen: 182 source datotek, shema20,
vseh220 tabel vrstično istih in499 SQLite objektov istih. Zasebna kopija212
datotek preverjena; app/gateway/Mailpit tečejo, worker namenoma ustavljen.
CA velja do21.10.2026 12:25:42UTC. iOS ni ustvaril novega paketa: globalni
profil, nato globalni podpisnik, nato podvojeni Runner CODE_SIGN_STYLE
Manual/Automatic; napake naše QA priprave, ne app/Apple račun. Po3poskusih
STOP, brez četrtega teka; predlog popravka samo shranjen, ni uporabljen.
Diagnostika pripravljena, dejanski priklop konzol še NEPREVERJEN. Nobenih
telefonskih ukazov, namestitev, zagonov ali poslovnih scenarijev; isti
računi/FILE/sprejeto povabilo/pending owner grant se ohranijo. Produkcija,
Mac18811/benchmark59776/trgovini nedotaknjeni. P0/mobile/P8/N7 odprti.

20. oktober — **skupna dokazila pravic med finančnim branjem zaključena**.
[Izvedba in dokazi](docs/E2EE_FINANCE_AUTHORITY_REUSE.md): GPT-6.1 Sol/high
podagenti, glavni in neodvisni pregled PASS. Isti operation/snapshot/prvotna
5s ura znotraj obstoječega per-scope finance konteksta; napaka, mutacija,
fresh boundary, sočasnost, lifecycle/identity/pin/generation umaknejo uporabo.
Pin union razveljavi tudi stare podlage; prazni task reconciliation brez
nepotrebne sveže meje, neprazni ohrani notranji guard in fresh boundary.
15 novih kontrol PASS (10 prvi poskus, 5 signed drugi po HTTP stub fixture
popravku); en prizadeti no-op primer PASS drugi poskus po fixture popravku.
Končna scoped analiza 0 error/0 warning/66 starih info. Primerjava 5cca8bb
in nove kode obe prvi PASS: 54→47 HTTP, 13→6 snapshotov, 683.951→383.867 B
odgovorov (−43,88 %), povprečje 1,015→0,859 s le dva loopback vzorca.
Inventory +2.380 B zaradi checkpointa ločeno; 3 finance/62 starih podpisanih
zahtevkov točno ohranjeni, saldo 33,33/strošek 12,34, vrste/napake/429 nič.
Originalni klient in 55 predhodnih dokazov isti; Docker59776 spet ustavljen.
Brez starih PASS/native ponovitev, produkcija/stare QA/SDK/locks isti.
P0/mobile/P8/N7 ostajajo odprti; ni nove namestitve ali trditve pripravljenosti.

20. oktober — **capability poizvedbe združene znotraj enega synca** po
naročilu naslednjega cilja; GPT-6.1 Sol/high podagenti/glavni pregled.
[Izvedba in dokazi](docs/E2EE_SYNC_CAPABILITY_DISCOVERY.md): točen
transport/seja/epoch/current, ločena anonymous/bearer odgovora, svež kontekst
vsakega syncNow tudi nested, finallyclose, failure/mismatch brez retencije,
globoke kopije. _negotiate/accountCryptoPreview/directorycap povezani;
authority/podpisi/5s/freshboundary/urnik/server/kvote nedotaknjeni.
21novihPASSposkus1, scoped0error/0warning/1oldinfo, neodvisni/glavniPASS.
HTTP2af5fb4→nova:69→54HTTP(−21,74%),cap17→2,snapshot13→13,
717.179→681.575Bodgovorov,čas1,058→1,015s(le2lokalnavzorca,brez
trditve zanesljivega pospeška). Inventory+2.376B zaradi napredovanja
checkpointa med vejama dokumentirano. Obe veji prviPASS/6ciklov200,
0napak/429/vrst,3finance/62predhodnihsigned točno isti. Izvirni klient
in stare meritve nedotaknjeni; novi capability-comparison kopiji ločeni.
Docker59776 spet ustavljen; prod/stareQA/native/SDK/locks isti.
P0/mobile/P8/N7 odprti; nobenega novega poslovnega urejanja ali starihPASS.

20. oktober — **prenos preverjenega lastnega imenika zmanjšan** po naročilu
naslednje optimizacije; trije GPT-6.1 Sol/high, glavni/neodvisni pregled.
[Izvedba in meje](docs/E2EE_AUTHORITY_DIRECTORY_TRANSFER.md):33vrstic/2datoteki,
obstoječi directoryAfterGenerations samo za lasten rekonstruiran prefix ob
točnem ujemanju varnega sidra; cold/mismatch brez namiga, zgodovinski
after0 pade na izvirno podpisano branje. Brez sharedauthority/TTL/urnika/
kvote/Firebase/server/schema sprememb.12novih guardPASSposkus1,2podpisana
fallbackPASSposkus2(prvi samo fixturepinFAIL), scoped0error/0warning/1oldinfo.
HTTP609cc52→nova koda na enakih ločenih postedit kopijah:69→69HTTP,
1.363.662→714.801B odgovorov(−47,58%), zahtevki+936B. Čas1,093→1,084s
je šum, pomemben pospešek ni dokazan. Authority13/capability17 ostaneta.
Strežniški checkpoint med vejama napreduje(+2.374B inventory), dokumentirano.
Obe veji prviPASS,6ciklov200/0error429,3finance/62predhodnihsigned točno
ohranjeni, saldo33,33/strošek12,34,vrste0/0/0. Originalni klient isti;
Docker59776 spet ustavljen. Prod/stareQA/native/SDK/locks nedotaknjeni.
P0/mobile/P8/N7 ostajajo odprti; ni ponavljanja starihPASS ali novega urejanja.

20. oktober — **namenska meritev hitrosti sinhronizacije PASS**.
[Rezultati in meje](docs/E2EE_SYNC_SPEED_2026_10_20.md): isti zasebni
Docker59776/odjemalec, trenutna73fd3d6, brez produkcijskih sprememb.
Začetni cikel1,976s/99HTTP; trije brez novih vnosov1,100/1,052/1,053s,
vsak69HTTP/1.316.134B odgovorov; en title-only edit1,935s/137HTTP,
pending1→0,0napak/429, isti saldo/vnosi/53starih podpisanih zahtevkov.
Authority snapshot13klicev/89,4%prejetih teles v običajnem ciklu; capability17.
To je loopback majhen nabor, ne mobile/internet ali dokaz odstotka pospešitve.
Prvi HTTPtekPASS, pred njim popravljena statična napaka novega ogrodja;
uspešni scenariji niso ponovljeni. Docker spet ustavljen, izvirnik enega
spremenjenega testnega naslova zasebno ohranjen. Naslednje optimizacije samo
predlog; produkcija/stareQA/native/SDK/locks/urnik/Firebase nedotaknjeni.

20. oktober — **samodejna obnova zastarele izbire računov popravljena** po
novem izrecnem naročilu; dva GPT-6.1 Sol/high, glavni/neodvisni pregled.
[Izvedba in dokazi](docs/E2EE_ACCOUNT_CHOICES_STALE_RECOVERY.md): `ensure`
obravnava isti dovoljeni stale tudi po materializeAvailable; ordinary-only
`forOffer` discovery preskoči obstoječe4stale kode pred materializacijo.
Capture3/kandidati/podpisi/pini/pravice/ročne odobritve ohranijo stroge
zavrnitve; ista2poskusa, brez spreminjanja starih podpisanih zahtevkov.
9novih ensurePASS(poskus3: fixtureFAIL, stari praviFAIL, popravljeniPASS),
3dodatni discoveryPASS(poskus1); stari uspešni testi niso ponovljeni.
HTTPstariFAIL potrjen(poskus2, prvi samo compilefixtureFAIL); popravljeni
prviFAIL razkrije forOffer mejo, drugiPASS na ISTEM stanju brez čarovnika.
Nov zero-opening račun v istemparentu,2choices,0error/0unresolved/0rateLimits,
saldo33,33EUR/strošek12,34EUR, vsi3phase-finance in vseh48phase-signed
zahtevkov točno ohranjeni (tudi prvotna2/42). Docker59776 spet ustavljen,
zasebno stanje ohranjeno; prod/stareQA/mobile/SDK/locks/Firebase/urnik isti.
Spodnji OPEN za source_set_changed je zgodovina pred tem popravkom.
P0/mobile/P8/N7 ostajajo odprti. Končna analiza v zapisu, commit/push;
brez native namestitve ali ponovitve prejšnjega benchmarka.

20. oktober — **skupno preverjeno branje financ zaključeno v izvoru** po
naročilu samo prvega nadaljevanja; trije GPT-6.1 Sol/high, glavni pregled.
[Izvedba in dokazi](docs/E2EE_FINANCE_READ_REUSE.md): per-scope kontekst
običajnega finančnega synca, lazy account/shared access, ločen runtime na
poslovni dispatch. Samo dokončan attested pull+checkpoint/izpeljave z
izvirno največ5s authority lease in točnim transakcijskim SQL odtisom sme
preskočiti ponovno branje. Pisanje/nepodprti dispatch/ne-attest/napaka/
sprememba dokazil razveljavijo podlago; ni globalcache ali podaljšanja TTL.
Veliki obsegi nad128records/128received/8checkpoints/256KiB gredo po običajni
poti. Jedro16PASS(poskus1), integracija4PASS(poskus2; prvi fixturemap type),
nov dejanski HTTP parPASS: finance58→39HTTP/7→4pull, celotno88→85HTTP;
isti saldo33,33EUR/strošek12,34/ID/revizije/vsebina/1choice/2completepayment
markerja. Bajti in čas niso boljši/dokazani: prvi cikel dodatna metadata
preverjanja, brez ponovitev za lepšo meritev. Priprava2FAIL source_set_changed,
tretji isti-stanje explicit prepare/approve/finish PASS; stari requests ostali.
Samodejni ensure po materializeAvailable ostaja ločen OPEN, ni popravljen.
Ni dejanskega novega testa menjave pina/identitete/lifecycle, temveč izvorni
pregled in generične kontrole guardov. Novi Docker59776 ustavljen, zasebno
stanje ohranjeno; produkcija/stareQA/SDK/locks/trgovini/urnik/Firebase isti.
N7odvzema in starihPASS ne ponavljaj. P0/mobile/P8 ostajajo odprti.
Končna analiza0error/0warning/515starihinfo, novi helper/test brez pripomb;
izvedba commit/push, brez namestitve.

20. oktober — **združeno pridobivanje pravic zaključeno v izvoru** po novem
ozkem naročilu uporabnika; GPT-6.1 Sol/high podagenti in glavni pregled.
[Izvedba, dokazi in nadaljevanja](docs/E2EE_AUTHORITY_BATCHING.md): izbirni
`crypto2.authority.snapshot` združi račun/prostor/dovoljene projekte, ohrani
podpise, direct-child-only, ločene finance, zavrnitve in isto največ5s mejo.
Stari strežnik ostane na točnih metodah; večji paketi/historija imajo omejitve
in nadomestne posamezne poti. Ni novega TTL ali spremembe urnika/pusha.
12novih odjemalčevih kontrol PASS (sočasni fallback v2.poskusu), dejanski HTTP
račun/starš/projekt+ponarejen podpis PASS v2.poskusu; prvi HTTP zajem je
ogrodje/izgubljen rezultat, ne appFAIL/PASS, delno stanje ohranjeno. SQLite
42novih kontrol PASS v3.poskusu po ozkem popravku read-side housekeeping;
MariaDB10.11.19 šest sočasnostnih kontrol PASS v1.poskusu. PHP lint PASS,
celotni analyze0error/0warning/515info, novi helper/testi čisti. HTTP14→4
vključuje capability (originalne metode13); JSON32.460→67.991B, torej ni
dokaza manjše pasovne širine ali nove meritve native412. Velike zgodovine
in celotni strošek ostajajo odprti. Novi HTTP59775 vsebnik ustavljen/stanje
ohranjeno, nova MariaDB vsebnika odstranjena. A-r12/B-r13/Docker18811 ter
stare/mobileQA/prod/trgovine/SDK/locks/sheme in nepovezana dokumenta isti.
N7/P0/mobile/P8 niso zaključeni; ne ponavljaj starih uspešnih scenarijev.
Predlogi osveževanja ob zaslonu/aktivaciji,5min omejitve, push in združevanja
finančne vsebine so samo zapisani za morebitno naslednje naročilo.

19. oktober — **omejeno nadaljevanje N7 zaključeno pri tretjem poskusu**.
[Končni dokazi in odprte meje](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md):
A-r12/B-r13/isti Docker18811, oba normalno zaprta. Odvzema in uspešnih
N0–N6 nismo ponovili. Izvorni activation-boundary popravek5PASS; B optional
finance parent-unavailable9PASS/native syncPASS; readonly/reconciliation
guard2PASS/native tretji poskusPASS: star task brez urejanja, izvirni lokalni
osnutek ohranjen1pending/0conflicting/1derivedblocked, nič task transporta.
B ne prejme V5, neodvisni direct projekt ostane dostopen (poskus2, ne ponovi).
N7 ni neomejen fullPASS: sveža serverwrite-denial ni izvedena; generic
blocked opozorilo napačno enači reconciliation z revoked/explicitresume.
Besedilo ostane OPEN/SKIP po3.poskusu, brez četrtega kroga.
A čakalne vrste0 in finance brez napake; starega directory_proof_pending
vzročnega popravka ne zatrjujemo. No-work guard4PASS, vendar strošek še
412HTTP/cikel, bistven prihranek ni dokazan. Costposkus2 analizaBLOCKED:
potreben ločen bounded combined-read pristop, brez unsafe cache/TTL/kvote;
brez umetnega3.poskusa. Skupaj20novih ciljnih kontrolPASS, brez celotne
ponovitve zbirk. Produkcija/stareQA/trgovini/SDK/locks nedotaknjeni;
P0/mobile/P8 in produkcijska pripravljenost ostajajo odprti.

19. oktober — **novo naročilo: popraviti zaključek odvzema in pending sync,
nato finančno opozorilo in strošek zahtevkov**. Nadaljuj ISTI Mac A/B in
ISTI N7; odvzem obeh epoch3 je že izveden, A-AFTER-REVOKE-V5 že shranjen.
Ne ponavljaj Remove/Save/prijav/FILE ali uspešnih N0–N6. Novi ozki popravki,
ciljni testi in potrebne izolirane gradnje so odobreni; produkcija/stare QA
ostanejo nedotaknjene. Delo isti GPT-6.1 Sol/high, glavni pregled.
**Nova izrecna meja: največ trije poskusi rešitve težavnega testa.** Ob
tretjem neuspehu zapiši dokaz in test preskoči; nadaljuj naslednji neodvisni
test, odvisne označi blokirane/neizvedene. Vodi števec po težavi, ne
začenjaj novega kroga z novimi računi/fixtures. Na koncu poročaj PASS/FAIL/
BLOCKED. Prvi popravek zaključka odvzema prekine staro authority-operation
memo po preverjeni aktivaciji;5novih ciljnih PASS, baselineFAIL, brez novega
odvzema. A r10 nameščen in en polni navadni cikel PASS: Synced0/0/0,
finance brez napake,418HTTP vsi200. Vrste so bile prazne že ob BEGIN,
vzrok starega pending ni dokazan; originalni V5 je strežniško applied/rev5.
B r8 native meja poskus1 FAIL: crypto_account_choices_target po offers in
contentpull pri direct-child-only brez dostopnega parenta;162HTTP vsi200,
brez writeprobe. Oba appa zaprta. Naslednji B popravek/tek je poskus2/3;
po prvi primarni napaki zapri, ne čakaj ponavljajočih avtomatskih ciklov.

19. oktober — **zaključek Mac deljenja: N4/N5/N6 PASS, N7 delno potrjen**.
[Dokazi in naslednje meje](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md): isti
A-r9/B-r8/Docker18811. N6 B dejansko prebere MAC-DIRECT-TASK z
N6-DIRECT-CONTENT, ne vidi MAC-PARENT-2/soseda; A starš ima samo A owner.
En projektni Send/Accept brez kartic/FILE; settings in prvi owner-read429
se nadaljujeta po naravnem izteku, brez novega povabila. N7 en Remove
20:22:33UTC strežniško uspe za prvotni starš+child: oba activeepoch3, B
odsoten iz signed rosters/aktivnih članstev/grantov, nič pending heads;
enapplied intent/activation affected2. Klient kljub temu zajame
crypto_membership_applied_head_missing; poznejši UI kaže samo A owner.
NE PONOVI Remove. En A-AFTER-REVOKE-V5 Save20:26:13 na istem MAC-SHARED-1
ostane1pending/0conflicting/0blocked; A normalno zaprt20:27:34. Novega
prenosa/odklonjenega pisanja pri B ni dokazano, zato N7 ni celotni PASS.
B ob enem odprtju še kaže cached B-OFFLINE-V4 z vidnimi edit kontrolniki;
write NI poskušen. Neodvisni direct projekt ostaja v izbirniku. Oba appa
normalno zaprta, B20:29:05UTC; seji/vsebnika/FILE/pending podatki ohranjeni.
Finančno directory_proof_pending in foreground strošek/429 ostajata odprta.
Brez novih gradenj/finančne diagnostike ali ponavljanja starih PASS;
nadaljnje delo popravi konkretna zaključek odvzema in pending sync ter
nadaljuje ISTO stanje. P0/mobile/P8 in produkcijska pripravljenost niso
zaključeni. Produkcija, stare QA, trgovini in nepovezana dokumenta isti.

19. oktober — **N5 offline/restart/samodejni prenos PASS; nadaljuje se N6**.
Isti A-r9/B-r8, brez novih gradenj. Samo novi gateway18811 je bil ustavljen
20:02:03.920–20:03:19.167UTC (75.247s), nato isti container obnovljen/running.
B en Save B-OFFLINE-V4 na istem MAC-SHARED-1, pending1/0/0; običajni quit/
restart brez povezave ohrani vsebino. Po povezavi B samodejno Synced0/0/0,
A ob20:04:24 dejansko prebere B-OFFLINE-V4 na istem enem opravilu. Glavni
pregled slik PASS, brez ponovnega Save/Sync/prijave/FILE. Finančno opozorilo
A ostaja ločeno in prenosa ni preprečilo. N6 MAC-PARENT-2 je ustvarjen
natanko enkrat; zgodnji retained-draft notice je bil normalen vmesni prikaz,
ne napaka (66HTTP vsi200, poznejši UI dokončan). Pripravljata se samo nujna
MAC-DIRECT-ONLY in MAC-PRIVATE-SIBLING. N7 odvzem še ni začet. Podrobnosti v
[runbooku](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md); stari PASS se ne ponavljajo.

19. oktober — **prednostna vrnitev na N5–N7 po uporabnikovem opozorilu na zanko**.
Finančni stranski testi/gradnje USTAVLJENI; brez r10 ali live-proof sprememb.
Izvor r9 d066b1ab… ohranjen, nameščena A-r9/B-r8. N4 dvosmerno opravilo in
lokalna ločenost PASS se ne ponavljata. En omejen existing-other HTTP ensure
41RPC/1s ni ponovil checkpoint hipoteze: dva choice_manager peer/child
online=false proof_pending, končni publication_required; diagnostični FAIL,
ne recovery PASS. Sledi dejanski N5 offline/restart istega MAC-SHARED-1,
nato N6 direct-child in N7 revoke. Samo novi Docker18811 gateway se začasno
ustavi po koordinaciji UI; vedno obnovi po offline checkpointu. Finančno
account-wide opozorilo je ločena odprta omejitev, ne pogoj za nov build.
Zajemi le nov dejanski zastoj scenarija, pred retry. Podatki/prod/stare QA isti.

19. oktober pozno zvečer — **isti Mac A/B ohranjeni; dvosmerna vsebina PASS, account-wide sync še ne**.
[Točni dokazi](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md): R8 A/B nameščena,
A r9 po dodatnem šestvrstičnem popravku običajnega stale certifikata. 5novih
ciljnih discovery kontrol PASS, analiza čista, glavni/neodvisni pregled PASS;
izvor d066b1ab…/freeze6304ca83…. A r9 artifactb9a25ed2…/AOT745a4183…;
B ostane r8. Prvi pasivni A19:54:49UTC zdaj directory_proof_pending pri
sync_finance,197HTTP vsi200, nič batch/propose/delegate/certify. Pot po drugem
offers pride do sveže prepare odvisnosti inventory/lifecycle/observations;
verifier checkpointa uporablja offline directoryAt za podpisnikov prefix.
To je konkreten izvorni kandidat, ne še dokazan točen native podpisnik ali
popravek. Pred novo gradnjo preverjamo celotno pot; ne sproščamo pin/authority
ali offline varoval. A normalno zaprt19:55:36UTC, B zaprt, oba podatki/seji
isti. N4 A-V3/B-V2 in zasebna ločenost PASS ostanejo, brez ponovitev. N5 ni
začet, gateway teče; N6/N7 odprta. Produkcija/stare QA/trgovini isti.

19. oktober zvečer — **Mac dvosmerno deljenje in lokalna ločenost PASS; r8 odpravlja terminalni konflikt izbire računov**.
[Aktualni dokaz](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md): isti A/B/Docker18811,
eno MAC-SHARED-1: A je dejansko prejel B-V2, B ob19:38UTC A-V3. B lokalni
LOCAL-B-PRIVATE ostane Personal/Local in je odsoten v A AllTasks. N4 PASS;
ni novega povabila ali ponovitve Save. R6 popravi crypto_revision namesto
legacy_revision pri izbiri računov: vzročni HTTP preizkus in native B
Synced0/0/0 PASS. A Done se je ohranil; r7 zajame ločen sync_finance /
crypto_business_delivery_pending. En omejen read-only server dokaz poveže
A terminalni409 conflict s točno enim financeAccountChoice v znanem child.
R8 zamrznjeni izvor5625acbf… zahteva točen podpisani terminalni conflict in
svežo popolnoma preverjeno novejšo izbiro; originalni request/receipt/claim
ostanejo. Devet novih negativnih HTTP kontrol PASS, analiza čista in
neodvisni/glavni pregled PASS. Pozitivna sintetična HTTP obnova NI dokazana;
hladni drugi klient ostane pending, razširjanje vaje ustavljeno brez resetov.
Zero mutacij pomeni samo naštete poslovne RPC, ne vseh metadata zapisov.
Freeze13d555bc…; pripravljata se zaporedni r8 gradnji ob istem vsebniku/
Keychain/TLS/SDK/locks. Oba appa normalno zaprta19:39:50UTC. Najprej pasivni
A native dokaz razrešitve njegovega pravega konflikta, brez Done/Save/Sync.
N5 offline NI začet, gateway ni ustavljen; N6 direct-child in N7 revoke
ostajata odprta. Foreground strošek ostaja omejitev. Produkcija, stare
Mac/mobile QA namestitve, trgovini in nepovezana dokumenta isti.

19. oktober — **Mac deljenje obstoječega projekta PASS; prva B sprememba čaka diagnozo sync parserja**.
[Checkpoint in meje](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md): po odklepu
isti A/B in Docker18811, eno MAC-SHARED-1/A-V1 ter eno parent povabilo.
B registracija/e-pošta/računski FILE PASS, LOCAL-B-PRIVATE ohranjen pred Join.
Prvi accept je uspel na strežniku, UI pa primerjal nekanonični URL; r3 popravek
istega čarovnika (7novih widget+2journal PASS) dejansko nadaljuje isto dejanje
z nič novimi accept RPC in pokaže čakanje na ključe. En A Confirm access
aktivira parent v epoch2 z B, child epoch2 ostane pending ob429 (434HTTP v vezanem oknu).
En poznejši Finish project access lokalno zavrne scope_rotation_reauthorization_required;
nič write RPC, poznejši pull409 ni vzrok. Primerjava potrdi samo napredovanje
A/B directory heads, vsi root/device/epoch/role/access basis/revision isti.
R4 manager dopušča samo preverjeni zgodovinski prefix ob nespremenjeni
avtoriteti in originalnem osnutku/DEK/zahtevah; uporablja obstoječi child ali
parent kontekst tudi pred headPut. Realni izolirani HTTP preizkus istega
osnutka pred/po objavi PASS, točna stara vsebina prebrana, brez drugega
sprejema/parent aktivacije;14novih negativnih PASS, analiza čista, neodvisni
pregled PASS. Oba podpisana r4 nameščena čez ista vsebnika/Keychain.
En native A Finish16:58UTC uspe (568HTTP vsi200,6grant/1activate),
brez novega accept/headPut; B startupDone zadene dokazani account.status429.
A se normalno zapre ob17:01:48UTC; en B isti saved-invite Retry uspe,
182HTTP vsi200/brez accept ali mutacij. B ob17:02:26UTC dejansko prebere
MAC-CHILD-1/eno MAC-SHARED-1/A-V1. N3 PASS, brez primerjave kartic.
En B Save B-V2 in prvi Rules Accept ob17:03UTC oddata en records.batch200;
prikaz pri A še ni preverjen. B sync je invalid_response/FormatException,
prva primarna oznaka že pred spremembo; ničpending/conflicting/blocked,
HTTP okni vsi200. QA logger ne bere FormatException.message, zato se
pripravljena samo B finite-code diagnostika brez surovih podatkov, privacy
kontrole PASS. R5 source-b ima samo QA helper delta, plan33b55945…;
NI zgrajen/nameščen. Mac spet zaklenjen, CUA zahteva ročni odklep in
uporabnik je vprašan. A zaprt, B r4 PID45559 ohranjen. Po odklepu normalno
zapri B, ena r5 B-only gradnja/pregled/namestitev in samodejni sync zajem.
Ne ponavljaj Save/Sync/setup/FILE/povabila/parent granta.
Dvosmerno urejanje/offline/direct-child/revoke ostajajo odprti; večji
foreground strošek ni rešen z idle popravkom. Produkcija, stare Mac/mobile
QA namestitve, trgovini in nepovezana dokumenta isti. Spodnji jutranji
checkpoint je zgodovina pred nadaljevanjem.

19. oktober — **dve novi Mac namestitvi pripravljeni; deljenje čaka odklep Maca**.
[Checkpoint in meje](docs/E2EE_MAC_SHARING_TEST_2026_10_19.md): izolirani
Jivie Test Share A/B in Docker18811; A račun/e-pošta/FILE ter isti
MAC-SHARE-SPACE/MAC-CHILD-1 pripravljeni, B lokalni LOCAL-B-PRIVATE ohranjen.
Prvi child create je zadel429; isto delno delo se je nadaljevalo brez novega
scope/projekta. Popravljena zastarela account povzetka, odvisnost startup
preverjanja in podvojene finančne preflight poti; ustaljeni strošek220→140.
Nov urnik:60s idle, takojšnje novo delo,15/30/60 backoff, identity-bound
RetryAfter, polni začetki/zaključki; brez authority cache ali višje kvote.
52 novih ciljnih +7 prizadetih PASS, analiza0error/0warning/73starihinfo;
neodvisni pregled PASS. Dve podpisani r2 gradnji nameščeni čez isti lastni
vsebnik/Keychain, stara paketa ohranjena. Native A pasivno307HTTP/200,
nič429, drugi prehod61s po koncu prvega; B še ni povezan. Mac je zaklenjen,
CUA zahteva ročni odklep; po r2 ni novega opravila/povabila. Nadaljuj pri
MAC-SHARED-1/A-V1, nato istem enkratnem povabilu B; ne ponavljaj setupa A/B.
Dvostransko deljenje/child grant/offline/direct-child/revoke ostajajo odprti.
Produkcija, prejšnji Mac/mobile QA, trgovini in nepovezana dokumenta isti.

19. oktober — **deljenje E2EE poenostavljeno v izvoru** po novi izrecni
odobritvi uporabnika; trije GPT-6.1 Sol/high, glavni pregled/integracija.
[Izvedba in meje](docs/E2EE_SHARING_SIMPLIFICATION.md): običajni tok nima
obvezne primerjave kartic. Prvi stik zaupa povezavi računa z javnim ključem
pri gostovanju; podpisano verigo preveri in koren varno zapomni. Nepričakovana
zamenjava ostane blokirana, ročna primerjava neobvezna. Javni podatki
upravljavca so vidni ob povezavi/povabilu in v nastavitvah; nikoli se ne
izpeljejo iz zasebnih skrbniških/SMTP podatkov. Ključi vsebine ostanejo na
napravah. Model ne ščiti pred namerno zamenjavo prve identitete pri gostovanju.
Trajna lastnikova odobritev nadaljuje tudi obstoječe podedovane projekte,
preveri popoln podpisan seznam in ohrani vloge/finance/preklic/svežino;
običajno branje prevzame manjkajoče dovoljene ključe. Ciljni testi zaupanja,
UI, nadaljevanja in sprejema ključev PASS; končni analizni rezultat vodi zapis
izvedbe. Nov izoliran Docker HTTP potrdi isti sprejem z enim zahtevkom,
odobritev, branje prejšnje projektne vsebine ter zavrnitev po dejanski menjavi
korena brez predaje ključev. Hladni poti imata izmerjenih 152/70 zahtevkov;
večji prostori in fizični tok ostajajo za nadaljnje preverjanje. Samo nov
začasni vsebnik in njegove sintetične skrivnosti so odstranjeni. Produkcija,
ohranjene Mac/mobilne QA namestitve/podatki, SDK/locks/verzije/trgovini so
nedotaknjeni. Mobilni spodnji checkpoint še ni nadaljevan, P0/P8 nista
zaključena; ni nove native gradnje ali namestitve. Nepovezana varnostni in
desktop dokument ostaneta nedotaknjena.

18. oktober — **mobilni E2EE QA: skupno opravilo/sync/mail in isti B predogled/registracija/e-pošta/FILE potrjeni; B je sprejel isto povabilo, owner grant še čaka**.
[Aktualni checkpoint in vezani dokazi](docs/E2EE_MOBILE_TWO_USER_TEST_2026_10_18.md):
A je shranil eno MOBILE-SHARED-1 v istem projektu; UI/samodejni sync in en
read-only server snapshot potrdita en task/receipt, brez podvojitve. Eno
originalno organizacijsko povabilo je samodejno dostavljeno po izoliranem QA
public URL popravku. Android QA je bil ob 18:15:08 UTC začasno force-stopped,
brez odjave/čiščenja; seja in podatki ostanejo ohranjeni.
Na istem iOS PID 662 je kandidat 13149f9e… po QA PEM popravku dosegel origin
in dejanski HTTPS predogled istega povabila. Prvotni zajem je dokazal
TlsException pri QA konstrukciji, ne Keychain/SQL/session napake; isti CA,
withTrustedRoots:false in točen HTTPS cilj ostanejo. NativeService zdaj
oglašuje invitation v4 samo ob cryptoReady: old FAIL → dva dejanska dispatch
primera/6 kontrol PASS, lint PASS; QA zamenjava samo 1/181 datotek, brez
app gradnje/DDL/restarta. Deljeni gateway limiter je opažen, individualna A
atribucija ali zgodovinski vzrok 429 nista dokazana. Po naravnem izteku je
en Retry dosegel predogled (eaf94400…). Prvi B Submit ni napredoval;
pozneje sta bili ugotovljeni različni password/confirmation polji. Obe sta
popravljeni iz iste pripravljene zasebne vrednosti; en popravljeni Submit ob
18:23:32.742 UTC je dosegel računov FILE čarovnik/pending email verification
(603af61b…). To še ni FILE/Join/grant PASS. Začasni QA gateway zajem vsebuje
le čas/metodo/status/trajanje, 23 POST/200; prvotna konfiguracija je ob
18:24:11 UTC obnovljena. Končni email-bound pregled potrdi en B račun,
verification token ob 18:23:33 in SMTP accepted ob 18:23:36, en poskus
(9b020bd1…). Dejanski username se razlikuje od obeh pripravljenih selectorjev;
njune ničelne najdbe niso dokaz odsotnosti računa. En vnos email kode ob
18:27:33.636 UTC pokaže »Potrjen naslov«; en native Save/re-pick istega
509 B account FILE pokaže pripravljene account/device ključe. Mešano rdeče
opozorilo je odstranil en status-only Retry, brez nove FILE/inicializacije;
natančen prejšnji vzrok ni dokazan. En Končano pri praznem katalogu je uspel brez napake/unavailable soglasja;
običajni Back je vrnil isto avtenticirano povabilo in en Join odprl primerjavo
kartic (6101db73…). A je po uporabnikovem odklepu pokazal javno kartico prek
odobrenega UI in bil nato spet ustavljen brez odjave/čiščenja. Prvi typed
Compare ni uspel; dejanski vneseni bajti niso dokazani. En read-only pregled
potrdi, da invitation creator head/generation ustrezata kartici (0b9acd37…);
ni spremembe varoval ali novega povabila. Prenos SendClipboard + native Paste
in en Compare ob 18:57:55.360 UTC sta sprejela isto povabilo: B čaka owner
ključe (18d1f5e5…). Omejeni strežniški zajem potrdi accept SUCCESS/200 in exact
rollback ob 18:58:35.720 UTC (d5f43db1…). Prvotna input napaka in GetClipboard
host-sentinel izid nista dokončno pojasnjena. B javna kartica je zdaj
pridobljena ob prvem Copy/Get (sentinel pred Copy, brez host write po njem),
327 B/f2cbe65d…; exact7/account/server/canonical pregled PASS (1c5aa3d2…).
A je po uporabnikovem odklepu spet odprt v isti seji na parent settings;
owner grant še ni izveden. B se je normalno vrnil Settings→Utrip→shranjeno
isto povabilo in dobil »Preveč poskusov«, brez Retry in brez atribucije A.
Parent grant bo razširil učinkovite pravice, ne samodejno pripravil child
DEK; generični child review ohrani stari roster, zato je pot za novega
inherited B označena kot SOURCE CONCERN, ne potrjena native napaka ali PASS.
A IME je preoblikoval B kartico; poznejši browser Copy/native-menu Paste je
potrdil exact 327 B/f2cbe65d… vnos. En Compare je nato povzročil native Flutter
framework6281 assertion; prvi native stack ni zajet, grant ni izveden. A je
19:18:53 UTC ustavljen z ohranjeno sejo/podatki. Ozki source reproducer je
pokazal prvi used-after-disposed controller error in nato isto sekundarno
assertion. Skupni Stateful dialog zdaj drži controller do unmounta, oba
callerja ohranita trust/current/result varovala in prvotni razlagi; rawinput
ostane nespremenjen, IME korekcije izključene. 8 novih ciljnih lifecycle PASS
(Android/iOS × Confirm/Cancel/barrier/Back), scoped 0 error/0 warning in
7 starih runtime info; poznejši test-only slogovni popravek brez ponovnega
widget teka. Vezani dokaz 31474292… loči source dokaz od nezajetega prvega
native stacka. En novi Android APK cc019674… je z install -r nameščen ob
istem dataDir/podpisu; običajni zagon je PID 28910. S25 je fizično zaklenjen,
čaka uporabnikov odklep; debug attach readiness še čaka. Console connected,
native fix PASS in grant niso potrjeni. Artifact/source povezavi sta v
runbooku; dostop do MOBILE-PROJECT-1 ostane ločen checkpoint, brez objave
lokalnega MOBILE-LOCAL-B.
Prejšnji parser fix: 7 PASS; readiness widget fixture NOT COMPLETED, ne
PASS. Podrobna zgodovina/diagnostika in hashi so v runbooku; QA diagnostike
ni v main. Owner potrditev identitete/grant, dvostransko deljenje, odvzem, offline/physical
recovery/upgrade, P0/P8 in produkcijska pripravljenost ostajajo odprti.
Produkcija/trgovini, izvirni aplikaciji/podatki in Mac PASS so nedotaknjeni;
FILE/poverilnice ostanejo zasebne, nepovezana dokumenta ostaneta nedotaknjena.

18. oktober — **mesečno pravilo na istem izoliranem D dejansko sinhronizirano**.
[Dokazi in meje](docs/E2EE_MAC_TEST_2026_10_18.md): contract-2/3 gate popravek
ohrani ACL/completeness in staro E2EE obliko; dodatna active-grant admission
pot po dveh svežih authority mejah ohrani exact key/commitment preverjanje.
16 novih ciljnih monthly in 4 dodatni admission PASS; brez ponovitve prejšnjih
uspešnih zbirk. Začetni native save/readback je ohranil 2 pending; en varen
QA tek je zajel `scope_keys_pending`, nato je končni navadni D ista requesta
zaključil brez nove prijave, obnove, pravila ali ročnega Sync. Zaključeni
samodejni cikel ob 13:58: Synced, 0 pending/conflicting/blocked, brez napake.
Eno `E2EE D Mesecni Preizkus`, planned expense 1.23 EUR na Legacy D Racun,
prvi datum 20. september 2027; ponovni prikaz brez podvojitve, današnji saldo
67.89 EUR nespremenjen. Obe opozorili sta odsotni, D normalno zaprt. To je
own-account mesečna pot, ne čezobsežna pravila ali fizični mobilni/P8/P0 audit.
Produkcija, strežniška koda/sheme in izvirna namestitev so nespremenjeni;
QA diagnostike ni v končnem paketu/main. Spodnja mesečna omejitev je zgodovina.

18. oktober — **polni sintetični D saldo potrjen po poznejšem izrecnem naročilu**.
[Novi dokazi](docs/E2EE_MAC_TEST_2026_10_18.md): ozek popravek dveh runtime
datotek prepreči, da policy refresh prepiše preverjeno finančno coverage;
sveži head/inventory/checkpoint in child guards ostanejo. Šest novih ciljnih
testov PASS, scoped analiza čista; prejšnjih uspešnih zbirk ni bilo ponovljenih.
Ena izolirana D gradnja in zamenjava samo testnega paketa ohranita iste
podatke/sejo brez prijave. Običajni Finance UI: celotni saldo 67.89 EUR,
income/expense 0.00, en Legacy D Racun; incomplete project opozorila ni več.
Samodejni sync ob 13:10 Synced, 0 pending/conflicting/blocked, brez napake.
D je po enem običajnem zagonu in preverjanju normalno zaprt, brez urejanja
ali ročnega Sync.
Mesečno opozorilo o potrebni novejši pogodbi ostaja ločeno odprto; fizični
mobilni/P8 in neodvisni P0 audit niso zaključeni. Produkcija, strežniki/sheme
in izvirna uporabnikova namestitev so nespremenjeni; brez nove trgovinske oddaje.
Spodnji zapis o nepotrjenem polnem D saldu je zgodovinski checkpoint ob 12:44.

18. oktober — **izolirani native macOS E2EE preizkus zaključen v omejenem obsegu**.
[Dokazi in meje](docs/E2EE_MAC_TEST_2026_10_18.md): A ponovna prijava iste
namestitve z ohranjenimi ključi PASS; B se z geslom prijavi, pričakovano pa
brez računskega FILE ali odobrene naprave ne odklene vsebine; sveža C obnova
z izvirnim računskim FILE PASS. Ločeni D stari → novi macOS prehod po ozkih
Apple Keychain in cursor/revision popravkih ohrani sejo ter lokalne/povezane
vnose, brez nove prijave ali podvojitev; končni sync ob 12:44 je Synced,
0 pending/conflicting/blocked. D račun 67.89 EUR je preverjen samo kot
otvoritveni/referenčni znesek; **polni saldo in finančni pregled nista potrjena**,
opozorili o coverage in mesečni pogodbi ostajata. Vsi testni appi so zaprti.
To niso fizični Android/iOS preizkusi, zaključek P8 ali neodvisni P0 audit.
Produkcija in izvirna uporabnikova namestitev ostajata nedotaknjeni; ni nove
produkcijske namestitve, trgovinske oddaje ali začetka produkcijskega retention
roka. Nepovezana varnostni in desktop dokumenta ostaneta nedotaknjena.

18. oktober — **E2EE nadgradnja v zaključnem preverjanju izvora** po
poznejšem izrecnem naročilu za izvedbo in končni commit/push; trije
GPT-6.1 Sol/high podagenti, glavni pregled/integracija.
[Izvedba in točni dokazi](docs/E2EE_IMPLEMENTATION.md),
[protokol](docs/E2EE_PROTOCOL.md) in [prvotni načrt P0–P8](docs/E2EE_UPGRADE_PLAN.md)
ločijo potrjene meje od še nedokončanih poslovnih poti. Migracija, sveža
FILE obnova in zadnji povezani poslovni izbris so potrjeni z vezanimi teki in
nadaljevanji istega stanja. Generacija B, sveža FILE obnova in običajno
branje priponke ter seznam in umik migriranih opomnikov use3 so potrjeni z
vezanim nadaljevanjem istega stanja. Celotni Flutter66 je razkril regresije;
prizadete ponovitve69/70 so jih zaključile, analiza ima0 error/0 warning ter510 info.
To ni nov sveži celotni tek. Podrobni source/log hashi,
zgodovinska PHP matrika in poznejša prizadeta preverjanja so navedeni v izvedbi.
Ni trditve dokončane podpore ali neodvisnega pregleda P0; fizična/native in
izdajna merila P8 ostajajo odprta. Prvi hladni prenosi imajo dokumentirano
omejitev zmogljivosti. Lokalna uporaba ostane brez računa, datoteko uporabnik
shrani/deli sam, nikoli prek Jivie SMTP. Stari berljivi strežniški viri/kopije
niso odstranjeni: za uporabnikovi gostovanji ostaja30 dni po dokumentirani
dejanski uspešni obnovi NOVE šifrirane kopije, ločeno za vsako gostovanje;
neuspešna obnova rok zadrži. Čiščenje je poznejši namestitveni korak.
Gostovanja ostajajo na zadnjem dokazanem0.15/schema19; ni nove app verzije,
gradnje ali trgovinske oddaje. Android31/iOS31 te kode ne vsebujeta.
Nepovezana varnostni in desktop dokumenta ostaneta nedotaknjena.
Spodnji planski zapis je zgodovina pred poznejšim naročilom za izvedbo.

17. oktober — **E2EE, šifrirana lokalna shramba in obnovitvena datoteka samo načrtovani**
po izrecnem naročilu. [Načrt](docs/E2EE_UPGRADE_PLAN.md) in
[zemljevid kode](docs/E2EE_CODE_MAP.md): dva GPT-6.1 Sol/high za izvor,
GPT-6 Astra/high za ključne povezave in migracijo, glavni pregled/integracija.
Nadaljevalni čarovnik »Dodajanje obnovitvenega ključa« ob nadgradnji in
prvi povezavi; datoteka nastane lokalno in se shrani/deli po uporabnikovi
izbiri, nikoli prek Jivie SMTP. Potrjena dodatna odločitev: lokalna uporaba
ostane brez računa, e-pošta pogojuje vnose povezanega računa. Geslo danes
prejme PHP, zato samo ne odklepa E2EE na novi napravi; potrebna datoteka ali
potrjena naprava. Celotna lokalna namestitev, finance4, deljenje in nespremenljivi
stari zahtevki ostanejo migracijske invariante; brez tihega praznjenja ali
podvajanja. Protokol/knjižnice in dokazljiva obnova zahtevajo preverjanje pred
izvedbo. **Ni naročila za implementacijo, commit/push, gostovanje, gradnjo ali
trgovinsko oddajo.** Nepovezana varnostni in desktop dokumenta ostaneta nedotaknjena.

17. oktober — **organizacijske finance in projektni pregledi izvedeni v izvoru**
po naknadnem izrecnem naročilu »dej kr nared nadgradnjo še financ«; trije
GPT-6.1 Sol/high podagenti, glavni pregled/integracija.
[Izvedba](docs/ORGANIZATION_FINANCE_IMPLEMENTATION.md): neposreden račun prostora,
projektni strošek/priliv ostane en kanoničen zapis z računom starša; skupni
račun/projektni filter, brez projektnega podvojenega denarja. Finance4/pogodba3,
varne projektne izbire brez salda, contributor IDs+sequence in zadnja odstranjena
povezava varujejo popolnost. Stari projektni računi/osebna plačila ohranjeni;
lokalna objava, task-cost in kopija8/baza10 ohranijo točne povezave/ACK.
104 zaključnih UI/projekcijskih PASS,72 podatkovnih ter24 zaključnih task-cost
PASS (prekrivanje); kopije/predogled26+1, repository4, združljivost1–7 PASS.
1506 strežniških kontrol na SQLite/MariaDB/MySQL,20PHP lint PASS; analiza
samo10starihinfo brez novih. [Novi strežniški predpogoji](docs/server/ORGANIZATION_FINANCE_RELEASE_PREREQUISITES.md):
potrebna nova usklajena koda FamilyHuba, brez DDL; sveža kopija/prava obnova
pred poznejšo namestitvijo. Ni novega gostovanja/crona/SDK/locks/verzije appa,
gradnje ali trgovinske oddaje; AAB31 te kode ne vsebuje. Samo commit/push.
Čezobsežna mesečna pravila ostajajo izven te faze; stara pravila dostopna.
Nepovezana varnostni in desktop dokument ostaneta nedotaknjena.

17. oktober — **hierarhični izbirnik prostorov izveden v izvoru** po naknadnem
izrecnem naročilu, s tremi podagenti GPT-6.1 Sol/high in pregledom glavnega.
[Izvedba](docs/SPACE_PICKER_HIERARCHY_IMPLEMENTATION.md): krovni prostori se razširijo v
projekte, iskanje zajame tudi zložene veje; »Deljeno z mano« samo dostopni
projekti drugih trenutnih lastnikov. Tuj projekt pod dostopnim prostorom je
viden v drevesu in kot bližnjica, projekt brez dostopa do starša samo v deljenem
razdelku. Lastništvo že obstaja, prvotni ustvarjalec krovnega prostora ni
ločen trajni podatek. Lokalni/skupni/inline projekti odprejo točen pregled;
isti osebni resolver in identiteta/generacija preprečita zastarele izbire.
56 ciljnih in123 navigacijskih regresij PASS, analiza samo10starihinfo brez novih.
[Novi strežniški predpogoji](docs/server/SPACE_PICKER_RELEASE_PREREQUISITES.md):
ni potrebna nova shema/API/namestitev, pred javno izdajo ozke žive kontrole.
Naročen samo commit/push, brez strežnika/gradnje/trgovinske oddaje.
Finančna nadgradnja ostaja samo načrt; nepovezana varnostna in desktop dokumenta nedotaknjena.

17. oktober — **računi organizacije in projektni pregledi samo načrtovani**.
[Dogovor](docs/ORGANIZATION_FINANCE_PLAN.md): finančni račun pripada organizaciji
oziroma prostoru, projektni »podračun« je za začetek ločen pregled njegovih
prilivov/stroškov brez rezervacije denarja ali podvojenih knjižb. Projektni
proračun ni račun. Zabeležena zanka »Dodaj v prostor« → ista organizacija;
Finance2 še ne povezuje splošnih projektnih transakcij z računom nadrejenega
prostora, potrebna bo razširitev aplikacije in FamilyHuba na istem gostovanju.
Uporabnik naroči samo nov planski dokument, nato pogovor o naslednji nadgradnji.
Ni naročila za implementacijo, strežniško nadgradnjo ali trgovinsko oddajo.

16. oktober — **iOS1.10.1(31) dejansko naložen v Apple po novem naročilu**.
[Dokazi](docs/release/IOS_TESTFLIGHT_1_10_1.md). Isti aktualni Android31 izvor
3ce7105/main,443izdajnih/330runtime vhodov;48iOS/3locks/SDK/config isti28.
En nov arhiv, obstoječi Cloud Managed Distribution/Store profil do26.9.2027,
manageVersion/internalOnlyOFF/symbolsON; Organizer **App upload complete**
16:11EuropeLjubljana. IPA28.449.881B/SHA33d7b387…/CRC/strictdeep/productionAPS/
18privacy/Firebase PASS;23ciljnihFlutterPASS. 40novih iPhone/iPadSLENwidget
slik/16capturePASS,32RGBnalagalnih slik ohrani vsakvidnipiksel; **še niso naložene**.
Portal priJivie/TestFlight vrača napako; po lastnikovi ponovni prijavi/Safari
**AppleComplete31 potrjen**, IDcae5d3b5…;25/26Testing/1tester nameščena26.
Razdelek31napaka/AddBuild»Nobuildsavailable«/detailWhatToTestdisabled;
FreeAppsActive, brezpogodb. **Testing31 še NI potrjen**;
encryption/WhatToTest/skupina/Appleosnutek/slike še odprti. Ne ponovi gradnje ali
uploada31 zaradi portala. Nobene javneAppleoddaje/novihpravic/pogodb/strežniške
aliGooglePlayspremembe. Nepovezan varnostni dokument ostane nedotaknjen.

16. oktober — **Android1.10.1(31) dejansko oddan javno** po novem izrecnem
naročilu. [Dokazi](docs/release/SPREADSHEET_ZOOM_1_10_1.md). Povečava preglednic
in pomoč iz5fe4fdf, izoliranih443vhodov/330runtime,3spremenjeni+1nov proti30.
Ena podpisana AAB31SHA1ecce6df…/81.312.731B; istiSDK/locks/config/native/
podpis/8dovoljenj,9ne-app.so bajtnoisti30,8×64bitLOAD16KiB/bundleCRC PASS.
70izoliranihFlutter+23release+7FirebasePASS/sourcecheckerPASS/analizačista.
Production4698247597354229997/release7,31vključena/30izključena,100%/iste
države/SLen-USopombe/0izgubljenihnaprav. Končno »1sprememba poslana v pregled«,
**Spremembe v pregledu**, hitre kontrole še tečejo/upravljanoOFF.
**Javna31/odobritev še nista potrjeni.** Svež Play pred oddajo potrdi javno30
Aktivno/1država/brezneobjavljenih; starejši pending30 je zgodovina.
Galerije/DataSafety/opisi/splet/strežniki/sheme/Apple isti, interni ni uporabljen.
Obstoječe DataStoreRELRO opozorilo30/isti knjižnici, fizični16KiB ni potrjen.
Ta odobritev velja za31; naslednja oddaja potrebuje novo izrecno naročilo.

16. oktober — **povečava preglednic in pomoč pri formulah izvedeni v izvoru**
po uporabnikovem S25 preizkusu. [Dokazi](docs/SPREADSHEET_ZOOM_HELP.md).
Pinch50–200% samo mreža/besedilo/oznake, ohranjen položaj pod prstoma,
−/odstotek/+ s ponastavitvijo100%; pomoč SL/EN z vsemi5funkcijami/primeri.
63ciljnihPASS (9novih dejanskih potez/poravnava/vnos/preklic/pomoč), analizačista.
Ni strežniške nadgradnje/sheme/SDK/locks/dovoljenj/nove gradnje ali Playoddaje;
obstoječi AAB30 tega popravka ne vsebuje. Fizični zoom še ni potrjen.

16. oktober — **produkcija in pregledni test1 nadgrajena; Android1.10.0(30) oddan javno**.
[Strežnika](docs/server/UPGRADE_0_15.md), [izdaja](docs/release/INVITATIONS_DOCUMENTS_1_10.md),
[splet](docs/release/WEBSITE_DOCUMENTS_20261016.md). Nova izrecna odobritev uporabnika
izvedena s tremi GPT-6.1-sol/high podagenti in pregledom glavnega agenta.
Izvor6c8a2fc/main poslan; javni FamilyHubdd5ae02/v0.15.0, ZIP5c14ca9…107datotek/94PHP.
Sveži ločeni zasebni kopiji in dejanski izolirani MariaDB10.11.19 obnovi PASS:
produkcija93tabel423vrstic/SHA76002f71…, test1 93tabel343vrstic/SHAed0feed3…;
vsaka2DATA/2imenika/101starihizvorov, vsi row/CREATE/config/ključ/cron hashi isti.
Oba končna checkpointa **released**, APIpausedfalse/workersrestoredtrue;
shema19 doda5praznih tabel,107izvorov,3računi4/10naprav ohranjenih. JavniHTTPS200/
istiSID/enabled/invitation3/preglednice/priloge/SMTP/push potrjeni. Test2 isti.
Zaključnih2331strežniških kontrol (777SQLite/MariaDB/MySQL),102PHP lint in11paketnih PASS;
1582Flutter/16skip,59prizadetih/1skip,120izoliranih izdajnih +23/7kontrol PASS.
Ena podpisana AAB30SHA9f0aab74…/442vhodov/istiSDK/locks/konfiguracije/native/
podpis/8dovoljenj/engine/16KiBporavnava. Opozorilo stare DataStoreRELRO knjižnice
je pregledano in dokumentirano; fizični16KiBpreizkus ni izveden.
Javna izdaja4698247597354229997/release6,30vključena/29izključena/100%/Slovenija,
SLen-USopombe,0izgubljenih ali novih podprtih naprav. Obe galeriji8aktualnih
720×1280slik, nova opisa inFiles/docs12.vrsta DataSafety shranjeni. Natanko6sprememb
končno potrjenih: **Spremembe v pregledu**; Googlove hitre kontrole še tečejo,
upravljano objavljanje OFF. **Odobritev ali javna30 še NISTA potrjeni**; javna29
ostaja do odobritve. Interni kanal ni uporabljen, Apple ostaja odložen.
Spletna SL/ENzasebnost in pomoč dejansko objavljeni: preverjena25datotečna kopija,
4HTMLzamenjani,21drugih datotek/pravice/lastništvo isti,4HTTPS200/hash PASS.
Ni dejanskih novih povabil ali fizične namestitve30. Nepovezan varnostni dokument
ostane neversioniran. Naslednje je izid Googlovega pregleda; nova izdaja potrebuje
novo izrecno naročilo, brez ponavljanja splošne testne/gradilne matrike.

16. oktober — **nova izrecna uporabnikova odobritev usklajene izdaje**:
nadgradi `jivie.triparna.si`, naredi commite/pushe in oddaj novo javno različico
v Google Play; po potrebi posodobi trgovinske posnetke glede na aktualni UI.
Delo vodijo trije podagenti GPT-6.1 Sol/high pod nadzorom glavnega agenta.
Pripravljamo FamilyHub0.15.0/schema19 in Android1.10.0(30), vključno s
preglednicami/prilogami, poenostavljenimi povabili in prej izvedenimi popravki.
To dovoljenje velja za to konkretno izdajo; interni kanal in Apple ostaneta
odložena. Pred DDL ostanejo obvezni sveži zajem, celotna kopija in dejanska
izolirana obnova; pregledni test1 se uskladi z izdajo. Zajema produkcije/test1
sta potrdila0.14.1/schema18/101datoteko/iste identitete/ZipArchive/zasebni DATA.
Svež Play potrdi29 javno od15okt10:14, brez neobjavljenih sprememb in brez30.
Priprava ni dokaz nameščene0.15 ali oddane30. Zaključne dokaze bosta vodila
docs/server/UPGRADE_0_15.md in docs/release/INVITATIONS_DOCUMENTS_1_10.md.

16. oktober — **povabila, prvi vstop in deljenje poenostavljeni v izvoru** po
izrecnem naročilu; trije podagenti gpt-6.1-sol/high, glavni agent integrira in preveri.
[Izvedba in meje](docs/INVITATION_AND_SHARING_IMPLEMENTATION.md).
Namenski čarovnik ohrani povabilo skozi prijavo/registracijo/obnovo, izrecni Join
in ločena pravila; Utrip pokaže prejeta povabila. Neposredna ikona Deli, točen
lokalni cilj brez ponovnega checkboxa, gospodinjstvo/organizacija že pri nastanku
ponudita »Sinhroniziraj z oblakom«. Trajen osnutek prepreči podvojitev ustvarjanja.
FamilyHub pogodba3 doda obstoječega username prejemnika in atomsko resend;
SMTP-off username deluje, nove uporabnike še vedno povabi po e-pošti.
Celotni Flutter1582 PASS/16obstoječih preskokov;534ciljnih strežniških kontrol
SQLite/MariaDB10.11/MySQL8.4 in96PHP lint PASS. Analiza10starihinfo brez novih
warning/error; Android debug PASS. Zaključne ozke regresije so v zapisu izvedbe.
Širša space-sharing PHP zbirka ima nepovezan obstoječ householdPerson.archived
validation zastoj po66kontrolah; ni trditve, da je celotni strežniški nabor zelen.
Ni spremembe verzije/SDK/locks/native dovoljenj, namestitve, živih povabil,
gostovanj, javnega plugin repozitorija ali trgovinske oddaje. Ta prenova ne
dodaja sheme; predhodna izvorna shema19 še čaka usklajeno izdajo in pravo kopijo/obnovo.
**Google Play samo po novi izrecni potrditvi; brez internih izdaj, Apple odložen.**
AAB29 teh sprememb ne vsebuje. Prvotna analiza zdaj povezuje zapis izvedbe;
nepovezan docs/SECURITY_REVIEW_2026_10_15.md ostane nedotaknjen.

16. oktober — **organizacijske preglednice in dokumentne priloge izvedene v izvoru**
po izrecnem naročilu. [Izvedba in meje](docs/TABLES_AND_ATTACHMENTS.md).
Razširljiva mreža, formule/SUM, izključni 90s zaklep z obnovo, lokalni osnutki,
offline ogled in šifrirana prenosna kopija7; priloge prostora/opravila/tabele,
20MiB/datoteko, zasebni prenosi, ACL/odvzem/brisanje/prijave vsebine.
Dodajalna FamilyHub shema19 je samo v izvoru; gostovanja niso nadgrajena.
1505 Flutter PASS/16 preskokov, zaključnih155 in54 ciljnih PASS;
723 novih strežniških kontrol na SQLite/MariaDB10.11/MySQL8.4,192 lifecycle
in162 Ideas PASS. Android debug PASS,94 PHP lint PASS, analiza samo10starihinfo.
Ni nove nameščene aplikacije ali izdajnega paketa; AAB29/SDK/locks/dovoljenja isti.
Pred izdajo potrebuje gostovanje svežo kopijo/pravo obnovo in shemo19,
FamilyHub novo različico ter Play Files/docs deklaracijo/pregled zasebnosti.
**Google Play ostaja odložen do nove izrecne potrditve; Apple še odložen.**
Nepovezana neversionirana docs/SECURITY_REVIEW_2026_10_15.md in
docs/INVITATION_AND_SHARING_UX_ANALYSIS.md nista del te izvedbe.

15. oktober — **ideja organizacijskih preglednic posebej zapisana** v
[opombah](docs/UPGRADE_NOTES.md#preglednice-v-organizaciji-15-oktober-2026):
razširljiva prazna mreža/besedilo/številke/osnovne formule/SUM. Predlog zaklepa
ene tabele med urejanjem z ogledom za druge, jasnim obvestilom, potekom in
zaščito osnutka; online urejanje/offline ogled je predlog za nadaljnji dogovor.
**Samo načrtovanje, brez naročila za implementacijo ali trgovinsko oddajo.**

15. oktober — **priloge so zabeležena predvidena nadgradnja**, ne trenutna
implementacija: nalaganje/pripenjanje PDF-jev, dokumentov in podobnih datotek.
[Opomba](docs/UPGRADE_NOTES.md#priloge-15-oktober-2026). Natančna mesta/prenos/
omejitve/pravice še določimo; preglednice in njihov zaklep so za zdaj samo
pogovor. Ni aplikacijske, strežniške ali trgovinske spremembe.

15. oktober — **ponovna povabila istemu e-naslovu združena v prikazu**.
[Dokazi](docs/INVITATION_RESEND.md). Po preklicu in novi izdaji v istem scopeId
nova vrstica »Ponovno poslano povabilo«, stare preklicane skrite; normalizacija
trim/lower, prava vloga/rok/status in točni ID preklica. Več še veljavnih
povezav ostane posamezno preklicljivih, legacy username/prostori/prejemniki ločeni.
35ciljnihUI PASS/10novih,320/390/1280SL/EN; analiza isti10prejšnjihinfo.
Samo UI/l10n, zgodovina in strežnik nespremenjena, brez dejanskega povabila ali
native gradnje. **Ni Google Play oddaje; potrebna je nova izrecna potrditev.**
AAB29 zamrznjen/isti, popravka ne vsebuje.

15. oktober — **kontrast zapolnjenih ikon popravljen v izvoru**: skupni Shrani
uporablja onPrimary tudi v AppBar, nakupi onPrimary, Idejnik onSecondaryContainer.
[Dokazi](docs/EDITOR_ICON_CONTRAST.md). Pred-fix dejanski kontrast1,03:1;
63ciljnihPASS/20novih primerov, svetla/temna in Android/iOS/macOS widgeti,
aktivne ikone vsaj4,5:1, indikator vsaj3:1, disabled/busy brez zapisov.
Analiza isti10prejšnjihinfo/brezwarningerror. Brez nove native gradnje,
spremembe verzije/strežnika/SDK/locks ali trgovinske oddaje. AAB29isti;
**Google Play še naprej samo po novi izrecni uporabnikovi potrditvi.**

15. oktober — **odprti deljeni projekt ima en združen meni** ob naslovu:
urejanje/arhiviranje/brisanje/prijava glede na obstoječe pravice; oblaček ostane.
[Dokazi](docs/PROJECT_MENU_FIX.md). Isti lifecycle handlerji in predogled izbrisa,
inline projekt cilja svojID namesto nadrejenega prostora, bralec samo prijavo;
36ciljnihUI PASS pri320/390/1280, analiza isti10info/brezwarningerror.
Popravek je samo izvor, brez native gradnje/strežnika/version/SDK/locks sprememb.
**Ni nove Google Play oddaje; ta še vedno zahteva novo izrecno potrditev.**
AAB29 ostane zamrznjen in teh zadnjih popravkov ne vsebuje.

15. oktober — **nova izrecna omejitev uporabnika za prihodnje izdaje**:
nadaljujemo lokalne popravke in spremljanje aplikacije, vendar **nove izdaje
v Google Play ne oddaj brez nove uporabnikove izrecne potrditve**. Prejšnje
splošno dovoljenje za javno objavo ne velja za naslednje popravke. Že oddana
Android1.9.1(29) ostane; uporabnik ni naročil njenega umika. Ne ustvarjaj
interne izdaje. Novo prijavljena težava: opravilo »Preizkus push« v Dom,
Planer/Opravila, nima delujočega preklopa zaključka v skupnem pregledu,
podrobnostih ali urejevalniku. Popravek je lokalno izveden: dejanski krogec/skupni pregled, detail checkbox in
status obstoječega task editorja.65ciljnihPASS/analiza10starihinfo brezwarningerror.
Točen lokalni/skupni/zasebni izvor brez menjave izbora, zaščita identitete/ACL,
READONLY/arhiv, busy/preurejanje, SQLite/outbox/rollback, Cancel in linkedcost.
[Dokazi](docs/TASK_COMPLETION_FIX.md). Verzija/SDK/locks/strežnik isti,
ni nove gradnje ali trgovinske oddaje; popravek NI v zamrznjenem AAB29.

15. oktober — **privzeti zvok vključen za nove/manjkajoče nastavitve, obstoječe ohranjene**.
[Dokazi](docs/release/DEFAULT_SOUND_1_9_1.md). Izrecni uporabnikov popravek:
vsak že shranjen true/false ostane, tudi stari materializirani false; brez
migracije/backfilla/čiščenja ali prepisovanja. Funkcionalnia51f98e/main,
51ciljnih PASS tudi v izoliranem izvoru,180PHP/MariaDB10.11.19 kontrol PASS;
analiza isti10info/brezwarningerror. Ena podpisana Android1.9.1(29),421vhodov,
SHA42cb5408…/istiSDK/locks/native/config/podpis/engine/8perms/16KiB/23+7PASS.
**Dejansko oddana javno: »Spremembe v pregledu«**,100%/Slovenija/29vključena/
28izključena/SLenUSopombe/0izgubljenihnovihnaprav/natanko1sprememba;
galerije/opisi isti, interni kanal ni uporabljen. Javna29/odobritev še NISTA
potrjeni. Svež Console potrdi prejšnjo28 javno od15okt07:58/100%/1država.
Javni FamilyHub59119dc/v0.14.1/ZIP8d756b75…102vnosov/90PHPisti/javni200hashCRC.
Produkcija/test1 dejansko0.14.1/schema18: natanko3PHP zamenjani, zasebni stari101
viri ohranjeni;93tabel376/337vrstic,3računi4/9naprav,21/1surove preference
bajtnoiste, config/gesla/ključi/data/core/cron/modeisti. Checkpointcomplete,
HTTPS200/istiSID/enabled/push2, brezSQLUPDATE/DDL/workerbootstrap ali nove
uporabniške dostave. Pomočnikova realna sintetična vaja+4negativnavarovalaPASS.
Test2 ostane isti; Apple/TestFlight izrecnoodložen, Windows/Linuxkasneje.
Fizični zvok29 ni preverjen; stare uporabnikove izklope ohrani.

15. oktober — **Android1.9.0(28) dejansko oddan za javno posodobitev z novima SL/ENgalerijama; Appleodložen**.
[Dokazi](docs/release/UPGRADE_1_9.md#portala). Na uporabnikovo zahtevo uporabljen
Codexvgrajenibrskalnik/prijavljeniTaknDevs; istiAAB28/SHA347d6d8b… uspešno
naložen prek običajnegafilechooser, brez spremembe dovoljenj ali novegradnje.
BravefileURLzahteva je odveč. Javni4698247597354229997/release4,28vključena/
27izključena/100%/obstoječa1državaSlovenija/SLen-USopombe;0izgubljenih/0novih
naprav. Obe galeriji8novih720×1280 slik:Utrip/opravila/Idejnik/Vrt/projekt/
nakupi/koledar/finance; ENlastniangleškiprizori/bajtnoenakeprefiksanekopije.
Stari elementi ohranjeni v knjižnici, ikona/featureisti. Ohranjenaprejšnja
kratka/celotnaopisaSLenUS tudi vključena, skupno7sprememb dokončno potrjenih.
**»Spremembe v pregledu« potrjeno04:44UTC15okt**, hitrapreverjanjašetečejo/
upravljanoOFF/objavapoodobritvi. **Odobritev/javna28šeNIPOTRJENA**, doslej
javna27ostane. Internikanalostajaneaktiven/nobeneinterneizdaje. Posnetek
android-public-28-submitted.png in besedilni dokazvbuild/qa/upgrade-release-20261014.
Uporabnik **izrecnoodložiAppleTestFlightinželisamoAndroid**: iOS28žeuploadcomplete,
vtemkorakuniAppleposega/CompleteTesting28dokaza/alijavneoddaje. Nobenega
ponovnegaciklusa gradnje/testov/strežniškemigracije. Koda/SDK/locks/dovoljenja/
končniAAB/IPA/prod+test1schema18/test2/splet soisti; naslednjeizidGooglovegapregleda.

15. oktober — **produkcija in pregledni test1 dejansko nadgrajena na0.14/schema18; iOS28naložen**.
[Strežniški dokazi](docs/server/UPGRADE_0_14.md), [izdaja](docs/release/UPGRADE_1_9.md).
Po odklenitvi novi ločeni capture/kopiji/resnični MariaDB10.11.19obnovi
networknone/noports/nobinds: prod92tabel322vrstic2DATA/SHA44eb4355…;
test1 92tabel313vrstic2DATA/SHA823a8681…. Stage/apply/verify/release PASS;
4stolpci+1prazna tabela/101source; vsi zgodovinski zapisi/gesla/naprave/
config/ključi/core/HTTPS/originalcron ohranjeni. Oba checkpointa released/
APIpausedfalse/workerCronRestoredtrue, javniAPIHTTPS200/istiSID/enabled/
novi kontrakti/push2. Produkcija3računi4naprave, test1 3računi8naprav; test2
nespremenjen. Stara abort mapa ni uporabljena za migracijo; stara319kopija
zdaj tudi resnično obnovljena izključno kot zgodovinski dokaz.
Xcodeobstoječicloudpodpis/profil26.9.2027/StoreIPA28.211.421B/SHA1f4564d1…
CRC/strictdeep/productionAPS/18privacy/DartFirebase PASS; isti6cearhiv
Organizer **uploadcomplete**, brez nove gradnje. AppleComplete in
TestFlightTesting28 še nista potrjena; uporabnik potrebuje spletno prijavo
vSafari. Androidrelease4 javni osnutek z SL/en-USopombami shranjen; **AAB28
ni naložen/oddán**, slike niso naložene. Razširitev zahteva dovoljenje
»Allow access to file URLs«, običajniOSpickerOpen ostaja onemogočen;
zahtevano uporabnikovo dejanje z razlago dostopa. Agent ni spreminjal
varnostnih dovoljenj. JavniAndroid27ostane, interniNeaktivno; iOSsamoTestFlight.

15. oktober — **novih 48 trgovinskih zajemov pripravljenih**, po izrecnem
naročilu med čakanjem na odklenitev Maca. [Zapis](docs/release/UPGRADE_1_9.md#novi-trgovinski-posnetki),
[manifest](docs/release/UPGRADE_SCREENSHOTS_1_9.json). Osem dejanskih prizorov
(Utrip/opravila/koledar/Idejnik/projekt/nakupi/Vrt/finance) × SL/EN × Android
telefon/iPhone/iPad; 720×1280/1320×2868/2064×2752. Ločeni sintetični pomnilniški
podatki, brez nameščene aplikacije ali strežniških zapisov. Vrt ima dejansko
potisnjeno pot in vrnitev, običajne sence/pisave; iPad pravo širšo postavitev.
18 capture PASS, tri ciljne analize čiste, vseh 48 vizualno pregledanih;
validator vseh 421 izdajnih vhodov isti kot 6ce59cf, dimenzije/neprosojnost/
različnost/49 ZIP CRC vnosov PASS. ZIP v build/releases s SHA a8a342e4…;
PNG-i v build/qa/upgrade-store-20261015. **Ni nove aplikacijske gradnje ali
spremembe AAB28/IPA, ni nalaganja novih slik ali trgovinske oddaje.**
Mac/strežniška obnova in oddaji ostajajo odprti koraki prejšnjega zapisa.

15. oktober — **vseh19 naročenih nadgradenj lokalno izvedenih in poslanih na main**.
[Izvedba](docs/UPGRADE_IMPLEMENTATION.md), [izdajni status](docs/release/UPGRADE_1_9.md).
Končni runtime6ce59cf/1.9.0+28: vrt/celozaslonska rast/grede/metri/zgodovina,
Idejnik/pinch/velikost/arhiv, rokiopomnikov, hierarhija/projektni editor,
članstva/brisanje/ownrecovery/earlyfinanceACL, nakupi/fokus/obvestila, gesla
in stabilne nastavitve opomnikov. Celotni7af1298PASS/15skip, zaključni62UI+27Darwin
PASS; analiza10prejšnjihinfo/brezwarningerror. Tretji zamrznjeni6ce kandidat
421/308runtime, AAB28SHA347d6d8b…/podpis/Firebase/8perms/16KiB/23+7PASS; iOSarhiv
in svežiMacDebugPASS,3gradnje/platformo, prvi2zavrnjeni/ohranjeni. **NiAAB28
uploada, IPAizvoza/TestFlight28 ali javne28oddaje.** Maczaklenjen; lastnik
potrebujeodklenitev zaobičajniOrganizer/portala. Windows/Linuxodložena.
FamilyHubjavni dd81e061/v0.14.0/schema18/paketSHAe6fda75…dejanskoobjavljen,
v0.13tagohranjen; živa produkcija/test1ostajata0.13/schema17. Produkcijski
svežicapture/prepare/pause503/65svarovalo/real92tabel319vrstic2DATAkopija
PASS, vendarBraveblokiraZIPprenos, pravaizoliranaobnovaNIcončana. **NobeneDDL
aliCodeSwap.** Pregledaniabort.php/shdejanskoobnoviAPI200/old96/schema17/
isteključe/config inbajtnioriginalcron22:21:27UTC14okt; zasebnabackup/state
ohranjena. Navadniindex302normalen;API200preverjenstrogoTLS/istiSID.
Prednadaljevanjempotrebninovcapture/pause/freshkopija/pravaobnova; stare
abortmapeNEuporabi zamigracijo. Test1/test2nespremenjena; produkcija
SMTP/FCMspetoriginaldelavci. **SvežPlayread-onlypotrdi1.8.0(27) javno
Na voljo vGooglePlay,100%/1država od14okt21:42**, release3;27ni večpending.
InterniAndroidostajaizključen/Neaktivno; vseprihodnjeoddajeizključnojavne.

14. oktober — **Android1.8.0(27) dejansko oddana za javno posodobitev** po
izrecnem naročilu, interni kanal potrjenoNeaktivno. [Dokazi](docs/release/REMINDER_SETTINGS_RELEASE.md).
Nastavitve opomnikov44bdd2b na izolirani mobilniAAB26osnovi/fa809b8+6ae5667,
6majhnih mobileShell prenosov; namizna prenova ni vključena.104ciljnihPASS
v dejanskem izoliranem izvoru/Noissues/23+7izdajnihPASS. Ena podpisanaAAB27,
323frozeninputs/19spremenjenih, oba locks/3config hash isti, byte-identical
Flutterengine/isti cert/Firebase/8dovoljenj/bundleCRC/16KiB PASS.78.476.231B,
a8a328e0…; prejšnjiAAB26ohranjen. Produkcija4698247597354229997/release3,
27vključena/26izključena,100%/Slovenija/SLen-USopombe/0novihizgubljenih
naprav. Ena sprememba dokončno potrjena: **Spremembe v pregledu**, hitra
Googlova preverjanja še tečejo; upravljanoOFF/objava po odobritvi.
**Ni potrjene odobritve/javne27/fizičnega novegaUI**, prej javna26ostane.
Interni4701286726300038561Neaktivno, brez nove interne izdaje ali nadaljevanja.
SDK/native/dovoljenja/gostovanja/FamilyHub/sheme/podatki/SMTPFCM/splet/Apple
isti; naslednje izid Googlovega pregleda, ne nova oddaja ali splošna matrika.

14. oktober — **Več → Nastavitve opomnikov lokalno izvedeno** po izrecni
uporabnikovi izbiri enega zaslona. [Dokazi in semantika](docs/REMINDER_SETTINGS.md).
Zgoraj množični preklopi trenutnih dovoljenih obsegov/kategorij, spodaj lokalni
prostori/projekti in skupni kanonični obsegi, vrste tudi Ideas; naprava/status
na istem zaslonu. Stara ločena razdelka odstranjena iz splošnih Nastavitev.
Lokalne izjeme dejansko uskladijo alarm/zvok in center/neprebrano; skupni
zvok brez druge lokalne zvočne zavore. SQLite batch/vrsta/ACK/rollback,
identiteta pred zapisom in pozne napake; validator kopije sprejme Ideas.
**104 ciljnih Flutter PASS**, ozki320/390 in1280/2×, pregledan390widgetizris,
Android debug PASS; analiza samo10prejšnjih info vtools/release. Obstoječi
opt-outi in legacy nastavitve ostanejo. Množično velja za trenutne skupne
obsege, novi lokalni dedujejo napravo; ne trdi, da strežnik hrani nov globalni
profil. **Ni nove trgovinske izdaje/fizičnega novega UI**; Androidjavni26/
interniNeaktivno/FamilyHub/sheme/gostovanja/SDK/locks/dovoljenja/splet/Apple
isti. Naslednji izdajni korak izključno javni, po naročilu, ne interni kanal.

14. oktober — **produkcijski FCM vključen, Google OAuth/validate_only200 in
dejanski push cron PASS**. [Dokazi](docs/server/PRODUCTION_PUSH.md). Lastnik
izrecno potrdi novi jivie-production-fcm-sender/FCMAPIAdmin/enJSONključ,
obstoječi testni sender isti. Ključ0600/zasebne0700 zunaj vseh15 rootov,
isti pregledani helper check/prepare/lint/activate in offline preflight PASS;
ločen32-byte pushkey, SMTPinclude ohranjen. Istiad569ID, HTTPS200/externalPush/
smtp/email=true; en nov minutely flock worker, stari cron bajtno ohranjen,
dejanski dnevnik46s/vsi števci0. Google validacija ne dostavi obvestila.
**Fizični prikaz še ni potrjen**: lastnik odstranil Android/pozabil geslo;
pojasnjena admin menjava istega anze.novsak (users.password), agent gesla ni
spreminjal. Lastnik nato potrdi uspešno prijavo in »Naprava je registrirana«,
read-only baza1aktivniAndroid za isti projekt. Pripravlja pravi oddaljeni
opomnik izUI; fizična dostava še sledi, ne nova
matrika/gradnja. Androidjavni1.7.1(26)/interniNeaktivno/FamilyHub0.13/schema17/
podatki/splet/test1/test2/Apple isti; APNs/redne kopije še ločeno. SMTPhelper
po FCMinclude/cron spremembi namerno zavrne nove hashe; ne obnavljaj starega
stanja ali rahljaj varoval. Povabilo ima HTTPS/deeplink, še nima Playinstall
povezave; besedilo ni spremenjeno.

14. oktober — **produkcijski pravi Android opomnik samodejno sent, fizični
prikaz/odpiranje potrjena**. [Dokazi](docs/server/PRODUCTION_PUSH.md). Lastnik
obnovi geslo sam, prijava/registracija PASS; read-only1Android/1pending, nato
1delivered/1sent/attempts1. Brez ročne dostave ali dodatnega obvestila. Lastnik
»dubu sm obvestilo, lahko ga odprem«, zvoka ni. Dom/reminders nima shranjene
preference, dejanski resolver sound=false; splošni »Opomniki na tej napravi«
zvok je lokalen. Naročeno Dom→Nastavitve obvestil→Opomniki→Zvok opomnikov;
shranitev in fizični zvok še sledita. Ne spreminjaj Androida ali ponavljaj
matrike; naslednje samo1zvočni preizkus. Povezava do opomnika je za urejevalca
ločeni zvonček splusom ob vrstici; prejšnja ⋯usmeritev popravljena.

14. oktober — **iOS1.7.1(26) dejansko AppleComplete/TestFlightTesting**.
[Dokazi](docs/release/IOS_CONNECTION_RELEASE.md). Lastnik potrdi namestitev25
in naroči isti popravek povezovanja kot javniAndroid26. Izoliranifa809b8+
6ae5667/version,285skupnih vhodov isti kotAAB26,333frozen/48native/oba locks/
SDK/18privacy/Firebase isti;7ciljnihPASS. Sveži arhiv/obstoječi cloudpodpis,
IPA c98d7f0e…/CRC/strictdeep/productionAPS PASS; upload16:24/buildb4430…Complete.
Lastnik sam sprejme novo13.10 razvojno pogodbo; StandardEncryption+FranceNo
shranjen. Predjavnoobjavo1tester/2builds:26Testing,25ohranjen; kratka navodila
shranjena. ASC1.7.1/build26Saved, pregledno geslo zdaj prisotno (samo bool,
brez branja/izvoza, pravilnost ni preverjena). **Ni javne iOS oddaje ali
fizičnega26/APNs dokaza**; naslednje ciljni iPhone tok in pregledni dostop/
oddaja. Android26/javni status/interniNeaktivno/splet/gostovanja/FamilyHub/
podatki ostajajo; sočasno produkcijskoSMTP delo ni del te iOS nadgradnje.

14. oktober — **produkcijski SMTP dejansko vključen in prejem v Prejeto potrjen**.
[Dokazi](docs/server/PRODUCTION_MAIL.md). Lastnik izbere obstoječi predal
admin@jivie.triparna.si in sam vnese geslo v skrit terminalski poziv, brez
branja/izpisa/klepeta/Git. Pravi tripar13, zasebna primerjana kopija obeh
konfiguracij/crontaba; TLS/prijava cp-21:465 PASS, ločeni32-byte mail ključ,
datoteke0600/imeniki0700. Vključeni smtp/emailInvitations/emailVerification/
passwordReset, isti ad569serverId; oba nova minutely mail workerja exit0,
cron dnevnika48s/0600, stare vrstice ohranjene. SPF/DKIM/PTR že veljavni,
dodan samo DMARC p=none za poddomeno (isti kot nadrejena politika). Natanko
eno benigno testno sporočilo lastniku, fizično »Prispelo v Prejeto«; brez
dejanskega povabila/registracije/reset sprememb.7 lokalnih varoval/PHP lint
PASS. FamilyHub0.13/schema17/računi/vsebina/AndroidAAB26/Console/splet/iOS/
test1/test2 isti. FCM in redne produkcijske kopije še ločeno odprto delo.
Kopija konfiguracije ni kopija podatkov; poštni ključ ohrani za pending vrste.

14. oktober — **Google Play povezava dejansko objavljena na jivie.app SL/EN**.
Uvodni in zaključni gumb na obeh domačih straneh ter povezava v nogi vseh8
strani odpirajo javni `si.triparna.jivie`. Besedilo odraža javni Android v
Sloveniji, iOS ostane v pripravi. Sveža zasebna kopija25 datotek dejansko
preverjena; objavljenih8 HTML,17 drugih datotek/pravice/lastništvo ohranjenih.
Vseh8 HTTPS200/hash PASS, ozka390/320 prikaza brez prelivanja; dejanski klik
odpre Jivie/TaknDevs/Namesti in opombe popravljene26. [Dokazi](docs/release/WEBSITE_GOOGLE_PLAY_LINK.md).
Android/AAB26, Console, FamilyHub, gostovane aplikacije in podatki ostanejo isti.
Prihodnje Android izdaje še vedno izključno javne, interni kanal Neaktivno.

14. oktober - **javni Android1.7.1(26) dejansko Aktivno / Na voljo vGooglePlay od05:48**, sveze prebrano v produkciji4698247597354229997/release2. [Dokazi](docs/release/PUBLIC_CONNECTION_UPDATE.md#confirmed-public-availability---14-october). Google je prej oddano26 odobril/objavil; ni nove oddaje/gradnje.1drzava/regija, istaAAB26/hash; interni kanal ostaja po narocilu Neaktivno. Starejsi pendingReview26 je zgodovina. User po lastni izjavi brez podatkov odstrani app in izstopi iz preizkusa; njegovPlay se kaze beta naslov/stare slike. Razsiritev izstopa ni fizicno potrjena; svetovano samo PlayStorecache/javniURL. Prihodnje Android izdaje izkljucno javne, brez ponovnega splosnega testnega kroga. Koda/SDK/locks/dovoljenja/gostovanja/FamilyHub/podatki/iOS/splet isti; SMTP/FCM/kopije se loceno delo.

14. oktober — **ista Android1.7.1(26) dejansko oddana za javno posodobitev;
interni kanal Neaktivno**. [Dokazi](docs/release/PUBLIC_CONNECTION_UPDATE.md).
Uporabnik fizično potrdi »Ok, zej povezovanje dela«. AAB26/hashisti brez nove
gradnje/promoviran iz knjižnice v produkcijo4698247597354229997/release2,
100%/samoSlovenija, SL/en-USopombe; samo1sprememba končno potrjena in **Spremembe
v pregledu**, hitra Googlova preverjanja še tečejo. UpravljanoobjavljanjeOFF,
objava po odobritvi; **javna26/odobritev še nista potrjeni**, javna25 ostane
aktivna. Interni4701286726300038561 potrjeno začasno zaustavljen/Neaktivno,
brez izbrisa paketov/zgodovine/testerjev. **Nova uporabnikova usmeritev: vse
prihodnje Android objave izključno javne; ne ustvarjaj internih izdaj in ne
nadaljuj internega kanala brez novega izrecnega naročila.** Lokalni ciljni testi
in preverjanje artefakta ostanejo. Izvor/SDK/locks/dovoljenja/gostovanja/
FamilyHub/podatki/iOS/splet isti, brez nove matrike; SMTP/FCM/redne produkcijske
kopije še ločeno odprto delo. Naslednje izid javne posodobitve26, ne nova oddaja.

14. oktober — **Android1.7.1(26) dejansko Aktivno za domači(15) od05:24**,
[Dokazi](docs/release/SPACE_CONNECTION_RELEASE.md). Popravek6ae5667 po potrditvi
predogleda povezovanja lokalnega gospodinjstva/organizacije odpre obstoječa
pravila strežnika; izrecni sprejem nadaljuje isto publikacijo enkrat, preklic
in menjava računa ohranita lokalno vsebino brez prenosa. Pre-fix regresija FAIL,
29ciljnihUI/podatkovnih PASS,7isti testi tudi v izoliranem izvoru PASS; ciljna/
izolirana analiza Noissues (main10prej obstoječih info v screenshottools).
Ena podpisana AAB26 iz izoliranegafa809b8/AAB25 plusnatanko1runtimepopravek+
version;320zamrznjenih vhodov, oba locks/SDK/confighashi/isti podpis/Firebase/
8dovoljenj, bundle/CRC/16KiB/23+7source PASS. Desktop spremembe niso vključene.
26vključen/25izključen v novi interni izdaji,0novih/izgubljenih naprav. Fizični
preizkus uporabnika še sledi; produkcijskiSMTP/FCM šeOFF, gostovanja/sheme/
podatki/iOS25/splet/javniFamilyHub isti. **Svež read-only Console potrdi tudi
javno1.7.0(25) Aktivno/Na voljo vGooglePlay od14.okt04:52**, ena država/regija;
Google je sam zaključil prejšnjo oddajo, starejši »v pregledu« je zgodovina.
Javna izdaja ni umaknjena/nadomeščena v tem koraku,26je samo interna. Uporabnik
naroča najprej fizični preizkus26, nato javno posodobitev/umik aktivne25.

14. oktober — **iOS App Privacy dejansko objavljen, TestFlight povabilo Invited**.
[Dokazi](docs/release/IOS_PUBLIC_PREPARATION.md). Lastnik je sam potrdil Publish;
agent je preveril vidno Published by Anže Novšak. Po izbiri »isti račun« dodan
samo obstoječi lastnikov Account Holder/Admin v Pred javno objavo: **1tester/
1build25**, brez novih upravljavskih pravic; prihodnje samodejne gradnje OFF.
E-poštna dostava/sprejem/fizična namestitev še niso potrjeni. Naslednje kratki
iPhone tokovi, pregledno geslo neposredno vASC ter končna oddaja. **Ni javne
iOS oddaje ali fizičnega/APNs dokaza**. Android/paketi/koda/SDK/locks/dovoljenja/
strežniki/podatki ostajajo isti; starejši pendingPrivacy/0tester zapis je zgodovina.

13. oktober — **iOS1.7.0(25) dejansko naložen in AppleComplete** iz istega
mobilnegafa809b8 kotAndroid25. [Dokazi](docs/release/IOS_PUBLIC_PREPARATION.md).
283lib/assets hashi/oba locks isti; sveži arhiv, Organizerobstoječi cloudpodpis
do26.9.2027, izvoženIPA7df6c483…/strictdeep/CRC/productionAPS PASS,18 SDKmanifestov.
CLI NoAccounts je obit po običajni prijavljeni XcodeUI poti, brez novihključev.
Applebuild4abbd687… jeReadytoSubmit/Test poStandardEncryption+FranceNo;
ni lažnegaNoEncryption ali slepegaInfo.plistfalse. ASC1.7/SLenopisa3391/3475,
14 sprejetih iPhone/iPad widget slik z odprto tablo,0EUR/samoSlovenija/
AvailableonAppRelease/18+ in kontakt/navodila/build25so shranjeni.
InternaPredjavnoobjavo ima1build/**0testerjev**, AppleIDše čaka. AppPrivacy12
vrst je dokončanpredlog brezTracking; **končniPublish čaka izrecno potrditev**
zaradiApplovega soglasja o točnosti/pravilih/posodabljanju. ReviewerUsername
je pripravljen, **geslo mora lastnik vnesti neposredno vASC**, ne klepet/Git.
**Ni javne iOS oddaje ali fizičnega iPhone/APNs dokaza**; naslednje pending
potrditve/TestFlight/fizični ključni tokovi/končna oddaja. AndroidAAB25/hash,
njegova oddaja, SDK/locks/dovoljenja/namestitve/gostovanja/podatki ostanejo.

13. oktober — **produkcija jivie.triparna.si dejansko FamilyHub0.13.0/schema17**,
po uporabnikovi novi Kanboard1.2.54 namestitvi. [Dokazi](docs/server/PRODUCTION_SETUP.md).
Sveža dejanska kopija in izolirana MariaDB10.11.19 obnova PASS:48tabel/40vrstic/
2datoteki; vsi row/CREATE/config/cron hashi. Po65sdrain migracije do17,92tabel/
44FH, **0Native računov/0naprav/nič uporabniške vsebine**; jivie_admin ohranjen,
47starih tabel/2100core datotek isti,96plugin datotek točnih. Novi serverId
ad56910f-ca2e-41ee-af0d-3f18081497cf. Zasebni config/data0600/0700 izven15docrootov,
HTTPS200/capabilities Ideas/assets/reports/enrollment in anonimni401 PASS.
2nova minutely workerja, stari crontab ohranjen, sveža dnevnika. Prvi račun še
ni ustvarjen; odprt FamilyHub enrollment, kode/gesla določi lastnik. Native
admin login pred prvim računom ne izvajaj. **SMTP/FCM OFF; email povabila/reset
in oddaljeni push še ne delujejo**, redne kopije še niso nastavljene. Kopija je
prednamestitvena, ne kopija prihodnjih uporabnikov. Pomočnik208kontrol PASS,
celotna Softaculous predloga in javni PLUGINS_DIR popravljena pred migracijo.
AndroidAAB25/test1/test2/app/splet/javni plugin repo ostajajo isti. Naslednje
prvi račun, produkcijska pošta/push/redne kopije, ne nov splošni testni krog.

13. oktober — **prva javna Android1.7.0(25) izdaja za Slovenijo je dejansko
oddana**. [Dokazi](docs/release/PUBLIC_ANDROID_SLOVENIA.md). Produkcija4698247597354229997/
release1 uporablja isti knjižničniAAB25/hash; samoSlovenija, uvajanje za vse,
SL/en-US začetne opombe. Sveža opisa3391/3475 ustrezata izvoru,7slik ostane.
Končni potrditveni gumb za11sprememb pritisnjen; Console **Spremembe v pregledu**.
Hitra samodejna preverjanja še tečejo pred dejanskim pregledom. Upravljano
objavljanjeOFF: objava po odobritvi; **odobritev/javna dostopnost še ni potrjena**.
Brez nove gradnje, izvornih/SDK/locks/dovoljenj/strežnikov/podatkov/Mac sprememb.
Naslednje izid Googlovega pregleda, ne ponovna oddaja ali nov splošni testni krog.

13. oktober — **FamilyHub povezava in razlaga lastnega strežnika sta objavljeni
na jivie.app SL/EN; oba Play opisa sta shranjena kot osnutek**.
[Dokazi](docs/release/FAMILYHUB_WEBSITE_AND_PLAY.md). Uporabnik je po premisleku
potrdil brezplačen Jivie + brezplačen javni FamilyHub pod MIT, pozneje izbirno
plačljivo upravljano gostovanje; repo je sam ponovno odprl, anonimno potrjen.
4 HTML objavljeni po preverjeni kopiji25 datotek,21 drugih datotek/pravice
ohranjene;4 HTTPS200/hash PASS. SL3391/en-US3475 znakov po reloadu enakih izvoru.
Odprtokodnost je izrecno samo FamilyHub. Ista Android AAB25/hash, brez nove
gradnje, gostovane nadgradnje ali javne oddaje. Naslednje države/Pregled objave.

13. oktober — **FamilyHub0.13.0 dejansko javno objavljen** v uporabnikovem
[kotlet13/kanban_family_hub](https://github.com/kotlet13/kanban_family_hub),
main/root commit7571d1b brez staršev in tagv0.13.0. [Dokazi](docs/release/FAMILYHUB_PUBLIC_REPOSITORY.md).
MIT s TriparNA copyrightom ohranjena byte-identical; Kanboard1.2.54 MIT preverjen,
plačljivo gostovanje/podpora dovoljeno, brez izključnega gostovalnega monopola.
105 dovoljenih javnih datotek,87 PHP byte-identical preverjeni izdaji; PHP88
tokenizer PASS, vseh97 ZIP vnosov/CRC/bajtov in anonimni HTTPS200 PASS. Javni
README/NOTICE/config.example brez gesel/docs/tools, brez appGit zgodovine,
konfiguracij/ključev/SQL/podatkov/kopij/internih pomočnih namestitev. Lokalni
repo `/Users/anzenovsak/Git/kanban_family_hub`; javni ZIP b90c73a7… pod dist/tagom.
Git noreply samo v novem repozitoriju; drugih identitet ne spreminjaj. Ob prihodnji
izdaji sinhroniziraj pregledani javni repo in nov tag, ne prepiši v0.13.0.
AndroidAAB25/SDK/locks/dovoljenja/živa gostovanja/podatki/Mac/splet/Console isti;
naslednje ista mobilna AAB25/države/Pregled objavljanja, ni nove funkcionalne matrike.

13. oktober — **odprta tabla Idejnika dejansko dodana na jivie.app SL/EN in
Google Play**: fotografija, vezana rdeča oznaka, risba police in lističa;7/8
telefonskih slik v shranjenem osnutku in8 spletnih posnetkov. En-US podeduje isto
galerijo; shranitev preverjena po reloadu. [Dokazi](docs/release/IDEAS_BOARD_SCREENSHOT.md).
720×1280 neobrezan widget izris iz izoliranega fa809b8/AAB25,283 javnih
lib/assets hashov PASS; dejanska foto normalizacija/cache/uredljivi elementi.
Vzorci samo v pomnilniški SQLite, ne v nameščeni aplikaciji ali strežniku.
Sveža spletna kopija24 datotek dejansko preverjena, objavljeni2HTML+PNG,
22 drugih datotek/pravice ohranjeni,3 HTTPS200/hash PASS. Android1.7.0(25)
AAB/izvor/SDK/locks/dovoljenja/FamilyHub/podatki/Mac nespremenjeni; ni javne oddaje.
Naslednje ista AAB25/države/Pregled objavljanja, ne nov splošni testni krog.

13. oktober,19:48 — **pregledni test1 FamilyHub0.13/schema17 in Google navodila
dejansko shranjena**. [Dokazi](docs/release/REVIEW_SERVER_UPGRADE.md). Sveža
dejanska kopija/izolirana MariaDB10.11.19 obnova:86 tabel/295 vrstic/2 datoteki/
2 imenika, vsi row/CREATE/config/HTTPS/cron/file hashi PASS. Po resničnem65s
drain sta nameščeni migraciji16/17, natanko6 praznih tabel,92 skupaj/96 datotek;
3 računi/7 naprav/isti95c1serverId/gesla/seje/config/DATA/core/SMTP/FCM/cron
ohranjeni, stare kode/kopije zasebno. Native HTTPS200/record5/Ideas/assets/prijave,
politika200 in anonimni slike/sync401. Macov jivie_review ohranjen, Idejnik in
dejanski report preview PASS, Usklajeno/0 čakajočih/spornih/zadržanih. Brez oddaje
prijave, admin ukrepa, sprejema pravil ali nove table/fotografije. Navodila476/500
v Console shranjena in ponovno preverjena; isto ime/geslo/URL. Android1.7.0(25)
AAB hash isti, app izvor/SDK/locks/dovoljenja/test2/produkcija/splet nespremenjeni.
**Naslednje javna izdaja istega AAB25, države in Pregled objavljanja**, ne ponoven
splošni testni krog. Javna oddaja/Googlova odobritev še nista izvedeni.

13. oktober — **Google Play pregledna prijava `jivie_review` na Macu PASS**, tudi
po ponovnem zagonu; dejansko vidni projekt/opravilo, nakupi in vzorčni odhodek
5 EUR. [Dokazi](docs/release/MAC_REVIEW_LOGIN.md). Nepodpisani desktop QA paket
ni imel Keychain dovoljenj; isti prevedeni paket je zdaj podpisan z obstoječo
identiteto/profilom/skupino, deep strict PASS in 315 izvornih vhodov nespremenjenih.
Paket `build/qa/review-access-mac-20261013/SignedProducts/Debug/Jivie.app` je odprt
s preglednim računom; geslo je vnesel uporabnik, ni prebrano/izvoženo. Console
navodila še kažejo test1 (record1–4, brez Ideas/prijav); test2 podpira aktualne
funkcije. **Pred oddajo uskladi pregledno gostovanje/navodila**, ne nov splošni
testni krog. Strežniki/Console/Android1.7.0(25)/izvor/SDK/locks ostajajo isti;
ni javne oddaje, nove Android gradnje ali vključitve zasebne sinhronizacije.

12. oktober,22:08 — **Data safety za Android1.7.0(25) dokončno shranjen v
Pregled objavljanja**, vseh11 vrst/podatkovni nameni/izbirnost potrjeni v
razširjenem predogledu. IARC je žeKončano; po končnem Shrani začetni seznam
10/11 izgine in izdajni koraki niso več zaklenjeni. To ni oddaja v pregled
ali javna objava. [Dokazi](docs/release/ANDROID_PHOTOS_DATA_SAFETY.md#koncna-shranitev-za-android17025).
Naslednje: preverjen Googlov dostop ter javna izdaja iste AAB25/države/povzetek.
Android/strežniki/desktop koda/SDK/dovoljenja niso spremenjeni v tem koraku.

12. oktober — uporabnik je naročil **namizno postavitev macOS/Windows/Linux**,
macOS UX najprej. [Izvedba](docs/DESKTOP_UX.md): neposredna prilagodljiva stranska
navigacija, iskanje dovoljenih izvornih zapisov, podrobnosti ob vsebini z lastnim
Navigatorjem, platformni meniji/⌘ oziromaCtrl ter namizni Utrip/projekti/finance/
Idejnik. Glavni Več ostane mobilni; namizni pripomočki so neposredno dosegljivi.
Osnutek se ne zamenja z drugim zapisom ali izgubi med navigacijo/resize; menjava
prostora potrebuje Shrani/Prekliči, varnostni preklic zapre le podrobnosti.
Računi/povabila/potrditve ostanejo modalni. Native namizno okno ostane namizno
tudi pri640×480; veliki mobilni prikazi ostanejo isti. **695 UI/projekcija/tema
PASS /1 opt-in skip**, dodatni640×480/2× PASS, analiza brez ugotovitev, sveža
izolirana macOS Debug gradnja PASS(brez podpisovanja). Običajna gradnja je imela
starXcodemodulni cache; svežDerivedData reši brezSDK/dependency sprememb.
Windows/Linux nativegradnji, fizična namizna uporaba/bralniki niso preverjeni.
Verzija ostane1.7.0+25, ni nove trgovinske/mobile/spletne izdaje ali namestitve.
Aktivni AAB25 ostaja prejšnji izvorfa809b8; gostovanje/FamilyHub/podatki/sheme/
kopije/SDK/locks/poverilnice/dovoljenja so nespremenjeni.

12. oktober,21:38 — **IARC za Android1.7.0(25) dejansko Končano**, PEGI3/
Interakcija uporabnikov; prijava uporabnikov/vsebine popravljena naDa.
Korak1 je že končan, novega sprejema pogojev ni bilo; končni povzetek shranjen
v Pregled objavljanja, ne celotna oddaja Googlu ali javna mobilna objava.
[Dokazi in matrika](docs/release/IARC_1_7_0.md). DataSafety še potrebuje končno
shranitev. Koda/gradnja/dovoljenja/strežniki/Apple in tekoče desktop spremembe
ostanejo; uporabljamo isto AAB25, ne ponavljamo funkcionalnega testnega kroga.

12. oktober,21:04 — nova interna **Android1.7.0(25) je Aktivno** za isti domači(15).
Vsebuje enoten Utrip/Planer/Prostor/Več iz50fd551. Ena podpisana AAB25,320
zamrznjenih vhodov, isti upload podpis/Firebase/8 dovoljenj kot24; bundle/CRC/
16KiB/23+7 izdajnih kontrol in source checker PASS. Prejšnjih651 funkcionalnih
PASS/1skip in čiste analize ne ponavljamo. [Dokazi](docs/release/UNIFIED_UX_RELEASE.md).
Po nadaljnjem naročilu **jivie.app dejansko posodobljen**:8HTML/CSS/7 novih
posnetkov, vseh16 HTTPS200 in točen hash. Sveža zasebna kopija17 datotek
dejansko preverjena;8 drugih datotek/config/.htaccess ohranjenih. SL/EN
zasebnost/izbris imata isto vidno vsebino. [Spletni dokazi](website/README.md).
6 novih720×1280 Android widget posnetkov in SL/en-US opisa dejansko shranjenih
v Play osnutek; stare slike ostanejo v knjižnici. Posnetki uporabljajo izolirane
vzorčne podatke; niso dokaz fizičnega telefona. Fizična nadgradnja25 še sledi.
FamilyHub/test2/produkcija, podatki/sheme, SDK/locks/iOS/Mac in javna mobilna
oddaja niso spremenjeni. DataSafety/IARC ostajata ločeno odprto delo.

12. oktober — uporabnik je naročil skupen Android/iOS UX in podagente Sol6.1/high.
**Utrip · Planer · Prostor · Več** so izvedeni kot štirje stalni cilji; ta usmeritev
ima prednost pred starejšim telefonskim predalom. Planer: Opravila/Koledar/Idejnik.
Prostor: projekti/finance ter področja vrste prostora; vrt ostane lastna domena.
Utrip uporablja dejanske dovoljene podatke danes/naslednjih7dni/projekti/opravila.
Nevtralna svetla/temna tema z modrim poudarkom, platformna tipografija/prehodi,
48-točkovni dotiki in prilagoditev 2× besedilu. Ne vračaj stalnih zastavic,
navpičnih editor dejanj ali raztezajočega statusa sinhronizacije.
**651 UI/projekcija/tema PASS /1 opt-in preskok**, analiza brez ugotovitev,
Android debug/iOS simulator gradnji PASS;28 widget posnetkov z izoliranimi
testnimi zapisi. [Dokazi in meje](docs/UNIFIED_MOBILE_UX.md). Mac je zaklenjen:
dejanski simulator UI, fizični iPhone in VoiceOver/TalkBack niso potrjeni.
Različica ostane1.6.1(24), ni nove trgovinske izdaje. Sheme, podatki, pravice,
strežniki, SDK, zaklenjene odvisnosti in dovoljenja ostanejo isti.

12. oktober,15:36 — po uporabnikovem dovoljenju za shranjeno geslo je prijava
**jivie** dejansko uspela prek običajnega samodejnega izpolnjevanja; geslo ni bilo
prebrano/izpisano. **SL/EN zasebnost z Idejnikom/fotografijami je objavljena** na
jivie.app, vseh8HTML HTTPS200/bajtni hash ter oba pogojna cache preverjanja PASS.
Pred objavo zasebna tar kopija celotnega public_html,20 drugih datotek/imenikov
z enakimi bajti/pravicami; PHP/.htaccess/.well-known/assets ohranjeni. Paket8HTML
je isti e175fdd8..., sprememba samo spletne vsebine. Prejšnja ovira prijave je
odpravljena; Data safety vseh11 vrst ostaja shranjen osnutek, ni oddan v pregled.
[Dokazi](docs/release/ANDROID_PHOTOS_DATA_SAFETY.md#objava-po-prijavi-s-shranjenim-geslom).
Android1.6.1(24), FamilyHub in Apple nespremenjeni. Naslednji korak je oddaja
in preostali konkretni javni obrazci, ne ponovna prijava ali nov testni krog.

12. oktober — Android fotografije: **Data safety vseh11 vrst dejansko shranjen kot
osnutek** za trenutno interno1.6.1(24). Photos dodan, vsi odgovori uporabe/namena
izpolnjeni; CollectedYes/SharedNo/OptionalYes/EphemeralNo, HTTPS in obstoječi
privacy/delete URL. [Matrika in dokaz izvedbe](docs/release/ANDROID_PHOTOS_DATA_SAFETY.md).
Ni oddaje v pregled ali javne objave. SL/EN zasebnost je pripravljena v preverjenem
8HTML paketu; **spletna objava čaka prijavo cPanel jivie**, ker je seja potekla in
lastnik ni pri računalniku. Ne uporabi tripar13 kot nadomestila. Koda/gradnja/
8dovoljenj/SDK/strežniki so isti; Apple je izrecno odložen. Uporabnik je potrdil,
da popravljena rokica/pan/zoom na Androidu zdaj deluje. Naslednji korak je spletna
objava z zasebno kopijo in HTTPS/cache preverjanjem, nato ločena oddaja deklaracije;
ne nov splošni testni krog ali nova gradnja samo zaradi deklaracije.

12. oktober — po fizični Android prijavi zamrznjene rokice je popravek
**Android1.6.1(24) Aktivno za domači(15) od12:36**. Funkcionalnif6520a0/
metadata196b711, [dokazi](docs/release/IDEAS_PAN_ZOOM_RELEASE.md). Sam onPanCancel
je ohranjal otroški PanGestureRecognizer in kradel viewerjeve poteze; ves
risarski komplet je zdaj skupaj izključen v hand/read-only načinu. Menjava
orodja/ACL/boardID prekliče nedokončano potezo; podatki/fotografije/osnutki/
formati/strežnik ostanejo. Pred-fixdejanski pan odpove360/800/1280,
20 ciljni UI PASS/čista ciljna analiza; novi testi dejansko pan/pinchajo po
risanju/izbiri/dviguprsta/reentry in ne spreminjajo JSON table. Ena podpisana
AAB24,317 frozeninputs/isti cert+Firebase+8perms kot23/bundle/CRC/16KiB/23+7
source PASS;23 ohranjen in iz nove izdaje izključen,0 novih/izgubljenih naprav.
Uporabnik je potrdil osnovno fizično delo Idejnika na Androidu; fizični
preizkus popravljenih potez24 še ni potrjen. FamilyHub0.13/schema17,
gostovanje, SDK/locks, iOS/Mac/splet/javna objava niso spremenjeni.

12. oktober — po naročilu naslednjega koraka je **test2 FamilyHub0.13.0/schema17**
in **Android1.6.0(23) Aktivno za domači(15) od11:52**. Funkcionalni03ce0de/
metadata528185a, [dokazi](docs/release/IDEAS_RELEASE.md). Sveža dejanska kopija
obnovljena v izolirani MariaDB10.11.19 (networknone/noports/nobinds):90 tabel/
149 vrstic/2 datoteki/2 imenika, vsi row/create/file/config/marker hashi PASS.
GDJPEGPNG pozitivno tudi v spletnem API. Guarded helper0c2747de… po dejanskem
65s drain doda2 prazni tabeli, namesti96 datotek, ohrani149 vrstic/definicije/
identitete/config/data/core/HTTPS/cron/SMTP/FCM; samo metadata16→17. Stari
vtičnik in kopije ostanejo zasebno, trenutni IDf48b/account1/devices2 isti.
HTTP200/ideas+ideaAssets/record5, anonimne slike/sync5 so401, obstoječi admin
reports dosegljiv; noben Native sprejem/prijava/ukrep ni oddan. Test1 ostane
0.11.2/schema15/HTTP200/95c1. Aktualna0.13 kopija mora zajeti vse podatkovno
drevo s fotografijami; stari helper16 po migraciji ni dokaz kopije17.
Ena podpisana AAB23,317 frozen inputs/isti cert+Firebase+8perms kot22, brez
kamere/širokihmedia/storage, bundle/CRC/16KiB/23+7/source PASS.22 ohranjen in
iz nove izdaje izključen,0 izgubljenih/novih naprav. Telefon fizično še ni
posodobljeno potrjen. Mac/iOS/produkcija/splet/javna oddaja niso spremenjeni.
Na test2 FCM/SMTP ostaneta OFF; obvestilni center je podprt, oddaljena dostava
ni nov fizični dokaz. DataSafety/IARC/javno preverjanje še sledijo.

12. oktober — uporabnik je naročil izvedbo **Idejnika**: lokalno izvedene uredljive
table z besedilom/lističi/risbami, fotografijami in nanje vezanimi oznakami,
premikom/merilom/rotacijo, pan/zoom ter undo/redo. Lokalni osebni/gospodinjski/
organizacijski/projektni prostori, Vsi z izrecnim ciljem, osnutki ločeni od Save.
Deljenje ima dejanske zasebne foto bajte, sync5/record5, obvestila ideas, združitev
različnih elementov/ohranjeni konflikt, celotno prijavo s fotografijami.
**Odjemalec schema9/kopija5, FamilyHub0.13.0/schema17 v izvoru**. Stare kopije in
izvirne čakajoče operacije ostanejo. Šifrirana samostojna obnova table/fotografije
brez starega strežnika je dejansko PASS. Izrecni zasebni prenos in lokalna objava
kopirata tudi osnutke brez objave; predogled pokaže ločene števce. Anonimni osebni
izvirniki se po prenosu ne obudijo pri odjavi. Viewer lahko bere/prijavi ob
zapisovalnem blocked, brez pravic urejanja; preklicane politike niso obite.
**1060 Flutter uspešnih/14 opt-in preskokov**, vseh18 prejšnjih testnih predpostavk
razrešenih v12 podatkovnih/28 UI PASS,42 ciljni UI/13 novi podatkovni PASS, dejanski
Dart/HTTP PASS.468 PHP kontrol na3 bazah,3 migracije16→17 z ohranjenimi hashi/
definicijami/identiteto,8 admin kontrol,87 PHP lint,18 paketnih PASS. Analiza brez
ugotovitev, Android debug/web release PASS, istih8 dovoljenj brez kamere/širokih
media/storage. image4.7.2 je že zaklenjen, premaknjen v runtime; SDK/locks verzije
nespremenjene. [Izvedba/paketa/naslednji korak](docs/IDEAS_IMPLEMENTATION.md).
**Ni nove gostovane ali trgovinske izdaje**: test2 ostaja0.12/schema16, aktivni
Android1.5.2(22), iOS/Mac/splet/produkcija nespremenjeni. Pred gostovano17 sta
nujna GD in sveža dejanska kopija/obnova16 s celotnim zasebnim datotečnim drevesom.
SL/EN zasebnost je lokalno usklajena s fotografijami, Console/javna oddaja ne.

12. oktober — korekcija urejevalnikov je objavljena: **Android1.5.2(22) Aktivno
od08:54** za isti domači(15). Funkcionalni02cbfec/metadata1c39057, [dokazi](docs/release/EDITOR_ACTIONS_RELEASE.md).
Prijava ob naslovu; ena vrstica redDelete/Cancel/Saveicon v sorodnihCRUD obrazcih.
133 ciljnihUI PASS/analizaNoissues;305 frozeninputs, isti podpis/Firebase/8perms
kot21, bundle/CRC/16KiB/23+7kontrol PASS. Ena podpisanagradnja; AAB20/21 ohranjena.
Naložen22/21izključen,0 izgubljenih/novihnaprav. Telefon fizično še ni nadgrajen;
strežniki/sheme/podatki/iOS/Mac/javna izdaja niso spremenjeni.

12. oktober — dodatna izrecna korekcija urejevalnikov: obstoječi gumb »Prijavi
vsebino« sodi ob naslov obrazca. Spodaj ena poravnana vrstica: rdeča ikona
brisanja, besedilni Prekliči, ikona Shrani z namigom. Ne vračaj navpičnega
OverflowBar razporejanja teh dejanj. Uskladi sorodne obrazce Shrani, ne spreminjaj
semantike registracije/povabil/potrditev/oddaje prijave. [Dogovor in obseg](docs/EDITOR_ACTIONS_LAYOUT.md).
Ta korekcija je po interni1.5.1(21), pozneje objavljena v1.5.2(22).
Poverilnice, strežniki, sheme in pravice ostanejo isti.

12. oktober — po izrecnem naročilu je interna **Android1.5.1(21) Aktivno od08:22**
za isti **domači(15)**. Funkcionalni aa1db2b/metadata1ba60b6; stalne zastavice
so prestavljene v meni/podrobnosti. [Dokazi](docs/release/CONTEXTUAL_REPORTS_RELEASE.md).
304 zamrznjeni vhodi, isti podpis/Firebase/8 dovoljenj kot20, bundle/CRC/16KiB/
23+7 kontrol PASS. Predhodnih201 ciljnih UI PASS in čiste analize ne ponavljamo.
Naložen preverjeni AAB21,20 izključen,0 izgubljenih/novih naprav. Telefon fizično
še ni nadgrajen; FamilyHub/test1/test2/iOS/Mac/javna izdaja niso spremenjeni.

12. oktober — uporabnik je zavrnil stalne zastavice prijave ob vrsticah.
Prijava sodi v običajni meni »…« ali podrobnosti; uporabniška prijava v meni
ob članu. Ohraniti je treba bralni dostop do prijave in izrecno oddajo obrazca.
[Korekcija prikaza](docs/MODERATION_AND_REPORTING.md#uporabnikova-korekcija-prikaza--12-oktober)
je sprememba izvora po AAB1.5.0(20), pozneje objavljena v21; strežnik ni nadgrajen.
Ne trdi, da je ta prikaz že nameščen na telefonu. Google ne predpisuje stalne
zastavice; ne vračaj je v sezname. Pogodbe, sheme in podatki ostanejo isti.

12. oktober — po nadaljnjem izrecnem naročilu sta izvedena gostovana namestitev
in interna izdaja: **test2 FamilyHub 0.12.0/schema16**, **Android 1.5.0 (20) Aktivno
za domači (15) od 07:32**. Metadata 9275d92; [dokazi](docs/release/MODERATION_RELEASE.md).
Sveža dejanska kopija obnovljena v izolirani MariaDB 10.11.19: 86 tabel/141 vrstic/
2 datoteki, vsi hashi PASS. Helper bda2dcd4... po 65s praznjenju prometa doda 4 prazne tabele,
namesti 91 datotek, ohrani vse stare vrstice/definicije/identitete/config/data/core/
HTTPS/SMTP/FCM/cron; originalni plugin/kopiji ostanejo zasebno. HTTP200/isti f48b
serverId, moderation1+pravila1, javna SL/EN politika in obstoječi admin reports
dejansko dosegljivi. Noben Native sprejem/prijava/ukrep ni oddan v imenu lastnika.
Podpis/Firebase/dovoljenja kot 19, 303 zamrznjenih vhodov, bundle/CRC/16KiB/23+7 kontrol PASS.
Test1 ostaja 0.11.2/schema15/HTTP200/isti 95c1ID; produkcija, iOS, jivie.app nespremenjeni.
Telefon še ni fizično nadgrajen; nova Mac gradnja še ni nameščena (stara zaprta
za ustavitev sinhronizacije). Fizični tok in javna oddaja še sledita. Stari backup helper15 po
migraciji ne potrjuje kopije16. Ne razglasi celotne javne izdaje ali obnove za končano.

12. oktober — uporabnik je naročil nadgradnjo prijav/pravil v Jivie in FamilyHub,
z delom lokalno; portali, gostovana namestitev in fizični preizkus sledijo doma.
**FamilyHub0.12.0/schema16** in odjemalčev tok sta lokalno izvedena: izrecni
strežniško uveljavljeni sprejem pred skupnimi uploadi, omejeni spletni predogled
in prijave vsebine/vidnih članov, APP_ADMIN TLS/CSRF obravnava, revizijsko varni
ukrepi in odpravljive omejitve prostora. Prijave ostanejo na izbranem strežniku,
ne pri TriparNA/cPanel ponudniku. Lokalno/zasebno delo, branje, joining/reporting
in varnostni preklici so ločeni; pending/opId/izvoz ostanejo. **1028 Flutter PASS /
14 opt-in skips**, ločen dejanski Dart/HTTP PASS, analiza brez ugotovitev,
**192 PHP kontrol / 3 migracije15→16 / 83 PHP lint PASS**, Android debug PASS.
Izvorna/paketna/Firebase preverjanja so uspešna. [Dokazi, paketi in naslednji
korak](docs/MODERATION_AND_REPORTING.md). Portali niso uporabljeni, nobena živa
namestitev ni nadgrajena: testni strežniki ostanejo0.11.2/schema15 in aktivni
Android1.4.1(19) **nima novih prijav**. Appverzija/SDK/locks/podpis niso spremenjeni;
novo podpisano kodo različice pripravimo po vrnitvi. SL/EN zasebnost je pripravljena
lokalno, ne objavljena. IARC/DataSafety/javni pregled še niso zaključeni. Meje
obnove iz server-loss dnevnika ostanejo; ne razglasi celotne javne izdaje za končano.

11. oktober — po izrecnem naročilu nove Android gradnje s popravki je podpisana
**1.4.1 (19)** dejansko **Aktivno** na istem internem kanalu za **domači (15)**,
od **21:55**. Metadata `1b7e7f6` so main/origin; vsebujejo `d627bbe`, `1284ca3`
in `3d91b37`. 300 zamrznjenih vhodov, isti podpis/Firebase kot AAB18, enakih osem
dovoljenj brez širokih media/storage, bundle/CRC/16 KiB in 23+7 izdajnih kontrol
PASS. Funkcionalnih 1002 PASS/13 skips in čiste analize brez novih sprememb nismo
ponavljali. [Dokazi](docs/release/ANDROID_FIXES_RELEASE.md). Fizična nadgradnja19
še ni potrjena. Console zasebnost je shranjena, Data safety je osnutek desetih
kategorij. IARC ponovno zahteva neoznačen sprejem pogojev; agent ga ni sprejel.
Aktualni deljeni organizer še nima terms/reportcontent/reportuser toka, ki ga
Google zahteva tudi za zaprte skupine. Javna kandidatka ni oddana/odobrena;
naslednji korak so te konkretne zahteve, ne nov splošni testni krog. Strežniki,
iOS, SDK in odvisnosti niso spremenjeni.

## Namen in dogovorjeni obseg

11. oktober — zaključeni dovoljeni deli fizičnega test2 izpada: dejanska strežniška
kopija obnovljena v izolirani MariaDB 10.11.19 (86 tabel/134 vrstic/2 datoteki,
vsi hashi PASS). Test2 začasno HTTP503; Mac ohrani podatke, ustvari/uredi task
in finančni 7 EUR; ponovni zagon ohrani vrsto 3. Odkriti blokiran izvoz HTTP503 je
popravljen **3d91b37 na main/origin**: **1002 Flutter PASS / 13 opt-in preskočenih**,
analiza brez ugotovitev; veljavne zavrnitve pravic ostanejo failclosed. Nova podpisana
Mac 1.4.0 (18), 297 ujemajočih vhodov/iste podpisne identitete, dejansko shrani JSON
2 task + 1 finance brez skrivnosti. Isti test2 je vrnjen: HTTP200/isti serverId,
Usklajeno/vrsta 0; read-only baza potrdi 3 zapise in 3 receipts 200 za izvirne opId,
vsak enkrat. Končni gospodinjski ledger 131/75/25 EUR, skupaj 231, prihodki 50/odhodki 19.
Nič ni trajno izbrisano. [Končni izid in meje](docs/server/SERVER_LOSS_TEST.md#končni-izid-tega-preizkusa--11-oktober-2059).
Uporabnik je odsoten in izrecno dovolil izpust nedosegljivih testov: fizični
povračili 10/20, Android offline/expiry, novi celotni klientski šifrirani kopiji in
samostojna obnova praznega profila so NEPREVERJENO. Živi Android18 novih
popravkov še nima. Ne razglasi celotnega A–F ali javne izdaje za dokončane.

11. oktober — dejanski dvosmerni preizkus test2 potrdi Androidove trenutne finance
138/75/25 EUR in novo `Slt android` na Macu; uporabnik potrdi tudi Androidov hladni
zagon ter projektni strošek 30 EUR/stanje 70 EUR. Priprava odkrije prvi payment
bootstrap (prazen finance3 snapshot se ni prenesel) in zavajajoč predogled kopije.
Oba popravka sta lokalno preverjena: **965 Flutter PASS / 13 opt-in preskočenih**,
analiza brez ugotovitev. Predogled loči osebno/drugo lokalno/preneseno/ohranjena
izhodišča ter evidence plačil; format/schema/izvoz so isti. Nova podpisana Mac
gradnja in dejansko plačilo/kopija še sledita; izdani Android18 novih popravkov
še nima. Test2 backup helper hosted read-only check potrdi1 račun/2 napravi/
86 tabel/2 zasebni datoteki; gostovani export+dejanska obnova še čakata.
[Dokazi](docs/server/SERVER_LOSS_TEST.md#dva-popravka-odkrita-med-pripravo).
Strežnik je dosegljiv, nič ni izbrisano, celoten A–F ni zaključen.

11. oktober — račun slt_test na ločenem test2 je ustvarjen in potrjen. Mac je
objavil SLT gospodinjstvo (4 zapisi + vrt); read-only baza potrdi vseh 5 vrst po 1.
Android uporabnik potrdi isto vsebino na 1.4.0. Fizična objava je odkrila star
DropdownButton assertion po vezavi izbranega lokalnega prostora. Funkcionalni
**d627bbe** je na main/origin: prehod sledi točnemu bindingu istega računa; pozna
izbira ne prepiše uporabnikove izbire/Vsi ali novega računa. Lokalni katalog se iz
account-only toka ne odpre po nepotrebnem. **950 Flutter PASS / 13 opt-in
preskočenih**, analiza brez ugotovitev; 8 novih real-provider/SQLite regresij.
[Dokazi in stanje](docs/server/SERVER_LOSS_TEST.md#prva-fizična-objava-in-popravek-izbora).
Nova podpisana Mac 1.4.0 (18) je odprta z ohranjeno prijavo; dejanska nova objava
organizacije/projekta potrdi prehod brez napake. Finančni ledger gospodinjstva
potrdi 138/75/25 EUR, skupaj 238 EUR, prihodek 50/odhodek 12 EUR. Osebno
plačilo projektnega stroška še čaka na pregled nedosegljivega UI dejanja; Android18 v Play še nima tega popravka,
appverzija/strežnik/shema/SDK niso zvišani ali nadgrajeni. Celotni A–F še čakajo,
strežnik ni izključen ali izbrisan.

11. oktober — uporabnik je pripravil kopiji na Macu/Androidu in poročal o ničlah.
[Preverjanje](docs/server/SERVER_LOSS_TEST.md#predogled-ničel--11-oktober) je pokazalo
zavajajoč predogled: osebni števci ne štejejo ločenih prenesenih zapisov/financ in
drugih lokalnih prostorov, čeprav jih izvoz vključuje. Macov skupni projekt je še
viden; shranjena šifrirana kopija je ohranjena zasebno in strukturno preverjena,
z uporabnikovim geslom dejansko odprta: osebno0, 2 strežniška obsega, 0 prikazanih
operacij. Obnova ni potrjena. 39 ciljnih testov PASS ni fizični dokaz obnovljene
vsebine. Popravek predogleda in regresija oseben0/skupno>0 še nista izvedena;
Mac je po kopiji standardno odjavljen iz test1; novi slt_test je po uporabnikovi
oddaji potrjen v novejšem dodatku zgoraj. Noben strežnik ni odstranjen.

11. oktober — uporabnik je naročil preizkus izgube strežnika z novim ločenim
`jivie-test2.triparna.si`, prijavo/urejanjem in kasnejšo odstranitvijo. [Protokol](docs/server/SERVER_LOSS_TEST.md)
loči sinhronizacijo, dejansko kopijo, izpad, offline/restart/expiry ter samostojno obnovo.
Svež zaprti Kanboard 1.2.54/FamilyHub 0.11.2 paket je lokalno preverjen; SMTP/FCM
ključi drugih namestitev se ne kopirajo. Na računu tripar13 je ustvarjena ločena
domena z veljavnim TLS in nova baza tripar13_jivietest2; uporabnik je sam oddal
Softaculous namestitev Kanboard 1.2.54. FamilyHub 0.11.2/schema15 je dejansko
nameščen: nova identiteta f48b41ae-c6bb-4f2d-ae13-0aa7fa255993, ohranjeno jedro/DB
vrstice, 83 datotek vtičnika; config/data sta zasebna, HTTP301→HTTPS, SMTP/FCM
izključena. Skrbniška spletna prijava je potrjena; prvi aplikacijski račun še čaka.
Izhodišče Mac 1.3.2 (17) je takndev/test1/Vsi; dejansko preverjanje kopije in odjava
sta v novejšem dodatku zgoraj. Prva faza izgube je
reverzibilna samo za test2; trajni cPanel izbris potrebuje konkretno potrditev pri
dejanju in predhodno preverjeno kopijo. Fizični A–F so še ČAKA, običajna seja je 30 dni.

11. oktober — nadaljevanje po main merge: podpisana interna Android izdaja
**1.4.0 (18)** iz `7fb5ed9` na main (cleanup `7726d76`, merge
`b6832c2`). 298 zamrznjenih vhodov, isti podpis/Firebase kot AAB17, manifest brez
širokih media/storage dovoljenj, 16 KiB, 23 izdajnih in 7 Firebase kontrol PASS.
[Dokazi in stanje oddaje](docs/release/CLEAN_ORGANIZER_RELEASE.md).
Google Play potrjuje **Aktivno**, za isti seznam **domači (15)**, od **12:41**.
Prava shranjena prijava je v Codexovem brskalniku; organizacijski račun se imenuje
**TaknDevs**, njegov potrjeni ID `4991604398202512900` je račun TriparNA. Ne sklepaj
o napačnem računu zgolj iz tega imena; prejšnja trditev o manjkajočem dostopu je popravljena.
FamilyHub, iOS in javna objava niso spremenjeni; fizična nadgradnja še ni preverjena.

11. oktober — uporabnik je naročil popolno odstranitev starega mobilnega vmesnika
in njegovih odvisnosti ter združitev na main. `lib/features`, `lib/kanboard`, stari
modeli/providerji/credential/cache/default storage in vse stare poti so odstranjeni.
Glavni razred je `JivieApp`; novi organizer, FamilyHub, nastavitve, finance in kopije
ostanejo. open_filex/qr_flutter/qr in stari ikoni so odstranjeni, druge zaklenjene
odvisnosti/SDK nespremenjeni. Podatkovni formati, baze, Hive in namizne identitete
so ohranjeni; poverilnice/predpomnilnik starega odjemalca in AI ključi se ne berejo
ali brišejo. **942 Flutter PASS /
13 opt-in preskočenih**, analiza **No issues found**, Android/web/iOS simulator ter
izolirani macOS Debug PASS. [Aktualni dokazi](docs/release/LEGACY_INTERFACE_REMOVAL.md)
imajo prednost pred starejšimi opisi dosegljivega Kanboard UI spodaj.
Različica in nameščene interne aplikacije, Play, iOS ter FamilyHub niso spremenjeni.

11. oktober — prva javna izdaja je izrecno **brez AI**. Stari klepet, nastavitve,
pomoč pri opravilih, neposredne poti, providerji in OpenAI transport so odstranjeni
iz izvora. Končni preverjevalni AAB nima širokih storage/media dovoljenj iz open_filex;
FileProvider in obvestila ostanejo. Stari lokalni podatki/ključi se ob nadgradnji
ne brišejo ali nalagajo. SL/EN zasebnost je objavljena s podporo `support@jivie.app`
(uporabnik potrdi delujoč predal). Po njegovi nadaljnji izrecni korekciji javna
zasebnost nima odstavka o AI ali razvojni zgodovini; opisuje prvo dejansko izdajo.
972 Flutter PASS / 13 opt-in preskočenih, analiza 31 podedovanih info brez napak
ali opozoril; [aktualni dokazi in meje](docs/release/NO_AI_FIRST_RELEASE.md).
Različica, nameščene interne aplikacije, Play, iOS in FamilyHub ostajajo nespremenjeni.

11. oktober: predstavitvena stran **jivie.app** je po uporabnikovem naročilu objavljena
na ločenem cPanel računu `jivie`, `/home/jivie/public_html`. Vseh osem SL/EN strani
(predstavitev, pomoč, zasebnost, izbris) je preverjenih s HTTPS 200 in ujemanjem paketa;
HTTP se preusmeri na HTTPS. Obstoječe PHP nastavitve in `.well-known` so ohranjene,
kopija in prenosni ZIP sta zunaj javne mape. [Dokazi objave](website/README.md) imajo
prednost pred starejšimi 403/404. Besedilo sledi 1.3.2 in pošteno ohrani razkritje še
dosegljivega AI ter omejitve obnove. To ni javna mobilna objava, končna trgovinska
deklaracija ali poseg v FamilyHub produkcijo; njihove odprte postavke ostanejo.

Najnovejša dopolnitev 11. oktobra je [popravek prebranosti in sedemdnevna hramba obvestil](docs/INBOX_READ_STATE_AND_RETENTION.md). Ikona kaže trenutno stanje, namig dejanje; neprebrano je krepkejše in barvno poudarjeno. Rok teče od readAt, ne createdAt; ponovljeno branje ne podaljša roka, unread ga prekliče. Strežniško čiščenje uporablja obstoječi cron opomnikov in visibility_revision na schema15. Minimalna lokalna potrdila preprečujejo ponovno ustvarjanje opomnikov iz še odprtih opravil/financ. `notification_missing` pri zastarelem inbox.read ne sme blokirati celotnega prostora. Izvedba je objavljena: funkcionalni `74aa41c`, različica `eafb30b` in strežniška priprava `8de8cc7` so na `origin/codex/email-invitations`. Android **1.3.2 (17)** je aktiven za **domači (15)** od 08:26; nova podpisana Mac gradnja je odprta z ohranjeno prijavo takndev. Testni strežnik je **FamilyHub 0.11.2/schema15**, po dejanski izolirani obnovi **86 tabel, 273 vrstic in 5.886 zasebnih datotek**, brez ponastavitve podatkov. [Izdajni dokazi](docs/release/INBOX_RETENTION_RELEASE.md) imajo prednost pred starejšimi stanji spodaj. Produkcija, iOS, javna objava in main niso spremenjeni.

Najnovejši izdajni korak 11. oktobra: funkcionalni **bdf36d9** in različica **13e8f46** sta na `origin/codex/email-invitations`. Android **1.3.1 (16)** je aktiven za **domači (15)** od 07:30, nova podpisana Mac gradnja je odprta kot takndev. Testni strežnik uporablja **FamilyHub 0.11.1/schema15**, brez migracije ali spremembe shranjenih preferenc, po sveži izolirani obnovi **86 tabel, 247 vrstic, 2.849 zasebnih datotek**. Vseh pet rednih delavcev je po odprtju potrjeno svežih. [Izdajni dokazi](docs/release/NOTIFICATION_DEFAULTS_RELEASE.md) imajo prednost pred starejšimi stanji spodaj. Fizični Android push preizkus nove izdaje še sledi; Mac ima center v aplikaciji, ne oddaljenega sistemskega push. Produkcija, javna objava, iOS in main niso spremenjeni.

Dopolnitev 11. oktobra: uporabnik je na Androidu potrdil prehod politike Doma, prikaz novega projekta/opravila drugemu računu na Macu ter spremembo z Maca na telefon s povezanim stroškom brez podvojitve. Obvestila pod zvončkom so potrjena na obeh napravah. Nova naročena lokalna nadgradnja je [privzeti push in skupno označevanje prebranega](docs/NOTIFICATION_DEFAULTS_AND_READ_ALL.md): odsotne nastavitve kategorij pomenijo push/inApp ON, email/sound OFF, shranjeni izklopi ostanejo; napravno dovoljenje in registracija sta ločena. »Označi vse kot prebrano« zajame upravičeno vsebino trenutnega filtra, ne zaključi opravil ali plačil in ne zajame kasnejših prihodov. Nastavitve kategorij so uredljive tudi brez registracije trenutne naprave. Gostovanje in nameščena 1.3.0 (15) te nove spremembe še nimata; macOS sistemski push ostaja neizveden. Preverjeno: **963 Flutter PASS / 13 opt-in preskočenih**, 582 PHP kontrol na treh bazah, 10 paketnih testov ter analiza brez napak/opozoril (35 podedovanih info). Podrobni dokazi in meje so v navedenem dokumentu.

Izdajni korak 10. oktobra je zaključen: funkcionalni commit **70f6113** in izdajna priprava **e0bc9a1** sta poslana na `origin/codex/email-invitations`. **FamilyHub 0.11.0/schema15** je nameščen samo na `jivie-test.triparna.si`, po sveži preverjeni obnovi **85 tabel, 204 vrstic, 1335 zasebnih datotek** v izolirani MariaDB 10.11.19. Računi/gesla/serverId/SMTP/FCM ter originalni cron so ohranjeni. Android **1.3.0 (15)** je aktiven za **domači (15)** od 10. oktobra ob 20:07. Nova podpisana Mac 1.3.0 (15) je odprta, račun takndev in Doma sta ohranjena. Stara Doma politika se ni samodejno razširila: lastnik mora pregledati in potrditi prehod v Nastavitvah prostora. Skupno fizično urejanje še sledi. [Izdajni dokazi](docs/release/SPACE_SHARING_RELEASE.md) imajo prednost pred prejšnjimi stanji izvora/gostovanja spodaj. Produkcija, javna izdaja in iOS niso spremenjeni.

Nova izrecna odločitev 10. oktobra: [uskladitev deljenja](docs/SPACE_SHARING_ALIGNMENT.md) ima prednost pred starejšo matriko organizacije. Povabilo v celoten prostor (gospodinjstvo/organizacijo) daje dostop do skupne vsebine, financ ter vseh obstoječih in prihodnjih projektov. Povabilo samo v projekt ostane omejeno na njegov projekt, opravila, dogodke, obvestila in finance; ne ustvari članstva nadrejenega prostora. Uporabnik je dodal **»Člani bodo lahko delali vse«**: v deljenem obsegu lahko tudi urejajo/brišejo, upravljajo finance ter vabijo/upravljajo člane. Ne uvajaj novega finančnega dovoljenja ali nove vloge manager za ta tok. Osebne identitete, drugi zasebni prostori in zaščita lastništva ostanejo ločeni. Stara dovoljenja se ne razširijo tiho; nova različica politike potrebuje opisan predogled prehoda. Izvedba je lokalno preverjena: **947 Flutter PASS / 13 opt-in preskočenih**, dejanski Dart/HTTP z drugim in tretjim računom ter ponovno odprto SQLite brez strežnika PASS, **2505 PHP kontrol PASS** na treh bazah. Analiza ima 35 podedovanih info brez napak/opozoril; Android debug in web release sta uspešna. Izvor FamilyHub je **0.11.0/schema15**, gostovanje ostaja 0.10.0/schema14 in odprta Mac aplikacija ostaja prejšnja gradnja. App verzija ostane 1.2.0+14; ni nove trgovinske izdaje. Izhodiščni commit **0cdf468** je poslan na `origin/codex/email-invitations`, nova uskladitev je lokalna. Podrobnosti in meje vodi navedeni dnevnik.

Ponovitev povabila po registraciji, 10. oktober: uporabnik je drugi prazni testni račun izbrisal po standardni poti, nato prek nove pošte ustvaril drugega uporabnika in posebej sprejel povabilo. Mac potrjuje **Doma · Organizacija · Član · Deljeno** ter prvega uporabnika kot lastnika. Zanka predogleda je odpravljena s primerjavo `(serverUrl, token, accountPartition)`; lastni `serverId`/rok/ID niso sprožilec. Sprememba med busy se po zaključku obdela tudi po izgubljenem odgovoru. Uspešna odstranitev/sprejem prebere sveži `securePendingInvitationProvider.future`, ker stari `widget.pending` lahko obudi porabljeno povezavo. **33 ciljnih testov PASS**, štiri nove regresije uporabljajo resnični kontroler/providerje; ciljna analiza brez ugotovitev. Nova podpisana cleanup Mac gradnja ima preverjenih 321 vhodov. Dejanska odstranitev starega povabila ter ponovni zagon ohranita prijavo, Doma in članstvo brez starega poziva. Skupno urejanje dveh naprav še ni fizično potrjeno. Strežnik in Android izdaja ostaneta nespremenjena. [Dokazi](docs/EMAIL_INVITATIONS.md#ponovitev-po-zatikanju-po-registraciji--10-oktober).

Stanje sinhronizacije, 10. oktober: uporabnik je zahteval kompakten oblak ob naslovih na vseh obstoječih prikazih sinhronizacije. Ne vračaj raztezajoče statusne vrstice/kartice; prikaz ima stalnih 88 × 48 logičnih točk in rezervirano mesto za osveževanje. Dotik odpre sprotne podrobnosti ter ustrezna dejanja. Zeleno stanje zahteva dejanski uspeh celotnega postopka brez čakajočega/blokiranega dela ali konfliktov; časi so vezani na trenutno sejo in identiteto, po zagonu neznani do novega preverjanja. Pozni odgovor starega računa ne sme prenesti uspeha ali napake v novega. Povezana plačila upoštevajo tudi lastne števce in nepopolnost. **921 Flutter PASS / 12 opt-in preskočenih**, analiza brez napak/opozoril (35 podedovanih info); mobilna/namizna geometrija in sintetični widget posnetki so preverjeni. Ni nove izdaje ali spremembe strežnika. [Izvedba in meje](docs/SYNC_STATUS_INDICATOR.md).

Fizični preizkus povabila 10. oktobra je potrdil prejem e-pošte in odpiranje Mac aplikacije, razkril pa `CircularDependencyError`: kontroler je invalidiral projekcijo povabila, ki je odvisna od njega. Popravek uporablja neodvisen `pendingInvitationRevisionProvider`; ne vračaj neposredne invalidacije `securePendingInvitationProvider` iz `CollaborationController`. Regresije uporabljajo resnični kontroler in opazovano projekcijo, saj podvojen testni kontroler napake ni zaznal. Isti resnični predogled na Macu je po popravku uspešen. Registracija in izrecni sprejem z drugim uporabnikom še sledita; pri email2 mora gumb za ustvarjanje računa odražati ta ločena koraka. [Dokazi](docs/EMAIL_INVITATIONS.md#fizični-preizkus-predogleda--10-oktober).

Povabila po e-pošti, 10. oktober: potrjeni tok je naslov → poštna povezava → registracija/prijava v aplikaciji → izrecni sprejem → pravi prostor. Nova registracija po invitation2 ne dodeli članstva. Izvor in ločeni testni `jivie-test.triparna.si` uporabljata **FamilyHub 0.10.0/schema14**, po preverjeni dejanski obnovi 84 tabel, 169 vrstic in 583 zasebnih datotek v izolirani MariaDB 10.11.19. Računi, gesla, identiteta in konfiguracija so ohranjeni; produkcija je nespremenjena. **885 Flutter PASS / 12 opt-in preskočenih**, ločen dejanski Dart/TLS/SMTP PASS, 762 ciljnih PHP kontrol na treh bazah, 70 PHP lint, 10 paketnih testov ter 32 + 21 kontrol nadgradnje PASS. Analiza nima napak/opozoril, ostane 35 podedovanih info. Android debug in podpisana macOS arm64 gradnja sta uspešni; 318 zamrznjenih vhodnih datotek se ujema. Nova Jivie je odprta na Macu, fizični preizkus še sledi. Različica aplikacije ostane 1.2.0 (14); Play gradnja še nima novega e-poštnega obrazca. Ta korak ne vključuje commita, pusha ali nove izdaje. [Izvedba in meje](docs/EMAIL_INVITATIONS.md) imajo prednost pred starejšim opisom povabil. Varna hramba in koordinator povezav morata uporabljati isto zaporedno vrsto; pozni odgovor starega povabila ne sme izbrisati novega.

Izvedba novega modela prostorov, 9. oktober: izvor uporablja lokalno schema8, vsebino šifrirane kopije4 (bere1–3), FamilyHub0.9.0/schema13 in record4 za gospodinjske vrtove. Kanonični finančni API ostaja finance2; finance3 je ločena dopolnilna evidenca povezanih plačil, oglaševana z `linkedPaymentContractVersions`. Podpora povezanim plačilom ne spreminja teles ali identifikatorjev starih čakajočih operacij. Politika organizacije2 daje članom projektno finančno branje in vodjem pregled vseh projektov; stara politika1 se razširi šele po lastnikovem predogledu dodatnih prejemnikov. Izbris računa uporablja politiko3 v aplikaciji in spletnem obrazcu; ohranjena skupna finančna dejstva ter zasebne odstranitve so navedene v predogledu. [Izvedbeni dnevnik](docs/SPACES_UPGRADE_IMPLEMENTATION.md) je vir dejanskih testov in preostalih omejitev. Po naslednjem uporabnikovem naročilu je ločeni testni jivie-test.triparna.si nadgrajen na FamilyHub0.9.0/schema13; pred migracijo je dejanska kopija obnovljena v izolirani MariaDB10.11.19 (79 tabel,181 vrstic,215 zasebnih datotek). Računi/serverId/SMTP/FCM so ohranjeni, podatki niso ponastavljeni. Produkcija ostane nespremenjena; [dokazi gostovanja](docs/server/CPANEL_SETUP.md#14-nadgradnja-prostorov-9-oktobra--familyhub-090--schema13).

Zaključno preverjanje prostorov: **856 Flutter PASS / 11 opt-in HTTP preskočenih**, ločen dejanski Dart/HTTP preizkus z drugim odjemalcem in ponovnim odprtjem datoteke SQLite brez strežnika PASS. **1554 PHP kontrol PASS** na SQLite/MySQL/MariaDB, 66 PHP lint in 10 paketnih testov PASS. Analiza nima napak/opozoril, ostane35 podedovanih info starega odjemalca. Android debug in web release gradnji sta uspeli. Po naslednjem izrecnem naročilu je pripravljena in aktivno objavljena interna Android **1.2.0 (14)** za domači (15), 9. oktobra ob 20:23. Podpisani AAB, 18 izdajnih testov, source checker, manifest, 16 KiB in Firebase so preverjeni; 317 zamrznjenih vhodnih datotek se ujema. [Izdajni dokazi](docs/release/NOTIFICATION_RELEASE_RUN.md#prostori-in-povezane-finance--aktivna-12014). Fizični preizkus dveh naprav, nova iOS gradnja in javna izdaja še sledijo. Samo različica aplikacije in njeni metapodatki so zvišani; platformna konfiguracija, SDK in zaklenjene odvisnosti so nespremenjeni. Funkcionalne meje so v izvedbenem dnevniku, ne sklepaj o živi različici iz izvorne kode.

Dodatna izrecna zahteva 9. oktobra: izguba ali trajna nedosegljivost strežnika ne sme izbrisati ali zakleniti lokalno ustvarjenih oziroma upravičeno prenesenih podatkov in priponk, niti po ponovnem zagonu ali poteku seje. Načrt mora zagotoviti lokalno delo, kopijo/obnovo brez starega strežnika in varen postopek ponovne povezave; nedosegljivosti ne enači s potrjenim preklicem članstva. Novo jedro ohrani prenesene zapise in delo po poteku seje; zaznana druga identiteta strežnika blokira nov promet, ne izbriše lokalne vsebine. Samostojna obnova ustvari nove lokalne ID-je in ohrani izvirni arhiv/operacije. Finančni prenosi in povezave plačil se pri tej pretvorbi še ne aktivirajo: označi nepopoln finančni pregled, izvirnike pa ohrani v šifriranem arhivu. Skupne priponke še nimajo dokončane poti; URL ni lokalna datoteka. Dokaze in natančne meje vodi [izvedba prostorov](docs/SPACES_UPGRADE_IMPLEMENTATION.md).

Najnovejša potrjena smer, 9. oktober 2026: [načrt naslednje nadgradnje prostorov in financ](docs/SPACES_NEXT_UPGRADE_PLAN.md). Osebno, gospodinjstvo in organizacija so vrste prostorov; lokalnost/sinhronizacija je stanje istih prostorov. Za organizacijske projekte velja nova izrecna odločitev: sprejeti član projekta vidi vse finance tega projekta, skupina vodij organizacije pa vse njene projekte in njihove finance, tudi prihodnje. Pravice urejanja ostanejo ločene, zasebne finance drugih prostorov se s tem ne razkrijejo. Ta odločitev ima prednost pred starejšim predlogom ločenega dovoljenja za branje organizacijskih projektnih financ. Načrt je po zadnjem naročilu izveden v izvoru; javna/živa sprememba ima ločeno dokazilo. Meni sledi vrsti prostora, Dom je odstranjen, Načrti se imenujejo Opravila; oznaka domačega projekta se ohrani. Vsi ni zapisovalni cilj. Stari vrtovi/nakupi ostanejo dostopni do izrecne dodelitve gospodinjstvu.

Aplikacijo razvijamo v osrednje orodje za osebno in družinsko organizacijo: prosti čas, opravila, domače projekte, nabavo in finance. Uporabnik naj iz aplikacije upravlja tudi svoj račun in deljenje projektov.

Uporabnik je zahteval zasnovo local-first: osnovna osebna uporaba mora delovati brez strežnika, tudi za ustvarjanje in urejanje podatkov. Izvedbo gradimo po [načrtu prenove](docs/RENOVATION_PLAN.md). Lokalni osebni način je osnova; izbirna sinhronizacija, sodelovanje in strežniška obvestila imajo ločena merila dokončanosti.

Repozitorij vsebuje obstoječi Flutter odjemalec za Kanboard; prenova dodaja lokalni organizator in strežniški vtičnik. Dejanski napredek, preverjene funkcije in odprte omejitve vodi načrt prenove. Predlogov, vmesnih gradnikov in testnih prototipov ne predstavljaj kot dokončanih uporabniških tokov.

Uporabnik je 4. oktobra 2026 potrdil mobilno oblikovno smer, vzporedno namizno izvedbo in začetek gradnje. Zahteva podagente `gpt-6.1-sol` z razmišljanjem `high`; glavni agent razdeljuje delo, usklajuje pogodbe, vodi dokumentacijo in preverja rezultate. Podagenti naj imajo jasno lastništvo datotek in se neposredno uskladijo o skupnih vmesnikih. Spremembe ene naloge ne smejo prepisati dela druge.

Zadnja usmeritev istega dne ima prednost: uporabnik je izrecno pojasnil, da je z začetkom gradnje zadovoljen in želi graditi naprej. Pregled stare kode in dosedanjih sprememb je podlaga za boljše odločitve, ne ustavitev razvoja. Ohranitev starega vedenja in lokalnih podatkov aplikacije ni pogoj; bistveno je iz strežnika zajeti vse obstoječe podatke v preverjen lokalni arhiv z brskalnikom. Staro aplikacijo in projekte lahko nato upokojimo, ne da bi vse preselili v novo domeno. Obstoječi projekti so lahko izhodišče zahtev ali izbirnega prenosa. Finance potrebujejo ponovno zasnovo. Dosedanja lokalna osnova in FamilyHub sta razvojna gradnika, ne zavezujoča končna arhitektura. Dovoljenje za nadaljnjo gradnjo in zajem arhiva ni dovoljenje za izbris produkcijskih podatkov; lokalnih podatkov ne briši brez izvedbene potrebe.

Potrjen videz: nevtralna svetla/temna tema, grafitno besedilo, zadržan moder poudarek; bež in žajbljevo zelena nista potrjena smer. Prvotni telefon je uporabljal spodnje zavihke Danes, Načrti, Nakupi, Več. Po uporabnikovem pregledu 8. oktobra je izrecno naročen levi zložljivi meni za telefone; nova izvedba pod 600 px neposredno odpre vsa področja. Tablična širina 600–899 px ohrani spodnje zavihke, namizje od 900 px stranski meni. Po uporabnikovem posnetku istega dne telefonska glava vsebuje ikono, izbor prostora in zvonček, naziv Jivie ostane v meniju; dodatna vrstica izbire in ločeni dodajalni gumb sta odstranjena. Spustni seznam vsebuje + Nov prostor z izrecno vrsto in imenom; brez računa odpre povezavo. Dokaze in stanje izdaje vodi `docs/UPGRADE_IMPLEMENTATION.md`. Na začetku pokaži uporabnikove resnične podatke ali uporabna prazna stanja, nikoli vzorčnih družinskih članov, dogodkov ali finančnih zneskov. Prejšnje delovno ime »Vsakdan« je 7. oktobra 2026 nadomestilo potrjeno ime Jivie.

Kompaktna glava po uporabnikovem posnetku je preverjena s 565 Flutter PASS in analizo brez napak/opozoril (37 obstoječih info). Funkcionalni commit/push `3d504c4`, izrecna izdajna priprava `1121407`; Android **1.1.2 (5)** je aktiven na istem internem kanalu za domači (15), dokaz v `build/qa/jivie-compact-header/play-internal-1.1.2-5-active.jpg`. Server/schema/SDK/dependency lock so nespremenjeni, novi fizični prikaz čaka uporabnikov preizkus.

Uporabnik je 7. oktobra 2026 izbral **Jivie**, izgovorjeno **dživi**, in naročil pripravo nove iOS/Android izdaje ter ikone: življenje kot abstrakten preplet zemlje, vode in zraka. Aplikacija je brezplačna; prodaja upravljanega gostovanja je poznejša faza, brez sedanje naročnine ali plačilnega toka. Glavni agent vodi oblikovanje, integracijo in pregled; kodo pripravljajo podagenti `gpt-6.1-sol` / `high`. Zadnja izrecna uporabnikova korekcija istega dne določa novi Android/iOS ID `si.triparna.jivie` (nadomesti prejšnji razvojni `com.takndev.jivie`); pripravljamo ta ločeni ID in začetno različico `1.0.0+1`. Registracija identifikatorjev v trgovinah, izbira podpisne ekipe, podpis in objava imajo ločene dokaze. Stari Kanban Connect (`com.takndev.kanbanconnect`) ostane ločena aplikacija. Namiznih identitet, imen baz, protokolov in formata `.vsakdan` ne menjaj zgolj zaradi znamke; podatkovna združljivost ostane ohranjena. Nova povabila uporabljajo `jivie://invite`, stara `vsakdan://invite` ostanejo berljiva. Podrobnosti vodi [priprava izdaje](docs/release/README.md).

Google Play račun je organizacijski. Zahteva 12 preizkuševalcev/14 dni je vidna pri stari aplikaciji, ki jo je uporabnik prenesel iz osebnega računa; ne predstavljaj je kot ugotovljeno zahtevo nove aplikacije. Ime Jivie je uporabnikova odločitev, ne dokaz preverjene znamke ali domene. Pri prvem pregledu obstaja podobno poimenovana zdravstvena aplikacija Jivi; začetno spletno iskanje ni preverjanje pravic do imena.

Uporabnik je istega dne potrdil izdajatelja **TriparNA (triparna.si)** in sporočil nakup domene **jivie.app**. Predstavitvena stran je statičen paket za njegov cPanel; priprava ZIP ni dovoljenje za objavo ali poseg v gostovanje. V tej fazi ni upravljanega gostovanja, naročnin ali plačil. Vtičnik FamilyHub pripravimo za ločen javni repozitorij pod MIT, z ohranjenimi tujimi obvestili; to ne določa licence celotnega mobilnega repozitorija. Zahtevan je kratek prvi uporabniški vodič, brez vzorčnih podatkov ali samodejne privolitve v sinhronizacijo. Modul **Vrt** je uporabnik pozneje istega dne naročil v izdelavo: več poimenovanih vrtov, zapiski in ročno risanje razporeditve, lokalna hramba ter kopija/obnova. Prva izvedba ostane lokalna in se ne prenaša samodejno v zasebni ali skupni strežniški prostor. Prva izvedba in 76 podatkovnih ter 48 UI/regresijskih testov so preverjeni; dokaze in meje vodi `docs/GARDEN.md`. Uporabnik je tudi izrecno dovolil ustvarjanje novih evidenc aplikacije in testnih izdaj v obeh trgovinah; ob težavi s prijavo se pri zadevni trgovini ustavimo in mu sporočimo. Javna produkcijska izdaja ni predmet tega dovoljenja.

Nadaljevanje 8. oktobra: oddaljeni razporejeni opomniki in prenovljen Vrt so izdelani ter lokalno preverjeni. 636 Flutter PASS/9 opt-in HTTP preskočenih, ločeno 2 dejanska HTTP testa; analiza 37 obstoječih info brez napak/opozoril. Vrt uporablja notranji format2 s starim bralnim vhodom; zunanja lokalna schema6/JSON4/prenosna3 in strežnik ostanejo isti. Grede imajo trajne ID-je, letne sezone in zasaditve; primerjava družin je informativna. Android **1.1.3 (6)** je aktivno objavljen na istem internem kanalu za domači (15), 8. oktobra ob22:04. Funkcionalni commit/push `10a9e03`, izrecna izdajna priprava `920a6b4`; podpisana AAB in web release gradnja sta preverjeni. Dokaze in še čakajoči fizični preizkus vodita `docs/REMOTE_REMINDERS.md` in `docs/GARDEN.md`. Uporabnik je izrecno naročil commit/push, merge na privzeti `main` ter novo interno Android izdajo; javna objava ni dovoljena s tem korakom.

Nadaljevanje 9. oktobra: po uporabnikovem posnetku sta izdelana popravek praznega centra ob označenem zvončku in izbirni pogled **Vsi**. Center in oznaka imata skupno projekcijo upravičenih obvestil; dostavljen oddaljeni opomnik ne potrebuje lokalnega alarma. Vsi združi aktivni osebni prostor ter dovoljene aktivne skupne prostore istega računa, ohrani izvor zapisa in ločene finančne pravice/valute ter ne podvoji zasebne sinhronizirane kopije. Izbira je lokalna nastavitev po računu; dodajanje zahteva dejanski prostor. Preverjeno: **677 Flutter PASS/9 opt-in HTTP preskočenih**, analiza brez napak/opozoril (37 obstoječih info), web release in Android debug gradnja. Funkcionalno preverjanje je potekalo pri **1.1.3+6**; shema/strežnik/SDK/odvisnosti so nespremenjeni. Uporabnik je nato izrecno naročil commit/push in novo Android interno izdajo: funkcionalni commit `8c33716`, izdajna priprava `c6e4e95` na `codex/all-spaces-inbox`. Android **1.1.4 (7)** je aktivno objavljen za domači (15), 9. oktobra ob 06:21; podpis, 16 KiB knjižnice in Firebase so preverjeni. Dokaze in čakajoči fizični preizkus vodi `docs/ALL_SPACES_AND_INBOX.md`.

## Način dela

Uporabnik je 9. oktobra zahteval, da so člani, povabila in njihovo upravljanje zbrani v **Nastavitvah prostora**, ne kot stalni gumbi na delovnih zaslonih Danes, Načrti, Finance, Nakupi itd. Naziv izbranega prostora prikazuje zgornji izbor; na organizacijskem delovnem zaslonu ga ne podvajaj. Razlaga članstva sodi v Začetek uporabe. Dodajanje projekta v organizacijo naj bo kontekstno ob projektih. Pri Vsi/lokalnem načinu nastavitve zahtevajo izrecno izbiro skupnega prostora, nikoli tiho prvega na seznamu. Dejanske dokaze izvedbe in izdaje vodi `docs/UPGRADE_IMPLEMENTATION.md`.

Nadaljevanje 9. oktobra po Android preizkusu: sistemski Nazaj vrača področja/podglede, najprej zapre dialog/meni; začetni zaslon Android telefona zahteva drugi pritisk za izhod v dveh sekundah. Zgodovina ne preživi menjave računa, vračanje Vsi → vir → Vsi preverja identiteto in generacijo navigacije. Že vidni taski v Vsi uporabljajo lokalni dialog ter omejeno osvežitev prostora v ozadju, brez celotnega sync računa; finančne tarče in zunanja obvestila ohranijo prejšnje preverjanje. Lokalni editor uporablja naložene ID-je, zasebno lastništvo ozki SQLite SELECT. **715 Flutter PASS / 9 opt-in HTTP preskočenih**, analiza 37 obstoječih info brez napak/opozoril, Android debug in web release uspešna. Funkcionalni commit/push `22ff222` na `codex/navigation-task-opening`; po izrecnem naročilu izdaje je pripravljena **1.1.5+8** (`0c2e332`, končni build `b04c768`). Android **1.1.5 (8)** je aktivno objavljen na istem internem kanalu za domači (15), 9. oktobra ob 07:32. Podpis, manifest/callback, 16 KiB in Firebase so preverjeni; fizični preizkus še sledi. Dokaze in meje vodi `docs/NAVIGATION_AND_TASK_OPENING.md`.

Dopolnitev po uporabniškem pregledu 8. oktobra izrecno odobri šest preostalih vrzeli: telefonski levi meni, finančno povezavo do opravila, uporabno oceno trajanja faz iz razpoložljivosti, začetno vidnost projekta, osebne finančne račune/filtre ter odložitev opomnikov. Izdelane so in preverjene s 544 Flutter PASS/8 opt-in HTTP preskočenimi; analiza ima 37 obstoječih info brez napak/opozoril. Odložitev je napravna nastavitev v local_meta, brez spremembe rokov ali oddaljene dostave in brez prenosa v kopijo. Strežnik/schema/paketi so nespremenjeni; funkcionalni commit/push je `cbcb29d`, izdajna priprava `e9d676f`. Android 1.1.1 (4) je aktivno objavljen na istem internem kanalu za domači (15), dokaz je v `build/qa/jivie-followup/play-internal-1.1.1-4-active.jpg`. Aktualno stanje vodi `docs/UPGRADE_IMPLEMENTATION.md`.

Nadgradnja 8. oktobra je izdelana in lokalno preverjena: organizacije z izrecnimi projektnimi članstvi, en trajni projektni koren, obnovljivo arhiviranje, osebe brez računa, faze/mejniki/koledar/časovnik, atomarni par opravilo–strošek in mesečni finančni načrt. Izvor FamilyHub je 0.7.0/schema11, record3/finance2 in deletion policy2; lokalna schema6, JSON4 in prenosna kopija3 ohranijo stare formate ter vrtove. Izvirni ID-ji/hashi starega čakajočega dela se ohranijo z verzioniranim mostom. Končni izvorni dokazi so 502 Flutter PASS in 987 PHP kontrol na treh bazah; gostovana namestitev FamilyHub 0.7.0/schema11 in aktivna Android interna izdaja 1.1.0+3 sta ločeno potrjeni v `docs/UPGRADE_IMPLEMENTATION.md`. `docs/release/OWNER_NEXT_STEPS.md` je kratek seznam za lastnika.

Prejšnji izid 8. oktobra: popravki `54f3061`, nadgradnje `e73cd1c` in izdajna priprava `b99760d` so poslani na `origin/codex/vsakdan-foundation`. Android **1.1.0 (3)** je aktiven na istem internem kanalu, izbran je samo seznam `domači` (15). Nova fizična namestitev še potrebuje uporabnikov preizkus. Testni strežnik je po izolirani obnovi 79 tabel/98 vrstic/27 zasebnih datotek nadgrajen na FamilyHub 0.7.0/schema11; identitete/gesla/config/cron ohranjeni, FCM izključen. iOS nadaljuje s svežo 1.1.0 (3) gradnjo po Xcode dostopu, ne s starim razvojnim arhivom 2. Javna produkcija in ločen javni repo vtičnika ostaneta nedotaknjena. Dokaze vodi `docs/UPGRADE_IMPLEMENTATION.md`.

Prejšnji usklajeni izdajni korak: glavni commit/push prenove s sporočilom natanko `popolna predelava aplikacije` je pred izrecnim dvigom na `1.0.1+2`. Android te verzije je na internem kanalu, popravljena iOS distribucija še ni potrjena. Zaradi dejanske Apple 90683 zavrnitve uporablja projekt podprti CocoaPods način in samo dokumentni file_picker; SDK/Dart paketi, identitete/baze ter stari artefakti ostanejo ohranjeni. Vrstni red in aktualne meje vodi `docs/release/NOTIFICATION_RELEASE_RUN.md`, odprte korake `docs/release/OWNER_ACTIONS.md`. Uporabnik je 8. oktobra izrecno dovolil začetek Android testiranja brez čakanja na iOS: obstoječi seznam `domači` s 14 člani je izbran in shranjen, Play kanal kaže `Aktivno` za 1.0.1 (2). Isti dan je na uporabnikovo zahtevo dodan še njegov razvijalski račun; seznam ima zdaj 15 članov. iOS testni dostop uredi po uspešni oddaji; naslovov ne ugibaj in ne širi upravljavskih privilegijev. Ločen javni repo vtičnika ostaja nedotaknjen. Ko je lastnik odsoten, izvedi dovoljene rutinske odločitve, obveznih pravnih/dostopnih/napravnih korakov ne obidi; zapiši jih za nadaljevanje.

- Z uporabnikom komuniciraj v slovenščini. Imena razredov, datotek in API metod naj sledijo obstoječim angleškim konvencijam.
- Pred spremembami preglej `git status` in navodila za zadevni del projekta. Ohrani uporabnikove lokalne spremembe; različice aplikacije ne zvišuj kot stranski učinek druge naloge.
- Izvedi dogovorjeni obseg. Za običajne lokalne popravke znotraj tega obsega ne uvajaj dodatnih potrditev. Raziskava gostovanja ni dovoljenje za posege v produkcijske podatke ali namestitev.
- Loči ugotovitve iz kode, rezultate dejanskih preizkusov in predloge. Ne sklepaj o različici živega strežnika iz različice, zapisane v odjemalcu.
- Ohranjaj spremembe pregledne in povezane z nalogo. Izogibaj se hkratnemu prepisovanju aplikacije, menjavi ogrodij in nepovezanemu preoblikovanju kode.

## Kaj ohranjamo in kako razdeljujemo kodo

- O ponovni uporabi povezave s Kanboardom, modelov in finančnih izračunov odloči po pregledu njihove pravilnosti in novega namena. Lokalizacija in čisti izračuni so kandidati za ponovno uporabo, ne obveznost ohranitve starega podatkovnega modela. Nadomestitev posameznega dela utemelji s konkretno omejitvijo.
- Flutter zasloni naj skrbijo predvsem za prikaz in interakcije. Nalaganje, zapisovanje, preverjanje podatkov in poslovna pravila postopoma prestavljaj v ločene, preizkusljive enote.
- Uporabljaj obstoječi Riverpod in GoRouter, dokler ni dogovorjen razlog za spremembo. Nove domenske logike ne dodajaj v že velike datoteke zaslonov.
- Strežniške pogodbe in pretvorbe podatkov sodijo v podatkovno plast, ne v gradnjo widgetov. Finančni izračuni naj ostanejo neodvisni od UI in omrežja.
- Uporabniška besedila dodajaj v `lib/l10n/app_sl.arb` in `lib/l10n/app_en.arb`. Datoteke `app_localizations*.dart` generiraj z `flutter gen-l10n`; ne urejaj jih ročno.
- Platformno kodo izoliraj. Prisotnost mape za platformo ne dokazuje, da aplikacija na njej deluje. Pri spremembah UI preveri dogovorjene mobilne in namizne širine.

## Strežnik in Kanboardovi vtičniki

Uporabnik je 7. oktobra 2026 izrecno dovolil neposredno nastavitev na prijavljenem cPanel gostovanju, vključno z novo testno poddomeno, svežim Kanboardom in nastavitvami self-hosted možnosti. Prvi poseg uporablja ločeno `jivie-test.triparna.si` z lastno bazo, brez prenosa starih podatkov. To ni dovoljenje za izbris obstoječih produkcijskih podatkov. Dejanske namestitvene dokaze vodi `docs/server/CPANEL_SETUP.md`.

Trenutno gostovanje je cPanel. Pregled 4. oktobra 2026 je pokazal Kanboard 1.2.54 v evidenci Softaculous, PHP 8.4 v nastavitvah računa, prazno mapo `plugins`, cron z možnostjo minutnega intervala in spletni terminal z odprtim pozivom lupine. Oddaljeni SSH, dejanska baza in SMTP niso preverjeni. PHP nastavitve računa onemogočajo `mail()` in izvajanje sistemskih procesov. Podrobnosti in meje tega pregleda so v README. Izolirani razvojni okolji Docker s Kanboardom 1.2.54, SQLite oziroma MySQL ter vtičnikom FamilyHub sta v `server/`; navodila v `docs/server/README.md`.

Poznejši dejanski zajem varnostne kopije istega dne je potrdil `DB_DRIVER=mysql`, datoteke v `data/files` in prazno mapo vtičnikov. Glava izvoza poroča podatkovni strežnik 10.11.19 in PHP 8.4.25. Kopija baze je bila uspešno obnovljena v omrežno izoliranem lokalnem MySQL 8.4.11; to dokazuje obnovo kopije, ne enakega pogona/različice kot na gostovanju. Zasebne varnostne kopije, konfiguracije in podatkovni izvozi ostanejo zunaj repozitorija in zunaj mape, ki jo ponuja arhivski brskalnik.

- Kot izhodišče preverjaj razširitev prek vtičnikov in obstoječih Kanboardovih modelov. Jedra ne spreminjaj brez konkretno dokazane potrebe in dogovorjene smeri.
- Kanboard obravnavaj kot kandidata za izbirno strežniško sodelovanje in povezavo z obstoječimi podatki. Lokalno ustvarjanje, branje in urejanje ne smejo zahtevati njegove dosegljivosti ali njegovih identifikatorjev. Nova sinhronizacija uporablja lastne tabele vtičnika. Spremembe iz Kanboardovega spletnega vmesnika zajemi le za objekte, ki jih bo izrecno dovoljeno urejati tudi tam; novih skupnih tabel trenutno ne ureja.
- Rešitev za produkcijo naj bo izvedljiva brez SSH, Dockerja na strežniku ali stalno delujočega procesa. Odvisnosti in namestitveni paket pripravi lokalno; omejitve gostovanja preveri pred izbiro mehanizma.
- Nove podatkovne module umesti v lastne tabele z migracijami za dejansko podprte baze. Ne razširjaj shranjevanja kompleksnih skupnih podatkov v razrezane projektne metapodatke.
- Določi različico pogodbe API in način preverjanja zmožnosti vtičnika. Stara aplikacija in nov strežnik ter obratno morata imeti opredeljeno vedenje.
- Za vsako novo metodo preveri identiteto, vlogo in dostop do konkretnega objekta na strežniku. Kanboardov spletni ACL in API ACL sta ločena; registracija metode sama po sebi ne zagotovi pravilnih pravic.
- Stara razvojna povabila za Kanboardove projekte in novi Native API sta v namestitvenem paketu privzeto izključena z ločenima nastavitvama. Novi obsegi, članstva in zapisi so v lastnih tabelah FamilyHub; ne vključujejo starih projektov ali finančnih metapodatkov. Starih povabil ne vključuj za resnične projekte, dokler zasebnost njihovih finančnih metapodatkov ni urejena.
- Testno okolje naj posnema potrjene različice in bazo gostovanja. Za migracije predvidi varnostno kopijo, preverjanje uvoza in postopek povrnitve. Obstoječih zapisov ne briši pred uspešno preverjenim prenosom.

## Računi, gospodinjstva in deljenje

- Uporabnik je 10. oktobra 2026 izrecno popravil tok povabil: pošiljatelj vnese **e-poštni naslov**, strežnik pošlje povabilo, novi uporabnik si v aplikaciji izbere uporabniško ime/geslo, obstoječi se prijavi. Nato oba **ločeno sprejmeta čakajoče povabilo**, kar odpre prostor; registracija sama ne podeli članstva. Preverjaj potrjeno e-poštno identiteto, ohrani povabilo skozi registracijo/prijavo in jasno pokaži uspeh. Stara povabila na username so združljivost, ne novi glavni tok. Izvedbo in dejanske dokaze vodi [povabila po e-pošti](docs/EMAIL_INVITATIONS.md); ne predstavljaj izvedbe v teku kot že nameščene.
- Prijava obstoječega uporabnika, ustvarjanje računa in sprejem povabila so različni postopki. Cilj je, da jih uporabnik opravi v aplikaciji.
- Uporabniški izbris računa je v tej fazi namenjen samo samostojnemu gostovanju (self-hosted). Odstrani dejanski uporabniški račun Kanboarda in njegove podatke po strežniškem predogledu, ne le povezave v aplikaciji. Pravila prihodnjega upravljanega gostovanja in njegove hrambe so ločena, še nedoločena faza. Podpora izbrisu je strežniška zmožnost; odjemalčev preklop je ne more vključiti. Potrebni so svež predogled, ponovna overitev, izrecne odločitve za lastništvo/skupne strukture ter preverljiv izid po izgubljenem odgovoru. Ne briši produkcijskih uporabnikov za preizkus. Meje starega Kanboardovega spletnega vmesnika in ohranjenih urejanj tujih zapisov opiši; ne razglašaj popolnega odstranjevanja vseh kopij ali potrjene skladnosti trgovin.
- Ne vključuj globalnega Kanboardovega `jsonrpc` ključa ali skrbniškega gesla v odjemalca. Ne uvajaj samodejnega prehoda z uporabniške identitete na privilegirano identiteto.
- Nova prijavna pot je FamilyHub Native API v1: lokalno geslo in TOTP, omejevanje poskusov, preklicljive napravne seje ter časovno omejena povabila. Pogodba je v `docs/server/native-api-contract.md`. FamilyHub 0.5.0 doda prvi račun z upraviteljsko enkratno kodo, preverjanje e-pošte in obnovo gesla prek ločene šifrirane SMTP vrste; pogodba je v `docs/server/account-api-contract.md`. Na novi testni namestitvi `jivie-test.triparna.si` je 7. oktobra 2026 SMTP nastavljen in TLS/prijava preverjena. Uporabnik je 8. oktobra potrdil dejanski prejem potrditvene e-pošte in uspešno uporabo kode na Androidu; manjkajoča sporočila o uspehu registracije/preverjanja naslova so zapisana v načrtu prenove. Obnova gesla in običajna e-poštna obvestila ostajajo ločeni nepreverjeni tokovi. Stari produkcijski strežnik ostaja ločen. Zunanji prijavni ponudniki niso podprti; ne obidi njihove avtentikacije.
- Deljenje projekta ne pomeni deljenja računa. QR oziroma povezava za povabilo ne sme vsebovati trajnega gesla ali osebnega API ključa.
- Osebni prostor, gospodinjstvo in deljeni projekt so ločeni pojmi. Njihov končni podatkovni model uskladimo z uporabnikom; članstva ne enači s samodejnim dostopom do vseh modulov.
- Finance se smejo deliti v istem domu ali izrecno tako zasnovanem projektu; osebne finance niso trajna produktna omejitev. Pred finančno izvedbo določi skupni finančni obseg in pravice do branja/urejanja. Članstvo zunanjega sodelavca v projektu ne odpre zasebnih financ doma. FamilyHub 0.3.0 uporablja ločeno finance pogodbo; finančnih zapisov ne dodajaj v splošni sync2.
- Pravice do opravil in do zasebnih financ preverjaj ločeno, tudi pri izvozu, priponkah, obvestilih in AI kontekstu. Skrivanje zavihka ni nadzor dostopa.
- Preklic članstva mora ustaviti nadaljnji strežniški dostop. Preveri tudi skupinske pravice in ravnanje z že prenesenimi lokalnimi podatki.

## Podatki in zanesljivost

- Za local-first načrtuj trajno lokalno bazo in podatkovno plast, iz katere bere UI. Lokalni zapis in evidenco spremembe za vključeno sinhronizacijo shrani atomarno; izpad povezave ali ponovni zagon ne smeta izgubiti čakajočih sprememb. Predpomnilnik prenesenih odgovorov te zahteve ne izpolni.
- Prvotna osebna shramba Hive ostane ohranjen vir selitve v per-record SQLite (lokalna schema 4). Selitev shrani vse zapise in oznako uspeha atomarno; poškodovanega ali novejšega formata ne ponastavljaj. Osebna projekcija ima omejitev 10 MiB/50.000 zapisov. Revizijo preverjaj skupaj z identiteto prostora; testi dveh naprav niso dokaz usklajenega prikaza v več procesih iste namestitve.
- Vrt uporablja lokalno schema 5 in `device_gardens`, brez računa/sinhronizacije. JSON v3 in prenosna kopija v2 vključujeta vrtove; stare kopije jih ohranijo. Trajne revizijske meje po izbrisu preprečujejo ponovno veljavnost starega urejevalnika po obnovi istega ID-ja. Obseg in dokazi so v `docs/GARDEN.md`.
- Nadaljevanje 5. oktobra 2026 zajema prvi vstop, izbirno zasebno sinhronizacijo ter šifrirane kopije/obnovo; Google Play Console je odložen. Izvedbo in aktualne dokaze vodi `docs/PERSONAL_SYNC_AND_RECOVERY.md`. Osebni strežniški prostor je izključno lastnikov, prijava ne pomeni soglasja za prenos podatkov. Tudi nadaljnji lokalni zapisi po odjavi ali obnovi potrebujejo izrecen prenos. Osebne finance uporabljajo `personalFinanceEntry` v ločeni finančni pogodbi, ne splošnega sync2.
- Osebni in skupni podatki uporabljajo skupno SQLite/Drift povezavo z ločenimi prostori ter transakcijami nad zapisi, odhodnimi operacijami, konflikti in kazalci. Odpiranje baze ni odvisno od poverilnic. Lokalni račun loči po normaliziranem strežniku, trajnem `serverId` in `accountId`; številčni ID uporabnika ni dovolj. Zahteve in odprte urejevalnike pripni identiteti, ki jih je začela, ter zavrni pozne odgovore/zapise po menjavi. Spletna shramba ne sme tiho pasti na pomnilnik ali nekoordiniran IndexedDB. Kopija v prostor drugih članov se deli samo izrecno, z novimi ID-ji in brez financ.
- Prenosne kopije `.vsakdan` uporabljajo overjeno šifriranje in omejeno izpeljavo ključa. Ne vsebujejo sej ali skrivnosti dostave in ne potrjujejo pravic. Obnovljeno skupno/zasebno strežniško delo ostane šifrirano v območju za obnovo, nadaljevanje pa potrebuje isto identiteto, sveže pravice in izrecno dovoljenje. Ohrani izvirne ID-je nespremenljivih operacij in lokalne preslikave; zgodovinskega `conflict.remote` ne postavi nad sveži kanonični zapis. SQL podatke in dnevnik nastavitev obnovi atomarno, SharedPreferences nato ponovljivo. Dodatno šifriranje aktivne baze s tem ni rešeno.
- Identiteta lokalnega zapisa mora nastati brez strežnika; povezavo s Kanboardovim ID vodi ločeno. Sinhronizacija potrebuje pravila za sočasne spremembe, izbrise in ponavljanje zahtev. Pri spornih finančnih spremembah ne uporabljaj tihega prepisovanja zadnje različice.
- Poverilnice in API ključe hrani v varni shrambi. Ne uvajaj rezervnega shranjevanja skrivnosti v `SharedPreferences`; obstoječa problematična mesta so opisana v README.
- Za produkcijske povezave uporabljaj HTTPS. Avtentikacijskih podatkov ne posreduj na drug izvor ali na HTTP ob preusmeritvi.
- V dnevnike ne zapisuj gesel, žetonov, QR vsebine, zasebnih finančnih podatkov ali teles uporabniških zahtev in odgovorov.
- Lokalno shrambo, vključno s predpomnilnikom in AI pogovori, loči po lokalnem profilu oziroma strežniku in uporabniku; pri novih prostorih tudi po ustreznem obsegu. Odjava in menjava računa morata imeti določeno čiščenje, brez tihega izbrisa osebnih lokalnih ali še neusklajenih podatkov.
- Predvidi izvoz, varnostno kopiranje in obnovo lokalnih podatkov brez odvisnosti od strežnika. Sinhronizacija sama ni varnostna kopija. Določi varovanje lokalne baze in priponk ter razpoložljivost priponk brez povezave.
- Arhiv starega sistema loči od uvoza v novi organizator. Ohrani izvirne izvožene zapise, nepoznana polja, metapodatke, povezave in priponke; model `fromJson/toJson` ni dokaz brezizgubnega izvoza. Arhivski brskalnik mora delovati brez starega strežnika. Nepopoln izvoz mora ostati označen kot nepopoln; upokojitev je mogoča šele po preverjenem zajemu, obnovi in dogovorjenem končnem preklopu.
- Preklica dostopa ni mogoče takoj uveljaviti na nepovezani napravi ali z njim zagotoviti izbrisa že pridobljene kopije. Ob ponovni povezavi preveri pravice; zavrnjenih sprememb ne izgubi tiho in jih ne pošiljaj pod drugo identiteto.
- Finančne zneske obravnavaj v najmanjših denarnih enotah skupaj z valuto. Različnih valut ne seštevaj brez izrecnega pravila pretvorbe.
- Potrjena finančna zasnova loči plačnika/prejemnika, finančni račun in avtorja vnosa. Skupna tabela omogoči pregled po članu/računu in sled sprememb. Prenos med računi ni nov prihodek ali strošek v skupnem seštevku; osebna vsebina se ne deli samodejno.
- Pri skupnem urejanju uporabljaj posamezne zapise, strežniško preverjanje revizije in jasno obravnavo konflikta. Ponovitev zahteve ne sme podvojiti stroška, povabila ali drugega pomembnega zapisa.
- Obvestila in opomniki v aplikaciji so izrecna obvezna zahteva uporabnika. Finančna prenova jih ne sme odložiti na nedoločen čas. Loči »dodano opravilo v skupnem prostoru« od »dodeljeno tebi«: tudi nedodeljeni člani dobijo obvestila o skupnem dogajanju, osebno naslovljeni prejemnik pa jasno oznako. Nakupovalni dodatki/seznami so vidni in se lahko združijo; posamezni artikli privzeto ne pošiljajo e-pošte. Prebrano obvestilo ne pomeni zaključenega opravila ali plačanega računa. Podrobnosti vodi `docs/RENOVATION_PLAN.md`.
- Center obvestil in telefonska obvestila naj odprejo konkretni zapis oziroma nabor zapisov iz združenega obvestila v pravem računu in prostoru, z novim preverjanjem pravic. Isti dogodek istemu prejemniku ne ustvari podvojenega splošnega in osebnega opozorila. Dnevni pregled gospodinjstva in projektna časovnica vključita izvajalce ter termine samo za skupno vidno vsebino; izvedbo in dokaze dodelitev, skupnega dneva ter časovnice vodi `docs/FAMILY_UPGRADE.md`.
- Lokalna finančna politika ima revizijo in generacijo dostopa. Sprememba politike takoj razveljavi popolnost prenesene projekcije; zakasneli uspešen odgovor po znani zavrnitvi ne sme obnoviti dostopa. Audit in izvoz po čakanju ponovno preverita trenutne pravice. Čakajoče zavrnjeno delo ohrani, vendar ga ne vključi v vidne seštevke.
- Uporabnik je 5. oktobra 2026 izbral Firebase Cloud Messaging s paketom Spark. Pripravo vodi `docs/FIREBASE_PREPARATION.md`, konfiguracijo `docs/NOTIFICATION_SETUP.md`. Projekt `jivie-e928a` in obe registraciji `si.triparna.jivie` so 7. oktobra dejansko ustvarjeni; lokalna konfiguracija je vključena v gradnjo in ignorirana v Gitu. HTTP v1 API je omogočen. Strežniška FCM identiteta je 8. oktobra nameščena na testni cPanel; OAuth in FCM validacija brez dostave (HTTP 200) sta preverjeni, javni API oglašuje externalPush in pravi projekt. Uporabnik je nato potrdil prejem testnega opomnika na zaklenjenem Samsungu S25 in klik do pravega opravila. Minutni push cron je dodan; APNs še manjka. Ta preizkus ne potrjuje novega UI za ustvarjanje oddaljenih razporejenih opomnikov; njegovo izvedbo in ločeno preverjanje vodi `docs/REMOTE_REMINDERS.md`. Dokaze in povrnitev vodi `docs/server/CPANEL_SETUP.md`, razdelek 13. FCM je izbirni Android/iOS kanal, brez Firebase Auth, Firestore, Analytics ali Cloud Functions. Strežniški ključ in APNs `.p8` ostaneta zunaj odjemalca/repozitorija. Brez konfiguracije se kanal ne aktivira. Ne označi uspešne registracije pri FamilyHub ali nadomestnega transporta kot dokaz dejanske dostave.
- Push naj bo dostavni kanal za shranjeno obvestilo. Predvidi ponovne poskuse, preprečevanje podvajanja, časovne pasove in preverjanje pravic ob odprtju. Razporejanje mora delovati z dejansko razpoložljivim cronom oziroma dogovorjenim nadomestilom.
- Lokalne opomnike za podatke na napravi loči od obvestil o oddaljenih spremembah. E-pošta in oddaljena dostava potrebujeta povezavo; lokalno shranjevanje ne sme čakati nanju. Usklajevanje ne sme podvajati opomnikov ali pošiljati zastarelih obvestil za vsako vmesno spremembo.
- AI naj bo neobvezen; osnovne funkcije morajo delovati brez njega. Posreduj le podatke, do katerih ima uporabnik pravico in za katere je omogočil takšno uporabo.

## Preverjanje sprememb

- Za spremembe Dart kode formatiraj spremenjene datoteke in izvedi `flutter analyze` ter teste, ki preverjajo prizadeto vedenje. Za spremembe prevodov izvedi tudi `flutter gen-l10n`.
- Po menjavi Flutter SDK najprej uskladi odvisnosti z `flutter pub get` in preglej spremembe `pubspec.lock`. Napake zaradi starega `.dart_tool` loči od napak aplikacije; SDK ali odvisnosti ne nadgrajuj nepovezano z nalogo.
- Prednost imajo testi finančnih izračunov, pravic med različnimi uporabniki, sočasnega urejanja, migracij, odjave in prijave. En test začetnega zaslona ne potrjuje celotne aplikacije.
- Local-first preveri z zagonom brez računa in povezave, ustvarjanjem in urejanjem, ponovnim zagonom ter izvozom in obnovo. Za sinhronizacijo preveri dve napravi, sočasne spremembe, ponovljene zahteve, izbrise, konflikte in preklic pravic.
- Pri strežniških spremembah preveri tako dovoljene kot zavrnjene dostope ter združljivost z dogovorjeno različico Kanboarda. Za to uporabljaj testne račune in podatke.
- Za dokumentacijske spremembe preveri dejstva, povezave, primere ukazov in `git diff --check`; aplikacijskih testov brez razloga ne ponavljaj.
- Ob predaji povej, kaj je spremenjeno, kaj je bilo preverjeno in katere omejitve ostajajo. README posodobi, kadar se spremeni dejansko stanje ali dogovorjena smer.
