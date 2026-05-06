<?php
/** @var array $data */

?>

<div class="map-regions map <?= $data['class'] ?>">
    <div class="map-regions__wrap <?= $data['wrap_class'] ?>">
        <img class="map-regions__img map-regions__img-desktop" src="/assets/img/common/map/map.webp">
        <img class="map-regions__img map-regions__img-hd" src="/assets/img/common/map/map-hd.webp">
        <img class="map-regions__img map-regions__img-mobile" src="/assets/img/common/map/map-mobile.webp">

        <div class="location-regions location-regions__spb">
            <div class="location-regions__wrapper location-regions__wrapper-spb">
                <div class="location-regions__content">
                        <span class="location-regions__city location-regions__city-spb">
                            Санкт-Петербург
                        </span>
                    <div class="location-regions__bottom">
                        <span class="location-regions__address">Пискаревский проспект, 131, стр.4</span>
                    </div>
                </div>
            </div>
            <svg class="location-regions__svg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 44" fill="none">
                <path d="M17.8974 42.3079C17.2896 44.1313 14.7104 44.1313 14.1026 42.3079L0.877485 2.63245C0.445797 1.33739 1.40974 0 2.77485 0L29.2251 0C30.5903 0 31.5542 1.33739 31.1225 2.63245L17.8974 42.3079Z"
                      fill="none" />
            </svg>
        </div>
        <img class="map-regions__img map-regions__img-spb map-regions__img-desktop" src="/assets/img/common/map/spb.webp">
        <img class="map-regions__img map-regions__img-spb map-regions__img-hd" src="/assets/img/common/map/spb-hd.webp">

        <div class="location-regions location-regions__msc">
            <div class="location-regions__wrapper location-regions__wrapper-msc">
                <div class="location-regions__content">
                        <span class="location-regions__city">
                            Москва
                        </span>
                    <div class="location-regions__bottom">
                        <ul class="location-regions__list">
                            <li class="location-regions__address">Бережковская набережная, 12Б</li>
                            <li class="location-regions__address">Симферопольское шоссе, 3А</li>
                        </ul>
                    </div>
                </div>
            </div>
            <svg class="location-regions__svg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 44" fill="none">
                <path d="M17.8974 42.3079C17.2896 44.1313 14.7104 44.1313 14.1026 42.3079L0.877485 2.63245C0.445797 1.33739 1.40974 0 2.77485 0L29.2251 0C30.5903 0 31.5542 1.33739 31.1225 2.63245L17.8974 42.3079Z"
                      fill="none" />
            </svg>
        </div>
        <img class="map-regions__img map-regions__img-msc map-regions__img-desktop" src="/assets/img/common/map/msc.webp">
        <img class="map-regions__img map-regions__img-msc map-regions__img-hd" src="/assets/img/common/map/msc-hd.webp">
    </div>

    <a href="/contacts/" class="map-regions__link">
        <?= $data['link'] ?>
        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 16 16" fill="none">
            <path fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.29289 11.7071C5.90237 11.3166 5.90237 10.6834 6.29289 10.2929L8.58579 8L6.29289 5.70711C5.90237 5.31658 5.90237 4.68342 6.29289 4.29289C6.68342 3.90237 7.31658 3.90237 7.70711 4.29289L10.7071 7.29289C11.0976 7.68342 11.0976 8.31658 10.7071 8.70711L7.70711 11.7071C7.31658 12.0976 6.68342 12.0976 6.29289 11.7071Z"
                  fill="#454443" />
        </svg>
    </a>

</div>

