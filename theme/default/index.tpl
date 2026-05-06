<!DOCTYPE html>
<html lang="ru">
<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#B20909">
    <meta name="apple-mobile-web-app-capable" content="yes">
    <meta name="apple-mobile-web-app-status-bar-style" content="#B20909">
    <?php
    $content = \App\Extensions\Content\Content::getStatic(\Simflex\Core\Container::getRequest()->getPath());
    \Simflex\Core\Page::$override['title'] = $content['params']['meta_title'] ?: '';
    if (\Simflex\Core\Page::$override['title']) {
        \Simflex\Core\Page::$override['uses_meta'] = true;
    }

    \Simflex\Core\Page::meta();
    ?>

    <meta  name="description"
           content="<?= \Simflex\Core\Page::$override['description'] ?: $content['params']['meta_de'] ?>" />
    <meta name="keywords"
          content="<?= \Simflex\Core\Page::$override['keywords'] ?: $content['params']['meta_kw'] ?>" />
    <link rel="icon" href="/assets/img/favicon.svg" type="image/svg+xml">

    <link rel="preload" href="/assets/fonts/KelsonSansRU_Light.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="/assets/fonts/KelsonSansRU_Regular.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="/assets/fonts/KelsonSansRU_Bold.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="/assets/fonts/RobotoFlex-VF.ttf" as="font" type="font/ttf" crossorigin>
    <link rel="preload" href="/assets/fonts/Raleway-VF.ttf" as="font" type="font/ttf" crossorigin>
    <link rel="preload" href="/assets/fonts/RobotoMono-Regular.ttf" as="font" type="font/ttf" crossorigin>

    <!--  Libs  -->
    <link rel="stylesheet" href="https://cdn.sn9.ru/css/swiper/11.1.3/swiper-bundle.min.css" />
    <script src="https://cdn.sn9.ru/js/swiper/11.1.3/swiper-bundle.min.js"></script>
    <link rel="stylesheet" href="https://cdn.sn9.ru/css/fancybox/5.0/fancybox.css" />
    <script src="https://cdn.sn9.ru/js/fancybox/5.0/fancybox.umd.js"></script>
    <script src="https://cdn.sn9.ru/js/lottie/5.10.1/lottie.min.js"></script>
    <script rel="prefetch"
            src="https://api-maps.yandex.ru/2.1/?apikey=0f813120-afde-4e09-adad-271721f8315f&lang=ru_RU"
            defer></script>
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>

    <!-- /Yandex.Metrika counter -->
    <script type="text/javascript">
        (function(m, e, t, r, i, k, a) {
            m[i] = m[i] || function() {(m[i].a = m[i].a || []).push(arguments);};
            m[i].l = 1 * new Date();
            for (var j = 0; j < document.scripts.length; j++) {if (document.scripts[j].src === r) { return; }}
            k = e.createElement(t), a = e.getElementsByTagName(
                t)[0], k.async = 1, k.src = r, a.parentNode.insertBefore(k, a);
        })(window, document, 'script', 'https://mc.yandex.ru/metrika/tag.js', 'ym');

        ym(98669747, 'init', {
            clickmap: true,
            trackLinks: true,
            accurateTrackBounce: true,
            webvisor: true,
        });
    </script>

    <noscript>
        <div><img src="https://mc.yandex.ru/watch/98669747" style="position:absolute; left:-9999px;" alt="" /></div>
    </noscript>
    <!-- /Yandex.Metrika counter -->

    <meta name="google-site-verification" content="hl_oylymBUtepElWoJeabYBIVcr4Lhb0qV4NKMFmaVk" />

    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-NKW9QLK354"></script>
    <script>
        window.dataLayer = window.dataLayer || [];
        function gtag(){dataLayer.push(arguments);}
        gtag('js', new Date());

        gtag('config', 'G-NKW9QLK354');
    </script>

    <!-- calltouch -->
    <script>
        (function(w,d,n,c){w.CalltouchDataObject=n;w[n]=function(){w[n]["callbacks"].push(arguments)};if(!w[n]["callbacks"]){w[n]["callbacks"]=[]}w[n]["loaded"]=false;if(typeof c!=="object"){c=[c]}w[n]["counters"]=c;for(var i=0;i<c.length;i+=1){p(c[i])}function p(cId){var a=d.getElementsByTagName("script")[0],s=d.createElement("script"),i=function(){a.parentNode.insertBefore(s,a)},m=typeof Array.prototype.find === 'function',n=m?"init-min.js":"init.js";s.async=true;s.src="https://mod.calltouch.ru/"+n+"?id="+cId;if(w.opera=="[object Opera]"){d.addEventListener("DOMContentLoaded",i,false)}else{i()}}})(window,document,"ct","8dnvkupz");
    </script>
    <!-- calltouch -->

    <!-- graspil -->
    <script type="text/javascript">
        (function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({key:i});
            var f=d.getElementsByTagName(s)[0],j=d.createElement(s);
            j.async=true;j.src="https://s.graspil.com";f.parentNode.insertBefore(j,f);
        })(window,document,"script","graspil","67e11d56c0fb8");
    </script>
    <!-- graspil -->

</head>
<body>
<?php
\Simflex\Core\Page::position('content-before'); ?><?php
\Simflex\Core\Page::content(); ?><?php
\Simflex\Core\Page::position('content-after'); ?>

<div class="g-recaptcha"
     data-sitekey="<?= env('RC_SITE') ?>"
     data-callback="recaptchaCallback"
     data-size="invisible"></div>

<?php
\Simflex\Core\Page::position('absolute');
\Simflex\Core\Page::metaJS(); ?>
<script src="//cdn.callibri.ru/callibri.js" type="text/javascript" charset="utf-8" defer></script>
</body>
</html>
