<?php
declare(strict_types=1);

function _crashWith(string $msg): never
{
    throw new \Exception($msg);
}
