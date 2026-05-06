<?php
/** @var array $data */

?>

<div id="modal-exist" class="modal-exist modal modal_dialog">
    <div class="modal-exist__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-exist__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-exist")',
                ]
            );
        ?>
        <div class="modal-exist__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-exist__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-exist")',
                    ]
                );
            ?>
        </div>
        <div class="modal-exist__content">
            <div class="modal-exist__top">
                <h3 class="modal-exist__top--title">пользователь существует</h3>
                <p class="modal-exist__top--text">
                    Пользователь с такими данными уже есть. Войдите в свой аккаунт, используя номер телефона.
                </p>

                <?php
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light margin-null',
                    ]);
                ?>
            </div>
            <div class="modal-exist__bottom">
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-exist__submit',
                        text: 'Войти',
                        attributes: [
                            'onclick' => 'modalManager.open("modal-login")',
                        ]
                    );
                ?>
            </div>
        </div>
    </div>
</div>
