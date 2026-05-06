<?php
/** @var array $data */

?>

<div id="modal-login" class="modal-login modal modal_dialog">
    <div class="modal-login__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-login__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-login")',
                ]
            );
        ?>
        <div class="modal-login__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-login__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-login")',
                    ]
                );
            ?>
        </div>
        <div class="modal-login__content">
            <form class="modal-login__form" action="">
                <div>
                    <div class="modal-login__top">
                        <h3 class="modal-login__top--title">ВХОД</h3>
                        <p class="modal-login__top--text">
                            Войдите или
                            <?php
                                App\Layout\Components\UI\Core\Link\Layout::drawLink(
                                    text: 'зарегистрируйтесь',
                                    attributes: [
                                        'onclick' => 'modalManager.open("modal-register")',
                                    ]
                                );
                            ?>
                            , чтобы просматривать каталог с ценами
                        </p>

                        <?php
                            App\Layout\Components\Common\Separator\Layout::draw([
                                'className' => 'light margin-null',
                            ]);
                        ?>
                    </div>
                    <div class="modal-login__inputs">
                        <?php
                            App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                                className: 'modal-login__inputs--phone',
                                labelText: 'Номер телефона*',
                                labelPos: \App\Layout\Components\UI\Core\TextInput\TextInputLabelPos::Standard,
                                id: 'phoneInput',
                                attributes: [
                                    'type' => 'phone',
                                    'name' => 'phone',
                                    'placeholder' => 'Телефон',
                                    'required' => 'true',
                                    'data-validation-type' => 'phone',
                                ]
                            );
                        ?>

                        <div class="modal-login__inputs--tooltip js--modal-login__inputs--tooltip hidden">
                            Указанный телефон не зарегистрирован
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>
                </div>

                <div class="modal-login__bottom">
                    <div class="modal-login__checkbox">
                        <?php
                            App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                                'text' => 'Я соглашаюсь с',
                                'link' => 'политикой обработки персональных данных',
                                'path' => '/policy/',
                                'checked' => false,
                                'name' => 'agreement',
                                'required' => false,
                            ]);
                        ?>

                        <div class="modal-login__inputs--tooltip js--checkbox-tooltip hidden">
                            Примите соглашение
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>
                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-login__submit',
                            text: 'Войти',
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
