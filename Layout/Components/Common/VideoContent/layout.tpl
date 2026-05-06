<?php
/** @var array $data */

?>

<section class="video-page">
    <div class="video-page__container wrapper">
        <div class="video-container">
            <?php if($data['video_h']): ?>
                <div class="blog-card__video horizontal-video">
                    <iframe src="<?= $data['video_h'] ?>"
                            allow="autoplay; encrypted-media; fullscreen; picture-in-picture; screen-wake-lock;"
                            frameborder="0"
                            allowfullscreen>
                    </iframe>
                </div>
            <?php elseif ($data['video_v']): ?>
                <div class="blog-card__video vertical-video">
                    <iframe src="<?= $data['video_v'] ?>"
                            allow="autoplay; encrypted-media; fullscreen; picture-in-picture; screen-wake-lock;"
                            frameborder="0"
                            allowfullscreen>
                    </iframe>
                </div>
            <?php elseif ($data['video']): ?>
                <video class="blog-card__video horizontal-video"
                       playsinline
                       muted
                       loop
                       preload="metadata"
                >
                    <source src="/uf/files/<?= $data['video'] ?>" type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
                    Ваш браузер не поддерживает видео.
                </video>
            <?php endif; ?>
        </div>

        <div class="video-page-bottom">
            <div class="video-page-bottom__ls">
                <h2 class="video-page-bottom__ls--title">
                    <?= $data['title'] ?>
                </h2>
                <div class="video-page-bottom__ls--description">
                    <?= $data['description'] ?>
                </div>
                <div class="video-page-bottom__describe">
                        <span>
                            <?= $data['date'] ?>
                        </span>
                    <span>
                            <?= $data['views'] ?> просмотров
                        </span>
                </div>
            </div>
            <?php
            App\Layout\Components\Common\LikeProductCallback\Layout::draw([
                'rs-title' => $content['params']['callback_product-title'] ?? 'Понравился наш продукт в статье?',
                'rs-descr' => $content['params']['callback_product-desc'] ?? 'Оставьте заявку и мы предоставим вам актуальный прайс-лист с лучшими предложениями!',
            ])
            ?>
        </div>
    </div>
</section>
