<?php
/** @var array $data */
$items = json_decode($data['items'], true)['v'] ?? [];

?>

<?php if ($data['faqList']): ?>
    <section id="faq" class="faq <?= $data['className'] ?>">
        <div class="faq__container wrapper">
            <div class="faq__info">
                <h2 class="faq__title"><?= $data["title"] ?></h2>
                <p class="faq__descr"><?= $data["description"] ?></p>
                <?php
                App\Layout\Components\Common\UI\Button\Layout::draw([
                    'class_name' => 'faq__callback connection',
                    'text' => 'Связаться',
                    'style' => 'primary',
                    'modal' => 'callback'
                ]); ?>
            </div>
            <ul class="faq__list">
                <li>
                    <div class="faq__accordions">
                        <?php foreach ($data['faqList'] as $faqItem):
                            App\Layout\Components\Common\Accordion\Layout::draw([
                                'title' => $faqItem['title'],
                                'text' => $faqItem['text'],
                            ]);
                        endforeach; ?>
                    </div>
                </li>
            </ul>
        </div>
    </section>
<?php elseif ($items): ?>
    <section id="faq" class="faq <?= $data['className'] ?>">
        <div class="faq__container wrapper">
            <div class="faq__info">
                <h2 class="faq__title"><?= $data["title"] ?? 'Частые вопросы' ?></h2>
                <p class="faq__descr"><?= $data["description"] ?? 'Здесь вы сможете найти ответы на часто задаваемые вопросы о нашей работе. Если вы не нашли тут нужный вопрос, то вы всегда можете связаться с нами, чтобы получить бесплатную консультацию' ?></p>
                <?php
                App\Layout\Components\Common\UI\Button\Layout::draw([
                    'class_name' => 'faq__callback connection',
                    'text' => 'Связаться',
                    'style' => 'primary',
                    'modal' => 'callback'
                ]); ?>
            </div>
            <ul class="faq__list">
                <li>
                    <div class="faq__accordions">
                        <?php foreach ($items as $i):
                            App\Layout\Components\Common\Accordion\Layout::draw([
                                'title' => $i['title'],
                                'text' => $i['text'],
                            ]);
                        endforeach; ?>
                    </div>
                </li>
            </ul>
        </div>
    </section>
<?php endif; ?>