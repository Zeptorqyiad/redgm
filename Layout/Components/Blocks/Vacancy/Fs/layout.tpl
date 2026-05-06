<?php
/** @var array $data */

usort($data['images'], function($a, $b) {
    return (int)$a['num'] - (int)$b['num'];
});
?>

<section class="vacancy-fs">
    <div class="wrapper">
        <div class="vacancy-fs__container">
            <?php if ($data['images']): ?>
                <div class="vacancy-fs__slider swiper">
                    <div class="swiper-wrapper">
                        <?php foreach ($data['images'] as $item): ?>
                            <div class="vacancy-fs__slider-item swiper-slide">
                                <img src="<?= $item['img'] ?>" alt="">
                            </div>
                        <?php endforeach; ?>
                    </div>

                    <?php if (count($data['images']) > 1): ?>
                        <?php App\Layout\Components\Common\UI\SliderButtons\Layout::draw([
                            'class_name' => 'vacancy-fs__slider-controls',
                            'prev_class_name' => 'vacancy-fs__slider_prev',
                            'next_class_name' => 'vacancy-fs__slider_next'
                        ]); ?>
                        <div class="vacancy-fs__slider-pagination swiper-pagination"></div>
                    <?php endif ?>
                </div>
            <?php endif; ?>

            <div class="vacancy-fs__content">
                <div class="vacancy-fs__content-block">
                    <?php if ($data['title']): ?>
                        <h2 class="vacancy-fs__title"><?= $data['title'] ?></h2>
                    <?php endif; ?>

                    <?php if ($data['text']): ?>
                        <div class="vacancy-fs__text"><?= $data['text'] ?></div>
                    <?php endif; ?>
                </div>

                <?php if ($data['cards']): ?>
                    <div class="vacancy-fs__cards">
                        <?php foreach ($data['cards'] as $card): ?>
                            <div class="vacancy-fs__card">
                                <?php if ($card['img']): ?>
                                    <div class="vacancy-fs__card-img">
                                        <img src="<?= $card['img'] ?>" alt="">
                                    </div>
                                <?php endif; ?>

                                <div class="vacancy-fs__card-text"><?= $card['text'] ?></div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <div class="vacancy-fs__block">
                    <?php if ($data['tg_text']): ?>
                        <div class="vacancy-fs__block-text"><?= $data['tg_text'] ?></div>
                    <?php endif; ?>

                    <?php if ($data['tg'] || $tg): ?>
                        <div class="vacancy-fs__block-btns">
                            <?php
                            if ($data['tg']):
                                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                    className: 'vacancy-fs__tg',
                                    text: 'Telegram-канал',
                                    link: $data['tg'],
                                    icon: 'social-mono-tg',
                                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                    attributes: ['target' => '_blank']
                                );
                            endif;

                            if ($data['tg_bot']):
                                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                    className: 'vacancy-fs__tg',
                                    text: 'Telegram-бот',
                                    link: $data['tg_bot'],
                                    icon: 'social-mono-tg',
                                    style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                                    size: \App\Layout\Components\UI\Core\Buttons\Button\ButtonSize::Small,
                                    attributes: ['target' => '_blank']
                                );
                            endif;
                            ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
</section>