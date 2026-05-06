<?php

namespace App\Layout\Components\UI\Core\ProductBadge;

enum ProdBadgeTypes: string
{
    case Season = 'season';
    case New = 'new';
    case Promo = 'promo';
    case Weight = 'weight';
    case Company = 'company';
    case Gift = 'gift';
}