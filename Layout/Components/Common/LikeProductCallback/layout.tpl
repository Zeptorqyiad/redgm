<?php
/** @var array $data */

?>

<div class="like-product">
    <h3 class="like-product__title"><?= $data['rs-title'] ?></h3>
    <p class="like-product__descr"><?= $data['rs-descr'] ?></p>
    <?php
    App\Layout\Components\Common\UI\Button\Layout::draw([
        'class_name' => 'modal-callback__btn button full-btn',
        'style' => 'primary',
        'text' => 'Связаться с нами',
        'modal' => 'callback',
        'type' => 'button',
    ]);
    ?>
    <a class="modal-callback__btn button-secondary" href="{tg}">
        <div class="modal-callback__btn-ico">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M21 4.60223L17.9946 20.2923C17.9946 20.2923 17.5741 21.3801 16.4189 20.8584L9.48458 15.3526L9.45242 15.3364C10.3891 14.4654 17.6524 7.70266 17.9698 7.39612C18.4613 6.92136 18.1562 6.63873 17.5856 6.99736L6.85679 14.053L2.71764 12.6108C2.71764 12.6108 2.06626 12.3708 2.00359 11.8491C1.9401 11.3265 2.73908 11.0439 2.73908 11.0439L19.6131 4.18895C19.6131 4.18895 21 3.55793 21 4.60223Z"
                      fill="#27A6E5"/>
            </svg>
        </div>
        <span class="modal-callback__btn-text">Получить прайс-лист в один клик</span>
    </a>
</div>
