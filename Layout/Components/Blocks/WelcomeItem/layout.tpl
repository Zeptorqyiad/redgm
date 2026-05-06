<?php
/** @var array $data */


$color = $data['color'] ?? null;
$text = $data['text'] ?? '';


$color_class = ($color === 'light') ? 'light' : (($color === 'dark') ? 'dark' : '');

?>

<li class="welcome-item <?= $color_class ?>">
    <?php
        App\Layout\Components\Common\UI\TextHeader\Layout::draw([
        'color' => $color_class,
    ]);
    ?>
    <?php if ($text === 'opt'): ?>
        <p class="welcome-item__text <?= $color_class ?>">
            Занимаемся оптовыми поставками красной икры и морепродуктов.
            Работаем напрямую с рыбными заводами на эксклюзивных условиях
        </p>
    <?php endif; ?>

    <?php if ($text === 'shop'): ?>
        <p class="welcome-item__text <?= $color_class ?>">
            Если вас интересует розничная продукция и вы хотите купить икру для себя,
            то рады вас видеть в нашем розничном интернет-магазине
        </p>
    <?php endif; ?>
    <?php
        App\Layout\Components\Common\UI\ButtonWelcome\Layout::draw([
                'color' => $color_class,
        ]);
    ?>
</li>