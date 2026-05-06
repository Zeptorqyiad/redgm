<?php
/** @var array $data */

$isEmpty = !$data['cards'];
$b_title = $isEmpty ? $data['b_empty_title'] : $data['b_title'];
$b_text = $isEmpty ? $data['b_empty_text'] : $data['b_text'];
?>

<section class="vacancy-main">
    <div class="wrapper">
        <div class="vacancy-main__container">
            <?php if ($data['title']): ?>
                <h2 class="vacancy-main__title vacancy-main__title_mobile"><?= $data['title'] ?></h2>
            <?php endif; ?>

            <div class="vacancy-main_left">
                <?php if ($data['title']): ?>
                    <h2 class="vacancy-main__title vacancy-main__title_desk"><?= $data['title'] ?></h2>
                <?php endif; ?>

                <div class="vacancy-main__block">
                    <?php if ($b_title): ?>
                        <div class="vacancy-main__block-title"><?= $b_title ?></div>
                    <?php endif; ?>

                    <?php if ($b_text): ?>
                        <div class="vacancy-main__block-text"><?= $b_text ?></div>
                    <?php endif; ?>

                    <div class="vacancy-main__btns">
                        <?php
                        if ($data['link_hh'] && !$isEmpty):
                            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                className: 'vacancy-main__btn',
                                text: 'Откликнуться на hh.ru',
                                link: $data['link_hh'],
                                icon: 'hh',
                                attributes: ['target' => '_blank']
                            );
                        endif;

                        if ($data['link_tg']):
                            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                                className: 'vacancy-main__btn',
                                text: 'Отправить резюме в Telegram',
                                link: $data['link_tg'],
                                icon: 'social-mono-tg',
                                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Accent,
                                attributes: ['target' => '_blank']
                            );
                        endif;
                        ?>
                    </div>
                </div>
            </div>

            <div class="vacancy-main_right">
                <?php if (!$isEmpty):
                    foreach ($data['cards'] as $card):
                    App\Layout\Components\Common\CardVacancy\Layout::drawCardVacancy(
                        className: 'vacancy-item',
                        linkHh: $card['link'] ?? '',
                        linkTg: $data['link_tg'] ?? '',
                        title: $card['title'] ?? '',
                        price: $card['price'] ?? '',
                        badges: json_decode($card['badges'])->v ?? [],
                        text: $card['text'] ?? '',
                        address: $card['address'] ?? ''
                    );
                endforeach;
                else: ?>
                    <div class="vacancy-main__empty">
                        <div class="vacancy-main__empty-title">Доступных вакансий нет</div>
                        <div class="vacancy-main__empty-text">Но в скором времени они обязательно появятся</div>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</section>