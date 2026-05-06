<?php

namespace App\Layout\Components\UI\Core\Buttons\Button;

enum ButtonStyle: string
{
    case Primary = 'primary';
    case Secondary = 'secondary';
    case Outline = 'outline';
    case White = 'white';
    case Accent = 'accent';
    case Monochrome = 'monochrome';
    case OutlineRed = 'outred';
}