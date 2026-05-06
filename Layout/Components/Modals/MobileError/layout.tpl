<?php
/** @var array $data */

?>

<div class="mobile-response mobile-error" data-modal="error">
    <div class="mobile-response__wrap" data-modal-content="error">
        <div class="mobile-response__top">

            <?php
            App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
            App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
                'close' => 'error'
            ]);
            ?>
        </div>

        <div class="mobile-response__content-wrap">
            <div class="mobile-response__text-wrap">
                <h2 class="mobile-response__title">ошибка</h2>
                <p class="mobile-response__text">Пожалуйста, повторите отправку данных</p>
            </div>

            <?php
            App\Layout\Components\Common\UI\Button\Layout::draw([
                'style' => 'primary',
                'class_name' => 'mobile-response__agree',
                'text' => 'Хорошо',
                'close' => 'error'
            ]);
            ?>
        </div>

    </div>
</div>