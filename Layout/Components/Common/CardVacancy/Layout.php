<?php

namespace App\Layout\Components\Common\CardVacancy;

use App\Layout\LayoutBase;

class Layout extends LayoutBase
{
    public static function drawCardVacancy(
        string $className = '',
        string $linkHh = '',
        string $linkTg = '',
        string $title = '',
        string $price = '',
        array  $badges = [],
        string $text = '',
        string $address = '',
        array  $attributes = []
    ): void
    {
        static::draw(compact('className', 'linkHh', 'linkTg', 'title', 'price', 'badges', 'text', 'address', 'attributes'));
    }
}