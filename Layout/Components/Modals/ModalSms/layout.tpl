<?php
/** @var array $data */

?>

<div id="modal-sms" class="modal-sms modal modal_dialog">
    <div class="modal-sms__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-sms__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-sms")',
                ]
            );
        ?>
        <div class="modal-sms__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-sms__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-sms")',
                    ]
                );
            ?>
        </div>
        <div class="modal-sms__content">
            <form class="modal-sms__form" action="">
                <div class="modal-login__top">
                    <h3 class="modal-sms__top--title">Введите код</h3>
                    <p class="modal-sms__top--text">Вам отправлен проверочный код по СМС</p>

                    <?php
                        App\Layout\Components\Common\Separator\Layout::draw([
                            'className' => 'light margin-null',
                        ]);
                    ?>
                </div>

                <div class="modal-sms__inputs">
                    <?php
                        App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                            className: 'modal-sms__input',
                            labelText: 'Код из СМС',
                            labelPos: App\Layout\Components\UI\Core\TextInput\TextInputLabelPos::Standard,
                            attributes: [
                                'name' => 'code',
                                'placeholder' => '000000',
                                'maxlength' => '6',
                                'minlength' => '6',
                                'required' => 'true',
                                'pattern' => '^[0-9]{6}$',
                                'inputmode' => 'numeric',
                                'onkeypress' => 'return event.charCode >= 48 && event.charCode <= 57',
                                'autocomplete' => 'one-time-code',
                            ]
                        );
                    ?>

                    <div class="modal-sms__inputs--tooltip hidden">
                        Не верно введён код
                        <div class="tooltip-arrow"></div>
                    </div>
                </div>

                <span class="modal-sms__notification visually-hidden">Код выслан повторно</span>

                <button type="button"
                        class="modal-sms__button-back"
                        onclick="modalManager.open('modal-login')"
                >
                    <?= renderIcon('chevron-left') ?>
                    Назад
                </button>

                <div class="modal-sms__button">
                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-sms__button-submit',
                            text: 'Войти',
                            loader: true,
                            attributes: [
                                'type' => 'submit'
                            ]
                        );
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'modal-sms__button-retry',
                            text: 'Отправить код повторно',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                            attributes: [
                                'type' => 'button',
                            ]
                        );
                    ?>
                </div>
            </form>
        </div>
    </div>
</div>
