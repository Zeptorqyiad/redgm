<?php
/** @var array $data */

?>

<div class="promo-price__block">
    <?php if ($data['title'] || $data['subtitle']): ?>
        <div class="promo-price__wrap">
            <h3 class="promo-price__wrap--title">
                <?= $data['title'] ?>
            </h3>
            <div class="promo-price__wrap--subtitle">
                <?= $data['subtitle'] ?>
            </div>
        </div>
    <?php endif; ?>

    <?php if($data['price'] || $data['price-through']): ?>
        <div class="promo-price__value">
            <h3><?= $data['price'] ?></h3>
            <h3 class="promo-price__through"><?= $data['price-through'] ?></h3>
        </div>
    <?php endif; ?>

    <?php
        if ($data['path']){
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'promo-price__path',
                'text' => 'Подробнее о товаре',
                'style' => 'outline',
                'icon' => true,
                'path' => $data['path'],
            ]);
        }
        if ($data['title'] || $data['subtitle'] || $data['path'] || $data['price'] || $data['price-through'] ) {
            App\Layout\Components\Common\Separator\Layout::draw();
        }
    ?>


    <div class="promo-price__links">
        <?php if($data['link_tg']): ?>
            <a onclick="window.open(this.getAttribute('data-href'))" class="modal-callback__btn button-secondary" data-href="<?= $data['link_tg'] ?>">
                <div class="modal-callback__btn-ico">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M21 4.60223L17.9946 20.2923C17.9946 20.2923 17.5741 21.3801 16.4189 20.8584L9.48458 15.3526L9.45242 15.3364C10.3891 14.4654 17.6524 7.70266 17.9698 7.39612C18.4613 6.92136 18.1562 6.63873 17.5856 6.99736L6.85679 14.053L2.71764 12.6108C2.71764 12.6108 2.06626 12.3708 2.00359 11.8491C1.9401 11.3265 2.73908 11.0439 2.73908 11.0439L19.6131 4.18895C19.6131 4.18895 21 3.55793 21 4.60223Z"
                              fill="#27A6E5"/>
                    </svg>
                </div>
                <span class="modal-callback__btn-text">Получить прайс-лист</span>
            </a>
        <?php endif; ?>
        <?php
            if ($data['link-wt']) {
                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'modal-callback__btn--wt w-full',
                        text: 'Написать в WhatsApp',
                        link: $data['link-wt'],
                        icon: 'social-mono-wt',
                        style: App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                        attributes: [
                            'target' => '_blank',
                        ]
                );
            }
        ?>

        <?php
        App\Layout\Components\Common\UI\Button\Layout::draw([
            'class_name' => 'modal-callback__btn button full-btn',
            'style' => 'primary',
            'text' => 'Связаться',
            'modal' => 'callback',
            'type' => 'button',
        ]);
        ?>
    </div>
</div>
