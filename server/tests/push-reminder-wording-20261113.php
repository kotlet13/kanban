<?php
// Isolated signed reminder fixture and synthetic transport. No provider requests.
define('TASK_REMINDER_RECIPIENTS_FIXTURE_ONLY', true);
require __DIR__.'/crypto2-task-reminder-recipients-20261105.php';

use Kanboard\Plugin\FamilyHub\Model\NativeFcmTransport;
use Kanboard\Plugin\FamilyHub\Model\NativePushNoticeCopy;
use Kanboard\Plugin\FamilyHub\Model\NativePushPresentation;
use Kanboard\Plugin\FamilyHub\Model\NativePushReminderKind;

$fixture = json_decode(file_get_contents(__DIR__.'/fixtures/reminder-presentation-v1.json'), true, 512, JSON_THROW_ON_ERROR);
$copy = array_column($fixture['kinds'], null, 'kind');
$job = [
    'token'=>'synthetic-token', 'accountId'=>'synthetic-account', 'groupKey'=>'synthetic-group', 'inboxId'=>91,
    'language'=>'sl', 'platform'=>'android', 'displayVersion'=>2, 'sound'=>false, 'expiresAt'=>time()+100000,
];
$reference = ['type'=>'familyhub.inbox.v1', 'serverId'=>$server, 'accountId'=>$job['accountId'], 'notificationId'=>'91'];
foreach ($copy as $kind => $labels) {
    foreach (['reminder.due', 'crypto2.reminder.due'] as $eventKind) {
        foreach (['sl', 'en'] as $language) {
            $expected = ['title'=>$labels['remote'] ? $labels[$language] : $fixture['fallback'][$language], 'body'=>$fixture['body'][$language]];
            ck(NativePushNoticeCopy::presentation($eventKind, $language, $kind) === $expected, 'fixture copy '.$kind.' '.$eventKind.' '.$language);
        }
        $message = NativeFcmTransport::message($job + ['kind'=>$eventKind, 'reminderKind'=>$kind], $server);
        ck($message['data']['eventKind'] === 'reminder.due' &&
            ($message['data']['reminderKind'] ?? null) === ($labels['remote'] ? $kind : null) &&
            array_intersect_key($message['data'], $reference) === $reference, 'Android display2 finite hint '.$kind.' '.$eventKind);
    }
}
foreach ([null, false, 12, ['task'], 'task ', 'crypto2.task', 'private-amount-987'] as $invalid) {
    $message = NativeFcmTransport::message($job + ['kind'=>'crypto2.reminder.due', 'reminderKind'=>$invalid], $server);
    ck(!array_key_exists('reminderKind', $message['data']) &&
        NativePushNoticeCopy::presentation('crypto2.reminder.due', 'en', $invalid) === ['title'=>$fixture['fallback']['en'], 'body'=>$fixture['body']['en']],
        'malformed or missing hint safely omitted '.get_debug_type($invalid));
}
foreach (['crypto2.task.assigned', 'crypto2.crypto2.reminder.due', 'other'] as $eventKind) {
    $message = NativeFcmTransport::message($job + ['kind'=>$eventKind, 'reminderKind'=>'task_due'], $server);
    ck(!array_key_exists('reminderKind', $message['data']), 'other event omits reminder hint '.$eventKind);
}
foreach (['ios'=>2, 'android'=>1] as $platform => $displayVersion) {
    $presentation = NativePushNoticeCopy::presentation('crypto2.reminder.due', 'en', 'task_before_due');
    $message = NativeFcmTransport::message(array_replace($job, [
        'kind'=>'crypto2.reminder.due', 'platform'=>$platform, 'displayVersion'=>$displayVersion,
        'reminderKind'=>'task_before_due', 'presentation'=>$presentation,
    ]), $server);
    ck($message['data'] === $reference && $message['notification'] === $presentation, 'exact original four routing fields plus native presentation '.$platform);
}

// Independently count the resolver's reads and exercise source-bound metadata.
$readDb = new class('sqlite::memory:') extends PDO {
    public $reads = [];
    public function prepare(string $query, array $options = []): PDOStatement|false
    {
        $this->reads[] = $query;
        return parent::prepare($query, $options);
    }
};
$readContainer = ['db'=>new class($readDb) {
    public function __construct(private PDO $pdo) {}
    public function getConnection() { return $this->pdo; }
}];
foreach (['familyhub_crypto_reminders_v2', 'familyhub_reminders'] as $table) {
    $readDb->exec("CREATE TABLE $table (id TEXT PRIMARY KEY,revision INTEGER,scope_id TEXT,account_id TEXT,target_id TEXT,target_type TEXT,state TEXT,schedule_mode TEXT,offset_minutes INTEGER,remind_epoch INTEGER)");
}
$readDb->exec("CREATE TABLE familyhub_scopes (id TEXT, name TEXT);
    CREATE TABLE familyhub_records (scope_id TEXT, id TEXT, type TEXT, payload TEXT, deleted INTEGER);
    INSERT INTO familyhub_scopes VALUES ('test-scope', 'Family home');
    INSERT INTO familyhub_records VALUES ('test-scope', 'test-target', 'task', '{\"title\":\"Repair sink\"}', 0);");
$resolver = new NativePushReminderKind($readContainer);
$topic = new NativePushPresentation($readContainer);
$sourceId = '4ab27d2a-77ad-4c83-a3c1-6346eed8d91c';
$inbox = [
    'kind'=>'crypto2.reminder.due', 'category'=>'reminders', 'audience'=>'personal', 'scope_id'=>'test-scope',
    'target_id'=>'test-target', 'target_type'=>'task', 'recipient_account_id'=>'test-owner', 'actor_account_id'=>null,
    'event_key'=>hash('sha256', 'crypto2-reminder:'.$sourceId.':1'),
];
function expectReminderKind($resolver, $readDb, $inbox, $expected, $reads, $label)
{
    $readDb->reads = [];
    $actual = $resolver->kind($inbox);
    ck($actual === $expected && count($readDb->reads) === $reads, $label);
}

foreach (['crypto2.reminder.due'=>['familyhub_crypto_reminders_v2', 'crypto2-reminder:'], 'reminder.due'=>['familyhub_reminders', 'reminder:']] as $eventKind => [$table, $prefix]) {
    $row = array_replace($inbox, ['kind'=>$eventKind, 'event_key'=>hash('sha256', $prefix.$sourceId.':1')]);
    $write = $readDb->prepare("INSERT OR REPLACE INTO $table VALUES(?,1,'test-scope','test-owner','test-target',?,'delivered',?,?,100)");
    foreach ([
        ['task', 'absolute', null, 'task'], ['task', 'deadline', 0, 'task_due'],
        ['task', 'deadline', 60, 'task_before_due'], ['task', 'deadline', 1440, 'task_before_due'],
        ['event', 'absolute', null, 'event'], ['financeEntry', 'absolute', null, 'finance'],
        ['personalFinanceEntry', 'absolute', null, 'finance'], ['task', 'deadline', null, null],
        ['task', 'deadline', 15, null],
        ['event', 'deadline', 0, null], ['financeEntry', 'absolute', 60, null],
        ['idea', 'absolute', null, null], ['task', null, null, null],
    ] as [$targetType, $mode, $offset, $expected]) {
        $write->execute([$sourceId, $targetType, $mode, $offset]);
        expectReminderKind($resolver, $readDb, array_replace($row, ['target_type'=>$targetType]), $expected, 1,
            'one exact source read '.$eventKind.' '.$targetType.' '.($mode ?? 'missing').' '.($offset ?? 'none'));
    }
    $write->execute([$sourceId, 'task', 'deadline', 60]);
    foreach (['scope_id', 'target_id', 'target_type', 'recipient_account_id', 'event_key'] as $field) {
        $other = $field === 'event_key' ? str_repeat('a', 64) : 'unrelated';
        expectReminderKind($resolver, $readDb, array_replace($row, [$field=>$other]), null, 1, 'personal source mismatch '.$eventKind.' '.$field);
    }
    foreach (['event_key'=>'other', 'actor_account_id'=>'other', 'kind'=>'task.updated', 'category'=>'tasks', 'audience'=>'scope', 'scope_id'=>null] as $field => $other) {
        expectReminderKind($resolver, $readDb, array_replace($row, [$field=>$other]), null, 0, 'nonmatching inbox performs no metadata read '.$field);
    }
    $readDb->exec("UPDATE $table SET revision=2,schedule_mode='absolute',offset_minutes=NULL");
    expectReminderKind($resolver, $readDb, $row, null, 1, 'edited revision does not relabel old inbox '.$eventKind);
    $readDb->exec("UPDATE $table SET revision=1,state='cancelled'");
    expectReminderKind($resolver, $readDb, $row, null, 1, 'cancelled source has no hint '.$eventKind);
    $readDb->exec("DELETE FROM $table");
    expectReminderKind($resolver, $readDb, $row, null, 1, 'missing source has no hint '.$eventKind);
}

$insert = $readDb->prepare("INSERT INTO familyhub_crypto_reminders_v2 VALUES(?,1,'test-scope','test-owner','test-target','task','delivered','deadline',0,?)");
$insert->execute([$sourceId, 100]);
$shared = array_replace($inbox, ['event_key'=>'r2a:'.$sourceId.':1', 'actor_account_id'=>'test-owner', 'recipient_account_id'=>'test-peer']);
expectReminderKind($resolver, $readDb, $shared, 'task_due', 1, 'shared authorized worker row uses one exact reminder ID read');
foreach (['scope_id', 'target_id', 'actor_account_id'] as $field) {
    expectReminderKind($resolver, $readDb, array_replace($shared, [$field=>'other']), null, 1, 'shared source mismatch '.$field);
}
expectReminderKind($resolver, $readDb, array_replace($shared, ['target_type'=>'event']), null, 0, 'shared key cannot label non-task target');
expectReminderKind($resolver, $readDb, array_replace($shared, ['event_key'=>'r2a:'.$sourceId.':01']), null, 0, 'malformed shared revision avoids reads');
expectReminderKind($resolver, $readDb, array_replace($shared, ['event_key'=>'r2a:'.$sourceId.':2']), null, 1, 'shared revision mismatch has no hint');

for ($i = 1; $i <= 100; $i++) {
    $insert->execute(['newer-'.$i, 100+$i]);
}
expectReminderKind($resolver, $readDb, $inbox, null, 1, 'personal metadata beyond one bounded recent query falls back');
ck(str_contains($readDb->reads[0], 'LIMIT 100'), 'personal candidate read capped at 100 rows');
expectReminderKind($resolver, $readDb, $shared, 'task_due', 1, 'indexed shared lookup does not depend on personal candidate bound');

$readDb->reads = [];
$encrypted = $topic->topic($inbox + ['target_title'=>'private-title-987', 'target_notes'=>'private-notes-987', 'amount'=>'private-amount-987'], 'sl', 'task_due');
ck($encrypted === ['title'=>$copy['task_due']['sl'], 'body'=>$fixture['body']['sl']] && $readDb->reads === [], 'encrypted presentation uses static copy without any content query');
$plaintext = $topic->topic(array_replace($inbox, ['kind'=>'reminder.due']), 'en', 'task_due');
ck($plaintext === ['title'=>$copy['task_due']['en'].' · Repair sink', 'body'=>'Family home'], 'plaintext presentation retains existing context with the subtype title');

// Use the real due worker for new signed absolute own and shared reminders.
// The injected provider captures only assembled messages and never sends.
[$sid] = sharedScope($owner, $recipient);
$capture = new class {
    public $messages = [];
    public function send($job, $server)
    {
        $this->messages[] = NativeFcmTransport::message($job, $server);
        return ['status'=>'accepted'];
    }
};
sql("UPDATE familyhub_push_registrations SET platform='android',language='sl' WHERE device_id=?", [$recipient['device']['id']]);
$task = taskRecord($sid, $owner, [$recipient['user']['account_id']]);
putReminder($task, $owner, false);
fire($task, [$owner['user']['account_id']], 'signed absolute own reminder creates one real inbox and job');
$own = notices($task)[0];
ck(deliverNotice($own, $owner, $capture)['status'] === 'accepted' && $capture->messages[0]['notification'] === [
    'title'=>$copy['task']['en'], 'body'=>$fixture['body']['en'],
] && array_keys($capture->messages[0]['data']) === array_keys($reference), 'own iOS push uses persisted subtype and exactly four data fields');

$task = taskRecord($sid, $owner, [$recipient['user']['account_id']]);
putReminder($task, $owner);
fire($task, [$owner['user']['account_id'], $recipient['user']['account_id']], 'signed shared reminder creates each authorized inbox and job');
$peer = array_values(array_filter(notices($task), fn ($row) => $row['recipient_account_id'] === $recipient['user']['account_id']))[0];
ck(deliverNotice($peer, $recipient, $capture)['status'] === 'accepted' && $capture->messages[1]['data']['eventKind'] === 'reminder.due' &&
    $capture->messages[1]['data']['reminderKind'] === 'task' && $capture->messages[1]['data']['title'] === $copy['task']['sl'] &&
    $capture->messages[1]['data']['body'] === $fixture['body']['sl'], 'authorized peer Android push carries only the fixed absolute task hint and copy');

$task = taskRecord($sid, $owner, [$recipient['user']['account_id']]);
putReminder($task, $owner);
fire($task, [$owner['user']['account_id'], $recipient['user']['account_id']], 'separate stale peer job starts authorized');
$peer = array_values(array_filter(notices($task), fn ($row) => $row['recipient_account_id'] === $recipient['user']['account_id']))[0];
taskRecord($sid, $owner, [], 'task', $task);
ck(deliverNotice($peer, $recipient, $capture)['status'] === 'cancelled' && count($capture->messages) === 2,
    'worker rejects a stale assignee before producing any transport hint');

$task = taskRecord($sid, $owner, []);
putReminder($task, $owner, false);
fire($task, [$owner['user']['account_id']], 'separate fixture for unavailable presentation metadata');
$own = notices($task)[0];
$pdo->exec('ALTER TABLE familyhub_crypto_reminders_v2 RENAME COLUMN offset_minutes TO unavailable_offset_minutes');
ck(deliverNotice($own, $owner, $capture)['status'] === 'accepted' && $capture->messages[2]['notification'] === [
    'title'=>$fixture['fallback']['en'], 'body'=>$fixture['body']['en'],
] && array_keys($capture->messages[2]['data']) === array_keys($reference), 'optional metadata query failure still delivers a generic reminder');

echo 'PASS '.$checks.' reminder wording controls'.PHP_EOL;
