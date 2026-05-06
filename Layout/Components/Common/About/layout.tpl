<?php
/** @var array $data */

?>

<section class="about <?= $data['class'] ?>">
    <div class="about__container wrapper">
        <h2 class="about__title">
            <span><?= $data["mainAboutTitle"] ?></span>
            <span class="about__title-accent"><?= $data["mainAboutTitleAccent"] ?></span>
        </h2>

        <div class="about__content">
            <div class="about__leftside">
                <div class="about__item descr">
                    <p class="about__descr"><?= $data["mainAboutDescrFirst"] ?></p>

                    <!-- Натянуть под админку, если требуется -->
                    <div class="about__sub-descr">
                        <span>Наша миссия</span> – предоставить безупречный сервис каждому оптовому и корпоративному
                        клиенту.
                        Мы знаем, что важно в бизнесе, поэтому:
                        <ul>
                            <li>
                                В команде только профессионалы, которые разбираются в продукте на экспертном уровне
                            </li>
                            <li>
                                Мы ценим долгосрочные партнёрства и подбираем лучшие условия для каждого клиента
                            </li>
                            <li>
                                Оперативность, надежность и индивидуальный подход – в основе нашей работы
                            </li>
                        </ul>
                    </div>
                    <?php
                    App\Layout\Components\Common\UI\Link\Layout::draw([
                        'class_name' => 'about__link',
                        'style' => 'secondary',
                        'text' => 'Подробнее о компании',
                        'path' => '/about/'
                    ]); ?>
                </div>
            </div>
            <ul class="about__list">
                <?php
                foreach ($data['aboutList'] as $aboutСard) {
                    App\Layout\Components\Common\AboutCard\Layout::draw([
                        'num' => $aboutСard['num'],
                        'text' => $aboutСard['text'],
                        'img' => $aboutСard['img'],
                    ]);
                }
                ?>
                <li class="about-item">
                    <div>
                        <span class="about-item__num"><?= $data["aboutNum"] ?></span>
                        <span class="about-item__text"><?= $data["aboutText"] ?></span>
                    </div>
                    <img class="about-item__img" src="<?= $data["aboutImg"] ?>">
                </li>
                <li class="about-item">
                    <h3 class="about-item__subtitle">"Красный Жемчуг" – Ваш надежный поставщик, которому можно
                        доверять</h3>
                </li>
            </ul>
        </div>
    </div>
</section>
