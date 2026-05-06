<?php
/** @var array $data */

?>

<?php if ($data['items']): ?>
<section id="payDel" class="delivery">
    <div class="delivery__container wrapper">
        <?php if ($data['title']): ?>
            <h3 class="delivery__title title">
                <?= $data['title'] ?>
            </h3>
        <?php endif; ?>

        <ul class="delivery__cards">
            <?php foreach ($data['items'] as $index => $i): ?>
                <li class="delivery__card">
                    <h3 class="delivery__card--number">
                        <?= $i['number'] ?>
                    </h3>
                    <h4 class="delivery__card--title">
                        <?= $i['title'] ?>
                    </h4>
                    <div class="delivery__card--text">
                        <?= $i['text'] ?>
                    </div>
                    <?php if ($index === 0):
                            App\Layout\Components\Common\UI\Button\Layout::draw([
                                'className' => 'btn',
                                'style' => 'primary',
                                'text' => 'Оставить заявку',
                                'modal' => 'callback',
                                'type' => 'button',
                            ]);
                        ?>
                    <?php endif; ?>
                </li>
            <?php endforeach; ?>
        </ul>
    </div>
</section>
<?php endif; ?>