<?php

/** @var array $data */
$cn = "socials-" . $data["style"];
$cn .= $data["class_name"] ? ' ' . $data["class_name"] : '';
$tg_cpc_1 = Simflex\Core\Core::siteParam('tg_cpc_1');
$wt = Simflex\Core\Core::siteParam('whats_app');
$inst = Simflex\Core\Core::siteParam('inst');

use App\Extensions\Promotion\Model\Promotion;

// ================= Определение URL ================= //
$currentUrl = isset($_SERVER['REQUEST_URI']) ? $_SERVER['REQUEST_URI'] : '';
$isPromoPage = strpos($currentUrl, '/promotions/') !== false;

// Определение текущей акции на основе URL
$promo_tg_link = null;
$promo_wt_link = null;
if ($isPromoPage) {
    $parts = explode('/', trim($currentUrl, '/'));
    $aliasIndex = array_search('promotions', $parts);
    if ($aliasIndex !== false && isset($parts[$aliasIndex + 1])) {
        $alias = $parts[$aliasIndex + 1];
        $promo = Promotion::findAdv()->all();
        foreach ($promo as $p) {
            if ($p->alias == $alias) {
                $promo_tg_link = $p->pr_block_link_tg;
                $promo_wt_link = $p->link_wt;
                break;
            }
        }
    }
}

?>

<ul class="socials <?= $data['class_name'] ?>">
    <li class="socials__item">
        <?php  if ($tg_cpc_1 || ($isPromoPage && $promo_tg_link)): ?>
            <a target="_blank" data-href="<?= $isPromoPage && $promo_tg_link ? $promo_tg_link : $tg_cpc_1 ?>" onclick="window.open(this.getAttribute('data-href'))" class="socials__link socials__tg <?= $cn ?>">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48" fill="none">
                    <path d="M33.5969 15.1227L29.9904 33.9507C29.9904 33.9507 29.4858 35.2561 28.0996 34.6301L19.7784 28.0231L19.7398 28.0036C20.8638 26.9585 29.5798 18.8432 29.9607 18.4753C30.5504 17.9056 30.1843 17.5665 29.4996 17.9968L16.625 26.4636L11.658 24.7329C11.658 24.7329 10.8764 24.445 10.8012 23.8189C10.725 23.1918 11.6838 22.8527 11.6838 22.8527L31.9326 14.6267C31.9326 14.6267 33.5969 13.8695 33.5969 15.1227Z"
                          fill="none" />
                </svg>

            </a>
        <?php endif; ?>
    </li>
    <li class="socials__item">
        <?php if ($wt): ?>
            <a target="_blank" data-href="<?= $isPromoPage && $promo_wt_link ? $promo_wt_link : $wt ?>" onclick="window.open(this.getAttribute('data-href'))" class="socials__link socials__wt <?= $cn ?>">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48" fill="none">
                    <path d="M33.5122 14.475C31.1415 12.1125 27.9805 10.8 24.6439 10.8C17.7073 10.8 12.0878 16.4 12.0878 23.3125C12.0878 25.5 12.7024 27.6875 13.7561 29.525L12 36L18.6732 34.25C20.5171 35.2125 22.5366 35.7375 24.6439 35.7375C31.5805 35.7375 37.2 30.1375 37.2 23.225C37.1122 19.9875 35.8829 16.8375 33.5122 14.475ZM30.7024 27.775C30.439 28.475 29.2098 29.175 28.5951 29.2625C28.0683 29.35 27.3659 29.35 26.6634 29.175C26.2244 29 25.6098 28.825 24.9073 28.475C21.7463 27.1625 19.7268 24.0125 19.5512 23.75C19.3756 23.575 18.2341 22.0875 18.2341 20.5125C18.2341 18.9375 19.0244 18.2375 19.2878 17.8875C19.5512 17.5375 19.9024 17.5375 20.1659 17.5375C20.3415 17.5375 20.6049 17.5375 20.7805 17.5375C20.9561 17.5375 21.2195 17.45 21.4829 18.0625C21.7463 18.675 22.361 20.25 22.4488 20.3375C22.5366 20.5125 22.5366 20.6875 22.4488 20.8625C22.361 21.0375 22.2732 21.2125 22.0976 21.3875C21.9219 21.5625 21.7463 21.825 21.6585 21.9125C21.4829 22.0875 21.3073 22.2625 21.4829 22.525C21.6585 22.875 22.2732 23.8375 23.239 24.7125C24.4683 25.7625 25.4341 26.1125 25.7854 26.2875C26.1366 26.4625 26.3122 26.375 26.4878 26.2C26.6634 26.025 27.2781 25.325 27.4537 24.975C27.6293 24.625 27.8927 24.7125 28.1561 24.8C28.4195 24.8875 30 25.675 30.2634 25.85C30.6146 26.025 30.7902 26.1125 30.878 26.2C30.9659 26.4625 30.9659 27.075 30.7024 27.775Z"
                          fill="none" />
                </svg>
            </a>
        <?php endif; ?>
    </li>
    <?php
    if ($inst): ?>
        <?php
        if ($data['ig']): ?>
            <li class="socials__item">

            <a target="_blank" href="{inst}" class="socials__link socials__ig <?= $cn ?>">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48" fill="none">
                    <defs>
                        <radialGradient id="paint0_radial_3878_13159"
                                        cx="0"
                                        cy="0"
                                        r="1"
                                        gradientUnits="userSpaceOnUse"
                                        gradientTransform="translate(36.4828 12.4875) scale(55.4231)">
                            <stop offset="0%" stop-color="#F9ED32" />
                            <stop offset="36%" stop-color="#EE2A7B" />
                            <stop offset="44%" stop-color="#D22A8A" />
                            <stop offset="60%" stop-color="#8B2AB2" />
                            <stop offset="83%" stop-color="#1B2AF0" />
                            <stop offset="88%" stop-color="#002AFF" />
                        </radialGradient>
                    </defs>
                    <rect class="hover-gradient"
                          x="12"
                          y="12"
                          width="24"
                          height="24"
                          rx="8"
                          fill="url(#paint0_radial_3878_13159)" />
                    <circle cx="24" cy="24" r="5.5" stroke="#454443" />
                </svg>
            </a>
        <?php
        endif; ?>
        </li>
    <?php
    endif; ?>

</ul>