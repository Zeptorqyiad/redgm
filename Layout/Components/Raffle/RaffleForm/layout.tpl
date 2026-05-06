<?php
/** @var array $data */

?>

<section id="raffle-form" class="raffle-form">
    <div class="raffle-form__container">
        <div class="raffle-form__content">
            <h3 class="raffle-form__content--title">
                Регистрация в розыгрыше
            </h3>
            <div class="raffle-form__content--subtitle">
                В розыгрыше могут принять только те, кто сделал заказ.
                Отправьте номер вашего заказа и телефон, чтобы принять участие в розыгрыше.
                Внимательно проверьте введённые данные, иначе участие не подтвердится!
                <span>
                    Проверяем участие и объявляем победителя только через номер WhatsApp.
                </span>
            </div>

            <?php
                App\Layout\Components\Common\Separator\Layout::draw([
                    'className' => 'light margin-null',
                ]);
            ?>

            <form class="raffle-form__form" action="" method="post">
                <p class="raffle-form__order--mob-label">
                    Номер заказа*, например: АБВГ—123456
                </p>

                <div class="raffle-form__inputs">
                    <div class="raffle-form__order">
                        <?php
                            App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                                className: 'raffle-form__inputs--word',
                                labelText: 'Номер заказа*, например: АБВГ—123456',
                                labelPos: App\Layout\Components\UI\Core\TextInput\TextInputLabelPos::Standard,
                                id: 'word',
                                attributes: [
                                    'name' => 'word',
                                    'placeholder' => 'АБВГ',
                                    'maxlength' => '4',
                                    'minlength' => '4',
                                    'required' => 'true',
                                ]
                            );
                        ?>
                        <span>—</span>
                        <?php
                            App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                                className: 'raffle-form__inputs--num',
                                labelText: '&nbsp',
                                labelPos: App\Layout\Components\UI\Core\TextInput\TextInputLabelPos::Standard,
                                id: 'num',
                                attributes: [
                                    'name' => 'num',
                                    'placeholder' => '123456',
                                    'maxlength' => '6',
                                    'minlength' => '6',
                                    'pattern' => '^[0-9]{6}$',
                                    'required' => 'true',
                                ]
                            );
                        ?>
                        <div class="modal-login__inputs--tooltip js--phone__tooltip hidden">
                            Не верный формат телефона
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>

                    <div class="raffle-form__phone">
                        <?php
                            App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                                className: 'raffle-form__inputs--phone',
                                labelText: 'Номер телефона <span>WhatsApp*</span>, будет отправлен проверочный код по СМС',
                                labelPos: App\Layout\Components\UI\Core\TextInput\TextInputLabelPos::Standard,
                                id: 'phone',
                                attributes: [
                                    'name' => 'phone',
                                    'type' => 'tel',
                                    'required' => true,
                                    'placeholder' => '+7 (000) 000-00-00',
                                ]
                            );
                        ?>
                        <div class="modal-login__inputs--tooltip js--phone__tooltip hidden">
                            Не верный формат телефона
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>
                </div>

                <div class="raffle-form__form--warn">
                    Внимательно проверьте введённые данные!
                    Убедитесь, что ввели верный номер WhatsApp, чтобы точно подтвердить участие в розыгрыше!
                </div>

                <div class="raffle-form__sms" style="display: none">
                    <p class="raffle-form__sms--title">Вам отправлен проверочный СМС код</p>

                    <div class="raffle-form__sms-inputs">
                        <?php
                            App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                                className: 'raffle-form__sms-input',
                                labelText: 'Код из СМС*',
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

                        <div class="raffle-form__sms-inputs--tooltip hidden" style="display: none"> // TODO
                            Не верно введён код
                            <div class="tooltip-arrow"></div>
                        </div>
                    </div>

                    <span class="raffle-form__sms-notification visually-hidden">Код выслан повторно</span>

                    <?php
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'raffle-form__sms-button',
                            text: 'Отправить код повторно',
                            style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                            attributes: [
                                'type' => 'button',
                            ]
                        );
                    ?>
                </div>

                <div class="raffle-form__bottom">
                    <?php
                        App\Layout\Components\Common\UI\Checkbox\Layout::draw([
                            'text' => 'Я соглашаюсь на получение уведомлений ',
                            'checked' => true,
                            'required' => false
                        ]);
                    ?>
                    <div class="raffle-form__policy">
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
                            text: 'Выслать проверочный код',
                            loader: true,
                            style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                            attributes: [
                                'type' => 'submit'
                            ]
                        );
                    ?>

                    <div class="raffle-form__send" style="display: none">
                        <?php
                            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                text: 'Отправить заявку',
                                loader: true,
                                attributes: [
                                    'type' => 'submit'
                                ]
                            );
                        ?>
                    </div>
                </div>
            </form>
        </div>
    </div>
</section>