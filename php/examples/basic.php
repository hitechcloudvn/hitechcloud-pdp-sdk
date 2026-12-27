<?php

// Example: credentials come from HITECHCLOUD_PDP_KEY.
// Run from the repository root after `composer install`: php php/examples/basic.php

declare(strict_types=1);

require __DIR__ . '/../../vendor/autoload.php';

use HiTechCloud\Pdp\PdpClient;
use HiTechCloud\Pdp\Exception\ApiError;

$client = new PdpClient();

try {
    echo 'Client ready: ', $client->transport->baseUrl, PHP_EOL;
} catch (ApiError $error) {
    fwrite(STDERR, sprintf("HTTP %d %s: %s\n", $error->status, $error->errorCode ?? '', $error->getMessage()));
    exit(1);
}
