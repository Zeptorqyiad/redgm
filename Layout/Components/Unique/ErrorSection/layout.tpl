<?php
/** @var array $data */
?>

<section class="error-section wrapper <?= $data['className'] ?>">
    <div class="error-section__container">
        <?php if ($data['errorText']): ?>
            <h1 class="error-section__error-text"><?= $data['errorText'] ?></h1>
        <?php endif; ?>
        <?php if ($data['icon']): ?>
            <div class="error-section__icon">
                <?= renderIcon($data['icon'], 'close'); ?>
            </div>
        <?php endif; ?>
        <h3 class="error-section__title">
            <?= $data['title'] ?>
        </h3>
        <p class="error-section__desc">
            <?= $data['description'] ?>
        </p>
        <div class="error-section__buttons">
            <?php
            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'error-section__button-home',
                text: 'На главную',
                link: '/',
                style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::White,
            );

            App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                className: 'error-section__button-catalog',
                text: 'В каталог',
                link: '/catalog/',
            );
            ?>
        </div>
    </div>
</section>