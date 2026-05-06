<?php
/** @var array $data */

?>

<div class="<?= $data['form'] ?> modal-success modal-response" data-modal="success">
    <div class="modal-response__content" data-modal-content="success">
        <?php
        App\Layout\Components\Common\UI\ButtonClose\Layout::draw([
            'class_name' => 'modal-response__close',
            'close' => 'success',
            'style' => 'secondary'
        ]);
        ?>

        <h3 class="modal-response__title">Заявка отправлена!</h3>
        <p class="modal-response__text">
            Мы свяжемся с вами в течение 15 минут (в рабочее время) </p>

        <?php
        App\Layout\Components\Common\UI\Button\Layout::draw([
            'class_name' => 'modal-response__close-agree',
            'text' => 'Хорошо',
            'style' => 'primary',
            'close' => 'success',
        ]); ?>
    </div>
    <div class="modal-response__mask" data-modal="success"></div>
</div>