<?php
/** @var array $data */

?>

<section class="disposition">
    <div class="disposition__container wrapper">
        <div class="disposition__content">
            <h2 class="disposition__title">
                <?= $data['title'] ?>
            </h2>

            <p class="disposition__descr">
                <?= $data['descr'] ?>
            </p>

            <ul class="disposition__list">
                <?php
                foreach ($data['dispositionList'] as $item):
                    App\Layout\Components\Common\DispositionItem\Layout::draw([
                        'img' => $item['img'],
                        'text' => $item['text'],
                    ]);
                endforeach; ?>
            </ul>
        </div>

        <div class="disposition__map">
            <?php
            App\Layout\Components\Common\MapMain\Layout::draw([
                'class' => 'disposition__map',
                'link' => 'Контакты складов',
                'path' => '/contacts/',
                'link_cl' => 'disposition__link'
            ]);
            ?>
        </div>

    </div>
</section>
