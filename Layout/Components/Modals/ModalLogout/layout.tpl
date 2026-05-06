<?php
/** @var array $data */

?>

<div id="modal-logout" class="modal-logout modal modal_dialog">
    <div class="modal-logout__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-logout__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-logout")',
                ]
            );
        ?>
        <div class="modal-logout__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-logout__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-logout")',
                    ]
                );
            ?>
        </div>
        <div class="modal-logout__content">
            <div class="modal-logout__top">
                <h3 class="modal-logout__top--title">
                    Выход
                </h3>
                <p class="modal-logout__top--text">
                    При выходе просмотр цен станет недоступен
                </p>

                <?php
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light margin-null',
                    ]);
                ?>
            </div>
            <div class="modal-logout__bottom">
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-logout__button-confirm w-full',
                        text: 'Выйти',
                        link: '/auth/?action=logout',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                        attributes: [
                            'draggable' => 'false',
                        ]
                    );

                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-logout__button-back w-full',
                        text: 'Остаться',
                        attributes: [
                            'onclick' => 'modalManager.close("modal-logout")',
                        ]
                    );
                ?>
            </div>
        </div>
    </div>
</div>
