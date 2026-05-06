<?php
/** @var array $data */

?>

<?php if ($data['photo']): ?>
<div class="media-card">
    <a href="<?= $data['path'] ?>" class="media-card__slide" draggable="false">
        <div class="media-card__image-block">
            <?php if ($data['badge']): ?>
                <span class="media-card__badge promo__badge">
                    <?= $data['badge'] ?>
                </span>
            <?php endif ?>
            <img src="/uf/images/source/<?= $data['photo'] ?>" alt="" class="blog-card__image" draggable="false">
            <div class="media-card__swim-link">
                <span>
                    Узнать больше
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                            <path fill-rule="evenodd"
                                  clip-rule="evenodd"
                                  d="M13.2929 5.29289C12.9024 5.68342 12.9024 6.31658 13.2929 6.70711L17.5858 11H4C3.44772 11 3 11.4477 3 12C3 12.5523 3.44772 13 4 13H17.5858L13.2929 17.2929C12.9024 17.6834 12.9024 18.3166 13.2929 18.7071C13.6834 19.0976 14.3166 19.0976 14.7071 18.7071L20.7071 12.7071C21.0976 12.3166 21.0976 11.6834 20.7071 11.2929L14.7071 5.29289C14.3166 4.90237 13.6834 4.90237 13.2929 5.29289Z"
                                  fill="none" />
                        </svg>
                </span>
            </div>
        </div>
        <div class="media-card__info">
            <div class="media-card__count">
                <?= $data['date'] ?>
                <span class="media-card__count--views">
                        <?= $data['views'] ?> просмотров
                    </span>
            </div>
            <h3 class="media-card__title">
                <?= $data['title'] ?>
            </h3>
        </div>
    </a>
</div>
<?php elseif ($data['video_v'] || $data['video_h']): ?>
    <div class="media-card">
        <a href="<?= $data['path'] ?>" class="media-card__slide" draggable="false">
            <div class="media-card__image-block">
                <?php if ($data['badge']): ?>
                    <span class="media-card__badge promo__badge">
                        <?= $data['badge'] ?>
                    </span>
                <?php endif ?>
                <?php if($data['video_h']): ?>
                    <div class="media-card__video horizontal-video">
                        <iframe src="<?= $data['video_h'] ?>"
                                allow="autoplay; encrypted-media; fullscreen; picture-in-picture; screen-wake-lock;"
                                frameborder="0"
                                allowfullscreen>
                        </iframe>
                    </div>
                <?php endif; ?>
                <?php if($data['video_v']): ?>
                    <div class="media-card__video vertical-video">
                        <iframe src="<?= $data['video_v'] ?>"
                                allow="autoplay; encrypted-media; fullscreen; picture-in-picture; screen-wake-lock;"
                                frameborder="0"
                                allowfullscreen>
                        </iframe>
                    </div>
                <?php endif; ?>
                <div class="media-card__swim-link">
                <span>
                    Смотреть
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
                            <path fill-rule="evenodd"
                                  clip-rule="evenodd"
                                  d="M13.2929 5.29289C12.9024 5.68342 12.9024 6.31658 13.2929 6.70711L17.5858 11H4C3.44772 11 3 11.4477 3 12C3 12.5523 3.44772 13 4 13H17.5858L13.2929 17.2929C12.9024 17.6834 12.9024 18.3166 13.2929 18.7071C13.6834 19.0976 14.3166 19.0976 14.7071 18.7071L20.7071 12.7071C21.0976 12.3166 21.0976 11.6834 20.7071 11.2929L14.7071 5.29289C14.3166 4.90237 13.6834 4.90237 13.2929 5.29289Z"
                                  fill="none" />
                        </svg>
                </span>
                </div>
            </div>
            <div class="media-card__info">
                <div class="media-card__count">
                    <?= $data['date'] ?>
                    <span class="media-card__count--views">
                        <?= $data['views'] ?> просмотров
                    </span>
                </div>
                <h3 class="media-card__title">
                    <?= $data['title'] ?>
                </h3>
            </div>
        </a>
    </div>
<?php else: ?>
    <div class="media-card-text">
        <span class="media-card__badge promo__badge">
            <?= $data['badge'] ?>
        </span>
        <div class="media-card-text__date">
            <?= $data['date'] ?>
        </div>
        <div class="media-card-text__content">
            <h3 class="media-card-text__content--title">
                <?= $data['title'] ?>
            </h3>
            <div class="media-card-text__content--text">
                <?= $data['text'] ?>
            </div>
        </div>
        <div class="media-card-text__content--link">
            <?php if ($data['is_active'] === 1) {
                App\Layout\Components\Common\UI\Link\Layout::draw([
                    'class_name' => '',
                    'text' => 'Подробнее',
                    'style' => 'secondary',
                    'icon' => true,
                    'path' => $data['path']
                ]);
                }
            ?>
        </div>
    </div>
<?php endif; ?>
