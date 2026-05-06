<?php
/** @var array $data */

?>

<article class="<?= $data['class_name'] ?> blog-card ">
    <?php if ($data['badge'] || $data['title'] || $data['text']): ?>
        <div class="blog-card__info">
            <?php if($data['badge']): ?>
                <div class="blog-card__badge">
                    <?= $data['badge'] ?>
                </div>
            <?php endif; ?>
            <?php if($data['title']): ?>
                <h4 class="blog-card__title">
                    <?= $data['title'] ?>
                </h4>
            <?php endif; ?>
            <?php if($data['text']): ?>
                <div class="blog-card__descr">
                    <?= $data['text'] ?>
                </div>
            <?php endif; ?>
        </div>
    <?php endif; ?>

    <?php if($data['photo']): ?>
        <div class="blog-card__image-block">
            <img src="/uf/images/source/<?= $data['photo'] ?>" alt="" class="blog-card__image" draggable="false">
        </div>
    <?php elseif ($data['video']): ?>
        <video class="blog-card__video horizontal-video"
               playsinline
               muted
               autoplay
               loop
               preload="metadata"
        >
            <source src="/uf/files/<?= $data['video'] ?>" type="video/<?= pathinfo($data['video'], PATHINFO_EXTENSION) ?>">
            Ваш браузер не поддерживает видео.
        </video>
    <?php elseif ($data['video_h']): ?>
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
    <?php endif; ?>


    <div class="blog-card__bottom">
        <div class="blog-card__bottom--ls">
            <?php if ($data['link_active'] === 1) {
                App\Layout\Components\Common\UI\Link\Layout::draw([
                'class_name' => 'media-link__post',
                'text' => 'Подробнее',
                'style' => 'secondary',
                'icon' => true,
                'path' => $data['path']
                ]);
            } ?>
        </div>
        <div class="blog-card__bottom--rs">
            <?php
                App\Layout\Components\Common\UI\ButtonLike\Layout::draw([
                    'className' => 'post-content__button-like',
                    'value' => $data['likes'],
                    'attributes' => [
                        'data-action' => 'like',
                        'id' => $data['id'],
                    ]
                ]);

                if ($data['link_active'] === 1) {
                    App\Layout\Components\Common\Separator\Layout::draw([
                        'className' => 'vert',
                    ]);
                    App\Layout\Components\Common\MediaPostView\Layout::draw([
                        'className' => 'media-post__view',
                        'count' => $data['views'],
                    ]);
                }
            ?>
        </div>
    </div>
</article>