<?php

namespace App\Layout\Components\UI\Core\Buttons\Button;

use App\Layout\LayoutBase;

class Layout extends LayoutBase
{
    public static function drawButton(
        string        $className = '',
        string        $text = '',
        string        $link = '',
        string        $icon = '',
        string        $count = '',
        string        $rightIcon = '',
        bool          $loader = false,
        ButtonStyle   $style = ButtonStyle::Primary,
        ButtonSize    $size = ButtonSize::Medium,
        ButtonTheme   $theme = ButtonTheme::Light,
        ButtonIconPos $iconPos = ButtonIconPos::Left,
        array         $attributes = []
    ): void
    {
        static::draw(compact(
                'className',
                'text',
                'link',
                'icon',
                'count',
                'rightIcon',
                'loader',
                'attributes'
            ) + [
                'style' => $style->value,
                'size' => $size->value,
                'theme' => $theme->value,
                'iconPos' => $iconPos->value
            ]
        );
    }
}