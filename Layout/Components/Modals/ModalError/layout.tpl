<?php
/** @var array $data */

?>

<div class="<?= $data['form'] ?> modal-error modal-response" data-modal="error">
    <div class="modal-response__content" data-modal-content="error">
        <?php
        App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
            'class_name' => 'modal-response__close',
            'close' => 'error',
            'style' => 'secondary'
        ]);
        ?>

        <h3 class="modal-response__title">Ошибка</h3>
        <p class="modal-response__text">
            Пожалуйста, повторите отправку данных</p>

        <?php
        App\Layout\Components\Common\UI\Button\Layout::draw([
            'class_name' => 'modal-response__close-agree',
            'text' => 'Хорошо',
            'style' => 'primary',
            'close' => 'error',
        ]); ?>
    </div>
    <div class="modal-response__mask" data-modal="error"></div>
</div>