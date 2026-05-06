<?php

namespace App\Layout\Components\UI\Core\ProductBadge;

use App\Layout\LayoutBase;

class Layout extends LayoutBase
{
    public static function drawBadge(
        string        $className = '',
        string        $text = '',
        ProdBadgeTypes    $type = ProdBadgeTypes::Weight,
    ): void
    {
        static::draw(compact(
                'className',
                'text',
            ) + [
                'color' => $type->value,
            ]
        );
    }
}