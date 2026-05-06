<?php
/** @var array $data */

?>

<div class="mobile-response mobile-success" data-modal="success">
    <div class="mobile-response__wrap" data-modal-content="success">
        <div class="mobile-response__top">

            <?php
            App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
            App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
                'close' => 'success'
            ]);
            ?>
        </div>

        <div class="mobile-response__content-wrap">
            <div class="mobile-response__text-wrap">
                <h2 class="mobile-response__title">Заявка отправлена!</h2>
                <p class="mobile-response__text">Мы свяжемся с вами в течение 15 минут (в рабочее время)</p>
            </div>

            <?php
            App\Layout\Components\Common\UI\Button\Layout::draw([
                'style' => 'primary',
                'class_name' => 'mobile-response__agree',
                'text' => 'Хорошо',
                'close' => 'success'
            ]);
            ?>
        </div>

    </div>
</div>