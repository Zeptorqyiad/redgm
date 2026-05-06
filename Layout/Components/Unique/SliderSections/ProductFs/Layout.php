<?php

namespace App\Layout\Components\Unique\SliderSections\ProductFs;

use App\Layout\LayoutBase;

class Layout extends LayoutBase
{
    public static function drawProductFs(
        int    $productId = 0,
        int    $variantId = 0,
        string $className = '',
        string $title = '',
        string $sku = '',
        string $price = '',
        string $oldPrice = '',
        bool   $toOrder = false,
        bool   $isNew = false,
        bool   $inStock = false,
        bool   $isSale = false,
        string $file = '',
        array  $images = [],
        array  $attributes = []
    ): void
    {
        static::draw(compact(
                'productId',
                'variantId',
                'className',
                'title',
                'sku',
                'price',
                'oldPrice',
                'toOrder',
                'isNew',
                'inStock',
                'isSale',
                'file',
                'images',
                'attributes',
            )
        );
    }
}