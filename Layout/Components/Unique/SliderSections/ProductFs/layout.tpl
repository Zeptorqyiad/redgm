<?php
/** @var array $data */

?>

<section class="product-fs">
    <?php if ($data['images'] || $data['video']): ?>
        <div class="product-fs__media">

            <div class="product-fs__image-container">
                <!------- Main ------->
                <div class="product-fs__image-gallery">
                    <div class="product-fs__main-slider">
                        <div class="swiper-wrapper">
                            <?php if ($data['video']): ?>
                                <div class="product-fs__main-slide swiper-slide">
                                    <video class="product-fs__main-image"
                                           playsinline
                                           muted
                                           loop
                                           autoplay
                                           controls
                                           preload="metadata"
                                           loading="lazy"
                                    >
                                        <source src="/uf/files/<?= $data['video'] ?>"
                                                type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
                                        Ваш браузер не поддерживает видео.
                                    </video>
                                </div>
                            <?php endif; ?>
                            <?php foreach ($data['images'] as $index => $img): ?>
                                <div class="product-fs__main-slide swiper-slide">
                                    <a href="<?= $img['img'] ?>" data-fancybox="prod-gallery-desktop">
                                        <img class="product-fs__main-image"
                                             src="<?= $img['img'] ?>"
                                             alt="<?= $data['title'] . ' ' . $index ?>"
                                             data-index="<?= $index ?>"
                                             loading="lazy"
                                             draggable="false"
                                        >
                                    </a>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>

                <!------- Thumbs ------->
                <div class="product-fs__images-aside">
                    <div class="swiper-wrapper">
                        <?php if ($data['video']): ?>
                            <video class="product-fs__slide-thumb swiper-slide"
                                   playsinline
                                   muted
                                   preload="metadata"
                                   loading="lazy"
                            >
                                <source src="/uf/files/<?= $data['video'] ?>"
                                        type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
                                Ваш браузер не поддерживает видео.
                            </video>
                        <?php endif; ?>
                        <?php foreach ($data['images'] as $index => $img): ?>
                            <img class="product-fs__slide-thumb swiper-slide"
                                 src="<?= $img['img'] ?>"
                                 alt="<?= $data['title'] . ' ' . $index ?>"
                                 data-index="<?= $index ?>"
                                 loading="lazy"
                                 draggable="false"
                            >
                        <?php endforeach; ?>
                    </div>
                    <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'product-fs__slider-button-prev',
                        icon: 'chevron-up',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    );

                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'product-fs__slider-button-next',
                        icon: 'chevron-down',
                        style: \App\Layout\Components\UI\Core\Buttons\Button\ButtonStyle::Secondary,
                    );
                    ?>
                </div>
            </div>

            <!------- Mobile ------->
            <div class="product-fs__slider">
                <div class="product-fs__slider-wrap">
                    <div class="swiper-wrapper">
                        <div class="product-fs__slide swiper-slide">
                            <video
                               playsinline
                               muted
                               autoplay
                               loop
                               controls
                               preload="metadata"
                               loading="lazy"
                            >
                                <source src="/uf/files/<?= $data['video'] ?>"
                                        type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
                                Ваш браузер не поддерживает видео.
                            </video>
                        </div>
                        <?php foreach ($data['images'] as $index => $img): ?>
                            <div class="product-fs__slide swiper-slide">
                                <a href="<?= $img['img'] ?>" data-fancybox="prod-gallery-mobile">
                                    <img src="<?= $img['img'] ?>"
                                         alt="<?= $data['title'] . ' ' . $index ?>"
                                         loading="lazy"
                                         draggable="false"
                                    >
                                </a>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
                <div class="product-fs__slider-pagination"></div>
            </div>
        </div>
    <?php endif; ?>
</section>