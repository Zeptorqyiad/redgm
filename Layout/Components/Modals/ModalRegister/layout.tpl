<?php
/** @var array $data */

?>

<div id="modal-register" class="modal-register modal modal_dialog">
    <div class="modal-register__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-register__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-register")',
                ]
            );
        ?>
        <div class="modal-register__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-register__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-register")',
                    ]
                );
            ?>
        </div>
        <div class="modal-register__content">
            <form class="modal-register__form" action="" method="post">
                <div class="modal-register__top">
                    <h3 class="modal-register__top--title">РЕГИСТРАЦИЯ</h3>
                    <p class="modal-register__top--text">
                        <?php
                            App\Layout\Components\UI\Core\Link\Layout::drawLink(
                                text: 'Войдите',
                                attributes: [
                                    'onclick' => 'modalManager.open("modal-login")',
                                ]
                            );
                        ?>
                        или зарегистрируйтесь, чтобы просматривать каталог с ценами
                    </p>

                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light margin-null',
                        ]);
                    ?>
                </div>
                <div class="modal-register__inputs">
                    <?php
                        App\Layout\Components\Common\UI\FormFields\Layout::draw([
                            'id' => 'name',
                            'name' => 'name',
                            'placeholder' => 'Введите имя',
                            'type' => 'text',
                            'label' => 'Ваше имя*',
                            'class' => 'modal-register__inputs--name',
                            'required' => true
                        ]);
                    ?>
                    <div class="modal-register__phone">
                        <?php
                        App\Layout\Components\Common\UI\FormFields\Layout::draw([
                            'id' => 'phone',
                            'name' => 'phone',
                            'placeholder' => 'Телефон',
                            'type' => 'tel',
                            'label' => 'Номер телефона*',
                            'class' => 'modal-register__inputs--phone',
                            'required' => true,
                        ]);
                        ?>

                        <div class="modal-login__inputs--tooltip js--phone__tooltip hidden">
                            Не верный формат телефона
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>
                    <?php
                        App\Layout\Components\Common\UI\FormFields\Layout::draw([
                            'id' => 'email',
                            'name' => 'email',
                            'placeholder' => 'mail@example.ru',
                            'type' => 'email',
                            'label' => 'Email',
                            'class' => 'modal-register__inputs--email',
                            'required' => false
                        ]);
                    ?>
                </div>

                <div class="modal-register__bottom">
                    <?php
                        App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                            'text' => 'Я соглашаюсь на получение уведомлений ',
                            'checked' => true,
                            'required' => false
                        ]);
                    ?>
                    <div class="modal-register__policy">
                        <?php
                            App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                                'text' => 'Я соглашаюсь с',
                                'link' => 'политикой обработки персональных данных',
                                'path' => '/policy/',
                                'name' => 'policy',
                                'checked' => false,
                                'required' => false,
                            ]);
                        ?>

                        <div class="modal-login__inputs--tooltip js--reg-checkbox-tooltip hidden">
                            Примите соглашение
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>
                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-register__submit',
                            text: 'Зарегистрироваться',
                            loader: true,
                            attributes: [
                                'type' => 'submit'
                            ]
                        );
                    ?>
                </div>
            </form>
        </div>
    </div>
</div>
