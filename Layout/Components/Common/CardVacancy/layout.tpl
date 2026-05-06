<?php
/** @var array $data */

$cardClasses = [
    'card-vacancy',
    $data['className'] ?? ''
];

$email = Simflex\Core\Core::siteParam('email');
$phone = Simflex\Core\Core::siteParam('phone');
?>

<div class="<?= implode(' ', $cardClasses) ?>">
    <div class="card-vacancy__header">
        <?php  if ($data['title']): ?>
            <h3 class="card-vacancy__title"><?= $data['title'] ?></h3>
        <?php endif; ?>

        <?php if ($data['price']): ?>
            <div class="card-vacancy__subtitle"><?= $data['price'] ?></div>
        <?php endif; ?>

        <?php if ($data['badges']): ?>
            <div class="card-vacancy__badges">
                <?php foreach ($data['badges'] as $badge): ?>
                    <div class="card-vacancy__badge"><?= $badge->text ?></div>
                <?php endforeach; ?>
            </div>
        <?php endif;  ?>
    </div>

    <div class="card-vacancy__body" role="tabpanel">
        <div class="card-vacancy__text content">
            <?= $data['text'] ?>
        </div>

        <?php if ($data['address']): ?>
            <div class="card-vacancy__address">
                <div class="card-vacancy__address-title">Место работы:</div>
                <div class="card-vacancy__address-text">
                    <?= renderIcon('marker', 'card-vacancy__address-icon') ?>
                    <span><?= $data['address'] ?></span>
                </div>
            </div>
        <?php endif; ?>

        <div class="card-vacancy__block">
            <div class="card-vacancy__block-title">Подходит вакансия? Свяжитесь с нами сейчас!</div>

            <?php if ($email || $phone): ?>
                <ul class="card-vacancy__block-list">
                    <?php if ($email): ?>
                        <li class="card-vacancy__block-item">
                            <span class="card-vacancy__block-label">Почта</span>
                            <a class="card-vacancy__block-link" href="mailto:<?= $email ?>"><?= $email ?></a>
                        </li>
                    <?php endif; ?>

                    <?php if ($phone): ?>
                        <li class="card-vacancy__block-item">
                            <span class="card-vacancy__block-label">Телефон</span>
                            <a class="card-vacancy__block-link" href="tel:<?= $phone ?>"><?= $phone ?></a>
                        </li>
                    <?php endif; ?>
                </ul>
            <?php endif; ?>

            <?php if ($data['linkHh'] || $data['linkTg']): ?>
                <div class="card-vacancy__btns">
                    <?php if ($data['linkHh']):
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'card-vacancy__btn',
                            text: 'Откликнуться на hh.ru',
                            link: $data['linkHh'],
                            icon: 'hh',
                            attributes: ['target' => '_blank']
                        );
                    endif;

                    if ($data['linkTg']):
                        App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                            className: 'card-vacancy__btn',
                            text: 'Отправить резюме в Telegram',
                            link: $data['linkTg'],
                            icon: 'social-mono-tg',
                            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                            attributes: ['target' => '_blank']
                        );
                    endif; ?>
                </div>
            <?php endif; ?>
        </div>
    </div>

    <div class="card-vacancy__footer">
        <?php App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
            className: 'card-vacancy__button',
            text: 'Подробнее',
            icon: 'chevron-down-sm',
            style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Monochrome,
            attributes: ['role' => 'tab']
        ); ?>
    </div>
</div>