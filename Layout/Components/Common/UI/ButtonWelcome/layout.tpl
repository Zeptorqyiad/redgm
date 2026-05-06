<?php
/** @var array $data */

$color = $data['color'] ?? '';
$tg_cpc_3 = Simflex\Core\Core::siteParam('tg_cpc_3');

use App\Extensions\Promotion\Model\Promotion;

// ================= Определение URL ================= //
$currentUrl = isset($_SERVER['REQUEST_URI']) ? $_SERVER['REQUEST_URI'] : '';
$isPromoPage = strpos($currentUrl, '/promotions/') !== false;

// Определение текущей акции на основе URL
$promo_tg_link = null;
if ($isPromoPage) {
    $parts = explode('/', trim($currentUrl, '/'));
    $aliasIndex = array_search('promotions', $parts);
    if ($aliasIndex !== false && isset($parts[$aliasIndex + 1])) {
        $alias = $parts[$aliasIndex + 1];
        $promo = Promotion::findAdv()->all();
        foreach ($promo as $p) {
            if ($p->alias == $alias) {
                $promo_tg_link = $p->pr_block_link_tg;
                break;
            }
        }
    }
}

?>

<?php if ($color === 'light'): ?>
    <a id="welcome-btn" class="welcome-item__btn <?= $color ?>" onclick="tracker.track('opt_buy');">
        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                    <path d="M2 2H3.30616C3.55218 2 3.67519 2 3.77418 2.04524C3.86142 2.08511 3.93535 2.14922 3.98715 2.22995C4.04593 2.32154 4.06333 2.44332 4.09812 2.68686L4.57143 6M4.57143 6L5.62332 13.7314C5.75681 14.7125 5.82355 15.2031 6.0581 15.5723C6.26478 15.8977 6.56108 16.1564 6.91135 16.3174C7.30886 16.5 7.80394 16.5 8.79411 16.5H17.352C18.2945 16.5 18.7658 16.5 19.151 16.3304C19.4905 16.1809 19.7818 15.9398 19.9923 15.6342C20.2309 15.2876 20.3191 14.8247 20.4955 13.8988L21.8191 6.94969C21.8812 6.62381 21.9122 6.46087 21.8672 6.3335C21.8278 6.22177 21.7499 6.12768 21.6475 6.06802C21.5308 6 21.365 6 21.0332 6H4.57143ZM10 21C10 21.5523 9.55228 22 9 22C8.44772 22 8 21.5523 8 21C8 20.4477 8.44772 20 9 20C9.55228 20 10 20.4477 10 21ZM18 21C18 21.5523 17.5523 22 17 22C16.4477 22 16 21.5523 16 21C16 20.4477 16.4477 20 17 20C17.5523 20 18 20.4477 18 21Z" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
        Остаться на сайте
    </a>
<?php elseif ($color === 'dark'): ?>
    <a href="https://redgmshop.ru/" class="welcome-item__btn <?= $color ?>" onclick="tracker.track('roznica_buy');">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M21 9.00001L21 3.00001M21 3.00001H15M21 3.00001L12 12M10 3H7.8C6.11984 3 5.27976 3 4.63803 3.32698C4.07354 3.6146 3.6146 4.07354 3.32698 4.63803C3 5.27976 3 6.11984 3 7.8V16.2C3 17.8802 3 18.7202 3.32698 19.362C3.6146 19.9265 4.07354 20.3854 4.63803 20.673C5.27976 21 6.11984 21 7.8 21H16.2C17.8802 21 18.7202 21 19.362 20.673C19.9265 20.3854 20.3854 19.9265 20.673 19.362C21 18.7202 21 17.8802 21 16.2V14" stroke="#0D0C0B" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
        Перейти в розничный магазин
    </a>
<?php elseif ($color === 'bot'): ?>
    <a data-href="<?= $isPromoPage && $promo_tg_link ? $promo_tg_link : $tg_cpc_3 ?>" onclick="window.open(this.getAttribute('data-href'))" target="_blank" class="welcome-item__btn <?= $color ?>" onclick="tracker.track('person_price')">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M21 4.60223L17.9946 20.2923C17.9946 20.2923 17.5741 21.3801 16.4189 20.8584L9.48458 15.3526L9.45242 15.3364C10.3891 14.4654 17.6524 7.70266 17.9698 7.39612C18.4613 6.92136 18.1562 6.63873 17.5856 6.99736L6.85679 14.053L2.71764 12.6108C2.71764 12.6108 2.06626 12.3708 2.00359 11.8491C1.9401 11.3265 2.73908 11.0439 2.73908 11.0439L19.6131 4.18895C19.6131 4.18895 21 3.55793 21 4.60223Z" fill="#27A6E5"/>
        </svg>
        Получить скидку
    </a>
<?php endif; ?>


