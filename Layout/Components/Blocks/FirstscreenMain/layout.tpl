<?php
/** @var array $data */


//$spbCity = Simflex\Core\Core::siteParam('spb');
//$mscAddressF = Simflex\Core\Core::siteParam('msc_showroom_card');
//$mscAddressS = Simflex\Core\Core::siteParam('msc_address_sec');
//$spbCity = Simflex\Core\Core::siteParam('msc');

$bg = '/assets/img/main/firstscreen/bg-1.webp';
$q = App\Extensions\Promotion\Model\Promotion::findAdv();
$pag = $_REQUEST['page'] ?? 0;
$count = $q->select('count(*)')->fetchScalar();
$items = $q->select('*')->limit('20 offset ' . ($pag * 20))->orderBy('npp desc')->all();

$ps = App\Extensions\Promotion\Model\PromoSettings::find('toggle=1');
usort($ps, function($a, $b) {
    return $b->npp <=> $a->npp;
});
?>

<section class="firstscreen-main">
    <div class="firstscreen-main__container">
        <div class="firstscreen-main__content">
            <img class="firstscreen-main__block-bg" src="<?= $bg ?>" alt="">
            <div class="firstscreen-main__content-top">
                <?php foreach ($data['titleTexts'] as $titleText): ?>
                <h1 class="firstscreen-main__title firstscreen-main__title-desktop">
                    <span><?= $titleText["title_f"] ?></span>
                    <span class="firstscreen-main__title-accent">
                        <?= $titleText["title_accent"] ?>
                    </span>
                </h1>
                <?php endforeach ?>
            </div>

            <div class="firstscreen-main__content-delivery">
                <div class="delivery__desc">
                    <?= $data["firstscreenMainDescr"] ?>
                </div>
                <div class="delivery__line"></div>
                <div class="delivery__price">
                    <p class="delivery__price-text">
                        Получите прайс <br /> или узнайте подробности прямо сейчас!
                    </p>
                    <?php
                    App\Layout\Components\Common\UI\Button\Layout::draw([
                        'class_name' => 'delivery__price-button',
                        'style' => 'primary',
                        'text' => 'Связаться',
                        'modal' => 'callback'
                    ]);
                    ?>
                </div>
            </div>

            <ul class="firstscreen-main__content-bottom">
                <?php
                $tabsCount = count($data['tabs']);
                foreach ($data['tabs'] as $index => $tab) {
                    $classes = [];
                    if ($index === 0) {
                        $classes[] = 'first-tab';
                    }
                    if ($index === $tabsCount - 1) {
                        $classes[] = 'last-tab';
                    }

                    App\Layout\Components\Common\FirstscreenTab\Layout::draw([
                        'icon' => $tab['icon'],
                        'title' => $tab['title'],
                        'text' => $tab['text'],
                        'link' => $tab['link'],
                        'classes' => implode(' ', $classes)
                    ]);
                }
                ?>
            </ul>

            <?php if ($ps) {
                App\Layout\Components\Common\PromoBox\Layout::draw([
                    'class' => 'firstscreen-main__promo',
                    'slides' => $ps,
                ]);
                }
            ?>
            <?php
            if (!$ps->toggle): ?>
                <div id="lottie-animation"></div>
            <?php
            endif; ?>
        </div>

        <ul class="firstscreen-main__content-bottom--tablet">
            <?php foreach ($data['tabs'] as $tab) {
                App\Layout\Components\Common\FirstscreenTab\Layout::draw([
                    'icon' => $tab['icon'],
                    'title' => $tab['title'],
                    'text' => $tab['text'],
                    'link' => $tab['link'],
                ]);
            }
            ?>
        </ul>
    </div>
</section>