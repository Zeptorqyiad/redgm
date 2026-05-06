<?php
/** @var array $data */

?>

<section class="promotions">
    <div class="promotions__container wrapper">

        <ul class="promotions__list">
            <?php
            foreach ($data['items'] as $c):?>
                <li class="promotions__item">
                    <?php
                    App\Layout\Components\Common\PromoCard\Layout::draw([
                        'text' => $c->short,
                        'title' => $c->name,
                        'image' => '/uf/images/source/' . $c->photo_big,
                        'date' => $c->date,
                        'badge' => $c->badge,
                        'path' => '/promotions/' . $c->alias . '/',
                    ]);
                    ?>
                </li>
            <?php
            endforeach; ?>
        </ul>

    </div>
</section>


