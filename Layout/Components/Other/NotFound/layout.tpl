<?php
/** @var array $data */

?>

<section class="not-found">
    <div class="not-found__container ">

        <img src="/assets/img/404.webp">
        <div class="not-found__content">
            <h1 class="not-found__title">
                ошибка 404 </h1>

            <p class="not-found__text">
                Похоже, ссылка, которую вы использовали, устарела или неверна. Попробуйте зайти на сайт снова и найти нужную информацию </p>

            <?php
            App\Layout\Components\Common\UI\Link\Layout::draw([
                'text' => 'На главную',
                'style' => 'primary',
                'class_name' => 'not-found__link',
                'path' => '/'
            ]);
            ?>
        </div>

    </div>
</section>


