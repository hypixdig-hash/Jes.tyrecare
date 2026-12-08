<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

function reply(int $status, array $body): never
{
    http_response_code($status);
    echo json_encode($body);
    exit;
}

function reportSaveFailure(string $requestId, string $reason): void
{
    error_log("JES giveaway save unconfirmed. Request: $requestId. Reason: $reason");
    $recipient = getenv('GIVEAWAY_ALERT_EMAIL');
    if (!$recipient || !filter_var($recipient, FILTER_VALIDATE_EMAIL)) {
        return;
    }

    $siteKey = hash('sha256', __DIR__ . $recipient);
    $state = @fopen(sys_get_temp_dir() . "/jes-giveaway-alert-$siteKey.lock", 'c+');
    if ($state === false) {
        error_log('JES giveaway alert cooldown file could not be opened.');
        return;
    }

    try {
        if (!flock($state, LOCK_EX | LOCK_NB)) {
            return;
        }
        $now = time();
        if ($now - (int) stream_get_contents($state) < 600) {
            return;
        }
        if (!ftruncate($state, 0) || !rewind($state) || fwrite($state, (string) $now) === false) {
            error_log('JES giveaway alert cooldown could not be recorded.');
            return;
        }
        fflush($state);
    } finally {
        fclose($state);
    }

    $message = "Google Forms did not confirm the save. The entry may still appear in Responses.\n\n"
        . 'Time (UTC): ' . gmdate('c', $now) . "\n"
        . "Request ID: $requestId\nReason: $reason\n";
    if (!function_exists('mail') || !@mail($recipient, 'JES giveaway save could not be confirmed', $message)) {
        error_log('JES giveaway alert email could not be handed to the mail service.');
    }
}

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Allow: POST');
    reply(405, ['ok' => false]);
}

$contentType = strtolower(trim(explode(';', $_SERVER['CONTENT_TYPE'] ?? '')[0]));
if ($contentType !== 'application/json') {
    reply(415, ['ok' => false]);
}

$body = file_get_contents('php://input', false, null, 0, 8193);
$entry = $body !== false && strlen($body) <= 8192 ? json_decode($body, true) : null;
if (!is_array($entry)) {
    reply(400, ['ok' => false]);
}

$requestId = $entry['requestId'] ?? null;
$name = $entry['name'] ?? null;
$mobile = $entry['mobileNumber'] ?? null;
$remarks = $entry['remarks'] ?? null;
if (!is_string($requestId) || !preg_match('/^[0-9]{13}-[a-f0-9-]{36}$/D', $requestId)
    || !is_string($name) || trim($name) === '' || strlen($name) > 500
    || !is_string($mobile) || strlen($mobile) > 80 || strlen(preg_replace('/\D/', '', $mobile)) < 7
    || !is_string($remarks) || strlen($remarks) > 4000) {
    reply(400, ['ok' => false]);
}

$scriptUrl = getenv('GIVEAWAY_SCRIPT_URL');
$secret = getenv('GIVEAWAY_SHARED_SECRET');
if (!$scriptUrl || !preg_match('~^https://script\.google\.com/macros/s/[A-Za-z0-9_-]+/exec$~D', $scriptUrl)
    || !$secret || !function_exists('curl_init')) {
    reportSaveFailure($requestId, 'The MilesWeb endpoint is missing its Google settings or PHP cURL.');
    reply(503, ['ok' => false]);
}

$request = curl_init($scriptUrl);
curl_setopt_array($request, [
    CURLOPT_POSTFIELDS => json_encode([
        'secret' => $secret,
        'requestId' => $requestId,
        'name' => $name,
        'mobileNumber' => $mobile,
        'remarks' => $remarks,
    ]),
    CURLOPT_HTTPHEADER => ['Content-Type: application/json', 'Accept: application/json'],
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_FOLLOWLOCATION => true,
    CURLOPT_MAXREDIRS => 2,
    CURLOPT_REDIR_PROTOCOLS => CURLPROTO_HTTPS,
    CURLOPT_CONNECTTIMEOUT => 5,
    CURLOPT_TIMEOUT => 25,
]);
$response = curl_exec($request);
$curlError = curl_errno($request);
$status = curl_getinfo($request, CURLINFO_RESPONSE_CODE);
$result = is_string($response) ? json_decode($response, true) : null;
$responseId = is_array($result) ? ($result['responseId'] ?? null) : null;
if ($status !== 200 || ($result['ok'] ?? false) !== true || !is_string($responseId) || trim($responseId) === '') {
    $reason = match (true) {
        $curlError === CURLE_OPERATION_TIMEDOUT => 'The request to Google timed out.',
        $curlError !== 0 => "The connection to Google failed (cURL code $curlError).",
        $status !== 200 => "Google returned HTTP $status.",
        default => 'Apps Script returned no verified response ID.',
    };
    reportSaveFailure($requestId, $reason);
    reply(502, ['ok' => false]);
}

reply(200, ['ok' => true, 'responseId' => $responseId]);
