<?php
/** @var array $data */

use \Simflex\Core\Models\User;

$user = User::findAdv()->all();
?>

<div id="modal-hello" class="modal-hello modal modal_dialog">
    <div class="modal-hello__wrapper">
        <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'modal-hello__button-close hd-view',
                icon: 'close',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                attributes: [
                    'onclick' => 'modalManager.close("modal-hello")',
                ]
            );
        ?>
        <div class="modal-hello__wrapper--top">
            <?php
                App\Layout\Components\Common\UI\LogoMobile\Layout::draw();
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'modal-hello__button-close',
                    icon: 'close',
                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                    attributes: [
                        'onclick' => 'modalManager.close("modal-hello")',
                    ]
                );
            ?>
        </div>
        <div class="modal-hello__content">
            <div class="modal-hello__top">
                <h3 class="modal-hello__top--title">
                    Здравствуйте!
                </h3>
                <p class="modal-hello__top--text">
                    Вы успешно зарегистрировались и теперь Вам доступен просмотр цен в каталоге!
                </p>

                <?php
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'light margin-null',
                    ]);
                ?>
            </div>
            <div class="modal-hello__bottom">
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-hello__submit',
                        text: 'Хорошо',
                        attributes: [
                            'onclick' => 'modalManager.close("modal-hello"); location.reload()',
                        ]
                    );
                ?>
            </div>
        </div>
    </div>
</div>
