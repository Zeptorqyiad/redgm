<?php
/** @var array $data */

?>

<div class="<?= $data['class_name'] ?> mobile-contacts">
    <h3 class="mobile-contacts__title">Связаться с нами:</h3>

    <a href="tel:{phone}" class="mobile-contacts__link">{phone}</a>
    <a href="mailto:{email}" class="mobile-contacts__link">{email}</a>

    <div class="mobile-contacts__wrap">
        <?php
        App\Layout\Components\Common\UI\Button\Layout::draw([
            'class_name' => 'mobile-contacts__callback mob-callback',
            'style' => 'light',
            'text' => 'Обратная связь',
            'modal' => 'callback'
        ]); ?>

        <?php

        App\Layout\Components\Common\UI\Button\Layout::draw([
            'class_name' => 'mobile-contacts__pricelist connection mob-pricelist',
            'style' => 'primary',
            'text' => 'Связаться',
            'modal' => 'callback',
            'type' => 'button'
        ]);

        App\Layout\Components\Common\UI\Socials\Layout::draw([
            'class_name' => 'mobile-contacts__socials mob-socials',
            'style' => 'light',
        ]);
        ?>
    </div>
</div>