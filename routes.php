<?php

return [
    '/news' => \Simflex\Core\Component\Stub\NewsStub::class,
    '/' => \App\Extensions\Content\Content::class,
    '/media' => \App\Extensions\Blog\Component\Blog::class,
    '/promotions' => \App\Extensions\Promotion\Component\Promotion::class,
    '/catalog' => \App\Extensions\Site\Catalog\Component\Catalog::class,
    '/form' => \App\Extensions\Form\Component\AjaxForm::class,
    '/qs' => \App\Extensions\Site\Catalog\Component\Search::class,
    '/user' => \App\Extensions\Site\Component\User::class,
    '/auth' => \App\Extensions\Site\Component\Auth::class,
];