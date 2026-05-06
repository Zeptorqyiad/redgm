<?php
/** @var array $data */

?>

<div id="modal-prodCallback" class="modal-prodCallback modal modal_dialog">
    <div class="modal-prodCallback__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-prodCallback__button-close hd-view',
                icon: 'close',
                style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-prodCallback")',
                ]
            );
        ?>
        <div class="modal-prodCallback__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-prodCallback__button-close',
                    icon: 'close',
                    style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-prodCallback")',
                    ]
                );
            ?>
        </div>
        <div class="modal-prodCallback__content">
            <div class="modal-prodCallback__top">
                <h3 class="modal-prodCallback__top--title">
                    Оставить заявку
                </h3>
                <p class="modal-prodCallback__top--text">
                    Оставьте свои контактные данные и мы свяжемся с вами самостоятельно
                </p>
            </div>

            <form class="form-block__form form" method="POST" action="/form/">
                <input autocomplete="off" name="last_name" type="hidden" value="" />
                <div class="<?= $data['class_name'] ?> form-fields">
                    <?php
                    App\Layout\Components\Common\UI\FormFields\Layout::draw([
                            'id' => 'name',
                            'name' => 'name',
                            'placeholder' => 'Введите имя',
                            'type' => 'text',
                            'label' => 'Ваше имя',
                            'class' => 'form-fields__input--name',
                            'required' => true
                    ]);
                    App\Layout\Components\Common\UI\FormFields\Layout::draw([
                            'id' => 'phone',
                            'name' => 'phone',
                            'placeholder' => '+7 (000) 000-00-00',
                            'type' => 'tel',
                            'label' => 'Телефон',
                            'class' => 'form-fields__input--phone',
                            'required' => true
                    ]);
                    ?>
                </div>

                <div class="form-block__bottom">
                    <?php
                    App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                            'class_name' => 'form-block__checkbox',
                            'text' => 'Я соглашаюсь с',
                            'link' => 'политикой обработки персональных данных',
                            'path' => '/policy/',
                            'checked' => true,
                            'required' => true
                    ]); ?>

                    <button class="form-block__submit submit button-primary" type="submit">Отправить заявку</button>
                </div>
            </form>
        </div>
    </div>
</div>
