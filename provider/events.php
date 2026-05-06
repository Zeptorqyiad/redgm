<?php

return [
    \App\Core\Simflex::class => [
        \App\Extensions\Site\Events\Init::class
    ],
    \App\Extensions\Catalog\Component\Auth::class => [
        \App\Extensions\Site\Events\Auth::class
    ]
];