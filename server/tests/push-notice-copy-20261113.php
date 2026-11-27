<?php
// Local PHP/SQLite controls. FCM messages are assembled in memory.
use Kanboard\Plugin\FamilyHub\Model\NativeFcmTransport;
use Kanboard\Plugin\FamilyHub\Model\NativePushNoticeCopy;
use Kanboard\Plugin\FamilyHub\Model\NativePushPresentation;
use Pimple\Container;

$loader = require '/var/www/app/vendor/autoload.php';
$loader->addPsr4('Kanboard\\Plugin\\FamilyHub\\', __DIR__.'/../plugins/FamilyHub');

$fixture = json_decode(file_get_contents(__DIR__.'/fixtures/notification-presentation-v1.json'), true, 512, JSON_THROW_ON_ERROR);
$checks = 0;
function checkNotice($ok, $label)
{
    if (!$ok) {
        throw new RuntimeException('FAIL: '.$label);
    }
    $GLOBALS['checks']++;
}

$db = new class {
    public $pdo;
    public function getConnection() { return $this->pdo; }
};
$db->pdo = new PDO('sqlite::memory:');
$container = new Container(['db'=>$db]);
$encryptedTopics = new class($container) extends NativePushPresentation {
    protected function query($sql, array $params = [])
    {
        throw new RuntimeException('Encrypted notification attempted a database query');
    }
};

$privateMarkers = [
    'scope_id'=>'private-scope-987',
    'scope_name'=>'private-scope-name-987',
    'target_id'=>'private-target-987',
    'target_type'=>'private-target-type-987',
    'actor_account_id'=>'private-actor-987',
    'target_title'=>'private-title-987',
    'target_notes'=>'private-notes-987',
    'amount'=>'private-amount-987',
    'recipient_email'=>'private-email-987@example.invalid',
];
$invitationBody = [
    'sl'=>'Povabljen član čaka na odobritev, ki bo opravljena ob naslednjem odprtju',
    'en'=>'The invited member is awaiting approval, which will be completed when you next open Jivie.',
];
$serverId = 'synthetic-server';
$job = [
    'token'=>'synthetic-token',
    'accountId'=>'synthetic-account',
    'groupKey'=>'synthetic-group',
    'inboxId'=>91,
    'language'=>'sl',
    'platform'=>'android',
    'displayVersion'=>2,
    'sound'=>true,
    'expiresAt'=>time()+100000,
];
$reference = [
    'type'=>'familyhub.inbox.v1',
    'serverId'=>$serverId,
    'accountId'=>$job['accountId'],
    'notificationId'=>'91',
];

foreach ($fixture['events'] as $event) {
    $canonical = $event['kind'];
    foreach ([$canonical, 'crypto2.'.$canonical] as $kind) {
        checkNotice(NativePushNoticeCopy::canonicalKind($kind) === $canonical, 'canonical code '.$kind);
        foreach (['sl', 'en'] as $language) {
            $expected = ['title'=>$event[$language], 'body'=>$fixture['body'][$language]];
            checkNotice(NativePushNoticeCopy::presentation($kind, $language) === $expected, 'fixed copy '.$kind.' '.$language);
        }
        $message = NativeFcmTransport::message($job + ['kind'=>$kind], $serverId);
        checkNotice(($message['data']['eventKind'] ?? null) === $canonical, 'Android display2 code '.$kind);
    }
    foreach (['sl', 'en'] as $language) {
        $kind = 'crypto2.'.$canonical;
        $presentation = $encryptedTopics->topic(['kind'=>$kind] + $privateMarkers, $language);
        $body = $canonical === 'invitation.accepted' ? $invitationBody[$language] : $fixture['body'][$language];
        checkNotice($presentation === ['title'=>$event[$language], 'body'=>$body], 'encrypted topic '.$kind.' '.$language);
        $message = NativeFcmTransport::message(array_replace($job, [
            'kind'=>$kind,
            'language'=>$language,
            'presentation'=>$presentation,
        ]) + $privateMarkers, $serverId);
        $data = $reference + [
            'displayVersion'=>'2',
            'title'=>$event[$language],
            'body'=>$body,
            'language'=>$language,
            'sound'=>'1',
            'eventKind'=>$canonical,
        ];
        checkNotice($message === ['token'=>$job['token'], 'data'=>$data, 'android'=>['ttl'=>'86400s', 'priority'=>'HIGH']], 'exact Android envelope without encrypted details '.$kind.' '.$language);
    }
}

foreach ([null, false, 12, ['task.assigned'], (object)['kind'=>'task.assigned'], '', 'Crypto2.task.assigned', ' task.assigned', 'crypto2.crypto2.task.assigned', 'crypto2.task.assigned ', "crypto2.task.assigned\0", 'crypto2.private-arbitrary-label'] as $kind) {
    $label = is_string($kind) ? json_encode($kind) : get_debug_type($kind);
    checkNotice(NativePushNoticeCopy::canonicalKind($kind) === null, 'unsupported code '.$label);
    $message = NativeFcmTransport::message($job + ['kind'=>$kind], $serverId);
    checkNotice(!array_key_exists('eventKind', $message['data']), 'omitted code '.$label);
    foreach (['sl', 'en'] as $language) {
        $fallback = ['title'=>$fixture['fallback'][$language], 'body'=>$fixture['body'][$language]];
        checkNotice(NativePushNoticeCopy::presentation($kind, $language) === $fallback, 'fixed fallback '.$label.' '.$language);
        if (!is_string($kind) || str_starts_with($kind, 'crypto2.')) {
            checkNotice($encryptedTopics->topic(['kind'=>$kind] + $privateMarkers, $language) === $fallback, 'database-free fallback '.$label.' '.$language);
        }
    }
}
checkNotice($encryptedTopics->topic($privateMarkers, 'other') === ['title'=>$fixture['fallback']['sl'], 'body'=>$fixture['body']['sl']], 'missing kind and unsupported language use Slovenian fallback');
checkNotice(!array_key_exists('eventKind', NativeFcmTransport::message($job, $serverId)['data']), 'missing Android code omitted');

$db->pdo->exec("CREATE TABLE familyhub_scopes (id TEXT, name TEXT);
    CREATE TABLE familyhub_records (scope_id TEXT, id TEXT, type TEXT, payload TEXT, deleted INTEGER);
    INSERT INTO familyhub_scopes VALUES ('legacy-scope', 'Family home');
    INSERT INTO familyhub_records VALUES ('legacy-scope', 'legacy-task', 'task', '{\"title\":\"Repair sink\",\"notes\":\"Private notes\"}', 0);");
$legacyTopic = (new NativePushPresentation($container))->topic([
    'kind'=>'task.assigned',
    'scope_id'=>'legacy-scope',
    'target_id'=>'legacy-task',
    'target_type'=>'task',
], 'en');
checkNotice($legacyTopic === ['title'=>'Task assigned to you · Repair sink', 'body'=>'Family home'], 'legacy plaintext presentation still uses its existing context');

foreach (['android'=>1, 'ios'=>2] as $platform => $displayVersion) {
    foreach ([false, true] as $sound) {
        foreach (['task.assigned'=>$legacyTopic, 'crypto2.task.assigned'=>NativePushNoticeCopy::presentation('task.assigned', 'en')] as $kind => $presentation) {
            $legacyJob = array_replace($job, [
                'platform'=>$platform,
                'displayVersion'=>$displayVersion,
                'language'=>'en',
                'sound'=>$sound,
                'kind'=>$kind,
                'expiresAt'=>time()-1,
                'presentation'=>$presentation,
            ]);
            $legacyGroup = hash('sha256', $job['accountId'].':'.$job['groupKey'].':'.$kind);
            $expected = [
                'token'=>$job['token'],
                'data'=>$reference,
                'android'=>['ttl'=>'1s', 'notification'=>[
                    'channel_id'=>$sound ? 'familyhub_push_sound_v1' : 'familyhub_push_silent_v1',
                    'tag'=>$legacyGroup,
                    'default_sound'=>$sound,
                ] + ($sound ? ['sound'=>'default'] : [])],
                'apns'=>[
                    'headers'=>[
                        'apns-push-type'=>'alert',
                        'apns-priority'=>'10',
                        'apns-expiration'=>(string)$legacyJob['expiresAt'],
                        'apns-collapse-id'=>$legacyGroup,
                    ],
                    'payload'=>['aps'=>['thread-id'=>hash('sha256', $serverId.':'.$job['accountId'])] + ($sound ? ['sound'=>'default'] : [])],
                ],
                'notification'=>$presentation,
            ];
            checkNotice(NativeFcmTransport::message($legacyJob, $serverId) === $expected, 'exact '.$platform.' OS envelope for '.$kind.' and sound '.(int)$sound);
        }
    }
}

$silent = NativeFcmTransport::message(array_replace($job, ['sound'=>false, 'expiresAt'=>time()-1, 'kind'=>'crypto2.reminder.due']), $serverId);
checkNotice($silent['data']['sound'] === '0' && $silent['android'] === ['ttl'=>'1s', 'priority'=>'HIGH'], 'silent Android display2 and minimum TTL preserved');

echo 'PASS '.$checks.' push copy and envelope controls ('.count($fixture['events']).' mapped events)'.PHP_EOL;
