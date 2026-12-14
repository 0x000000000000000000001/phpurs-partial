<?php
declare(strict_types=1);

function _unsafePartial(callable $f): mixed
{
    return $f(null);
}
