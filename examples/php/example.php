<?php

declare(strict_types=1);

// b4n1-notary: seal one directory and read the Merkle root. Offline.

require __DIR__ . '/../../sdks/php/src/Notary.php';

$root = sys_get_temp_dir() . '/b4n1notary-php-' . bin2hex(random_bytes(6));
mkdir($root, 0777, true);
file_put_contents($root . '/document.txt', "b4n1-notary example\n");

$result = (new B4N1\Notary\Client())->stamp($root);
if (!$result['ok']) {
    throw new RuntimeException('stamp failed: ' . trim($result['stderr']));
}
if (!str_contains($result['stdout'], 'Merkle root:')) {
    throw new RuntimeException('no Merkle root in the answer: ' . $result['stdout']);
}

echo 'b4n1-notary ', B4N1\Notary\Client::SDK_VERSION, " stamp OK\n";
