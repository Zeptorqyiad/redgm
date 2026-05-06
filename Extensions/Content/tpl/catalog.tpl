<?php
/** @var array $content */
$index = $content->loadFrom('/');

use \App\Extensions\Product\Model\Product;
use \App\Extensions\Product\Model\ProductCategory;
use \App\Extensions\Site\Catalog\Model\CatalogFastFilters;
use \App\Extensions\Promotion\Model\Promotion;
use \App\Extensions\Promotion\Model\PromoSettings;
use \App\Extensions\Product\Model\ProductSpices;
use \App\Extensions\Product\Model\ProductWeight;
use \App\Extensions\Product\Model\ProductPackage;
use \App\Extensions\Product\Model\ProductProducer;

$ps = PromoSettings::findOne([]);
$itemsPromo = Promotion::findAdv()->select('*')->limit(15)->orderBy('date desc')->all();
$cat = ProductCategory::findAdv()->all();
$fastFilters = CatalogFastFilters::findAdv()->where(['is_active' => 1])->all();
$weights = ProductWeight::findAdv()->where(['is_active' => 1])->all();
$species = ProductSpices::findAdv()->where(['is_active' => 1])->all();
$packages = ProductPackage::findAdv()->where(['is_active' => 1])->all();
$producers = ProductProducer::findAdv()->where(['is_active' => 1])->all();

$q = $_REQUEST['q'] ?? '';
$isSearch = !empty($q);
$is_promo = $_REQUEST['promo'] ?? 0;
$is_new = $_REQUEST['new'] ?? 0;
$is_season = $_REQUEST['season'] ?? 0;
$is_gift = $_REQUEST['gift'] ?? 0;
$currentSort = $_GET['s'] ?? 'default';

// =========== Подсчет для каждого быстрого фильтра ============ //
foreach ($fastFilters as &$fastFilter) {
    switch ($fastFilter['npp']) {
        case 1:
            $fastFilter['count'] = 0;
            break;
        case 2:
            $fastFilter['count'] = $is_promo ? 1 : 0;
            break;
        case 3:
            $fastFilter['count'] = $is_new ? 1 : 0;
            break;
        case 4:
            $fastFilter['count'] = $is_season ? 1 : 0;
            break;
        default:
            $fastFilter['count'] = 0;
            break;
    }
}
unset($fastFilter);

// ======================= Теги Свитчей ======================== //
$tags = [];
if ($is_promo == 1) {
    $tags[] = ['text' => 'Акции', 'param' => 'promo'];
}
if ($is_new == 1) {
    $tags[] = ['text' => 'Новые поступления', 'param' => 'new'];
}
if ($is_season == 1) {
    $tags[] = ['text' => 'Сезонные предложения', 'param' => 'season'];
}
if ($is_gift == 1) {
    $tags[] = ['text' => 'Подарочная упаковка', 'param' => 'gift'];
}

// ====================== Теги для весов ====================== //
if (isset($_GET['weight']) && is_array($_GET['weight'])) {
    foreach ($_GET['weight'] as $weightId) {
        $weight = ProductWeight::findAdv()->where(['weight_id' => $weightId])->all();
        if (!empty($weight) && isset($weight[0])) {
            $tags[] = [
                'text' => $weight[0]->name,
                'param' => 'weight',
                'value' => $weightId
            ];
        }
    }
}

// ===================== Теги для видов ====================== //
if (isset($_GET['species']) && is_array($_GET['species'])) {
    foreach ($_GET['species'] as $speciesId) {
        $specie = ProductSpices::findAdv()->where(['species_id' => $speciesId])->all();
        if (!empty($specie) && isset($specie[0])) {
            $tags[] = [
                'text' => $specie[0]->name,
                'param' => 'species',
                'value' => $speciesId
            ];
        }
    }
}

// ==================== Теги для упаковок ===================== //
if (isset($_GET['package']) && is_array($_GET['package'])) {
    foreach ($_GET['package'] as $packageId) {
        $package = ProductPackage::findAdv()->where(['package_id' => $packageId])->all();
        if (!empty($package) && isset($package[0])) {
            $tags[] = [
                'text' => $package[0]->name,
                'param' => 'package',
                'value' => $packageId
            ];
        }
    }
}

// ================= Теги для производителей ================== //
if (isset($_GET['producer']) && is_array($_GET['producer'])) {
    foreach ($_GET['producer'] as $producerId) {
        $producer = ProductProducer::findAdv()->where(['producer_id' => $producerId])->all();
        if (!empty($producer) && isset($producer[0])) {
            $tags[] = [
                'text' => $producer[0]->name,
                'param' => 'producer',
                'value' => $producerId
            ];
        }
    }
}

// =================== Общий запрос продуктов ================ //

$query = Product::findAdv()->where(['is_active' => 1]);

// =================== Фильтрация бейджей ==================== //

$badgeConditions = ['is_active' => 1];
if ($is_promo == 1) {
    $badgeConditions['is_promo'] = 1;
}
if ($is_new == 1) {
    $badgeConditions['is_new'] = 1;
}
if ($is_season == 1) {
    $badgeConditions['is_of_the_day'] = 1;
}
if ($is_gift == 1) {
    $badgeConditions['is_gift'] = 1;
}

if (!empty($badgeConditions)) {
    $query->where($badgeConditions);
}

if ($isSearch) {
    $query->where("LOWER(name) LIKE LOWER('%$q%')")->andWhere(['is_active' => 1]);
}

// ============== Фильтрация продуктов по весу =============== //
if (isset($_GET['weight']) && is_array($_GET['weight'])) {
    $weightIds = array_map('intval', $_GET['weight']);
    $query->where('product_id IN (SELECT product_id FROM catalog_p2c_weight WHERE weight_id IN (' . implode(',', $weightIds) . '))')
          ->andWhere(['is_active' => 1]);
}

// ============== Фильтрация продуктов по видам ============== //
if (isset($_GET['species']) && is_array($_GET['species'])) {
    $speciesIds = array_map('intval', $_GET['species']);
    $query->where('product_id IN (SELECT product_id FROM catalog_p2c_species WHERE species_id IN (' . implode(',', $speciesIds) . '))')
          ->andWhere(['is_active' => 1]);
}

// ============ Фильтрация продуктов по упаковкам ============ //
if (isset($_GET['package']) && is_array($_GET['package'])) {
    $packageIds = array_map('intval', $_GET['package']);
    $query->where('product_id IN (SELECT product_id FROM catalog_p2c_package WHERE package_id IN (' . implode(',', $packageIds) . '))')
          ->andWhere(['is_active' => 1]);
}

// ========= Фильтрация продуктов по производителям ========== //
if (isset($_GET['producer']) && is_array($_GET['producer'])) {
    $producerIds = array_map('intval', $_GET['producer']);
    $query->where('product_id IN (SELECT product_id FROM catalog_p2c_producer WHERE producer_id IN (' . implode(',', $producerIds) . '))')
          ->andWhere(['is_active' => 1]);
}

// ======================= Сортировка ======================== //
switch ($currentSort) {
    case 'price_asc':
        $query->orderBy('price ASC');
        break;
    case 'price_desc':
        $query->orderBy('price DESC');
        break;
    default:
        $query->orderBy('npp');
        break;
}

$allProducts = $query->all();

// ============== Вывод числа активных фильтров =============== //

$activeParamsCount = 0;

if (isset($_GET['weight']) && is_array($_GET['weight'])) {
    $activeParamsCount += count(array_filter($_GET['weight'], 'is_numeric'));
}
if (isset($_GET['species']) && is_array($_GET['species'])) {
    $activeParamsCount += count(array_filter($_GET['species'], 'is_numeric'));
}
if (isset($_GET['package']) && is_array($_GET['package'])) {
    $activeParamsCount += count(array_filter($_GET['package'], 'is_numeric'));
}
if (isset($_GET['producer']) && is_array($_GET['producer'])) {
    $activeParamsCount += count(array_filter($_GET['producer'], 'is_numeric'));
}

if (isset($_GET['promo']) && $_GET['promo'] === '1') {
    $activeParamsCount++;
}
if (isset($_GET['new']) && $_GET['new'] === '1') {
    $activeParamsCount++;
}
if (isset($_GET['season']) && $_GET['season'] === '1') {
    $activeParamsCount++;
}
if (isset($_GET['gift']) && $_GET['gift'] === '1') {
    $activeParamsCount++;
}

// ======================== Пагинация ========================= //

$perPage = 16;
$page = isset($_GET['page']) ? max(1, (int)$_GET['page']) : 1;
$offset = ($page - 1) * $perPage;
$prod = array_slice($allProducts, $offset, $perPage);
$total = count($allProducts);
$totalPages = ceil($total / $perPage);

App\Layout\Components\Common\Header\Layout::draw(['main' => true]);
?>

    <main>
        <?php
        App\Layout\Components\Common\UI\BreadCrumbs\Layout::draw();

        if ($isSearch) {
            App\Layout\Components\Unique\SearchValueSection\Layout::draw([
                'value' => $q,
                'result' => $total,
            ]);
        }

        if ($isSearch && empty($prod)) {
            App\Layout\Components\Unique\ErrorSection\Layout::drawErrorSection(
                icon: 'close',
                title: 'Ничего не найдено',
                description: 'Вернитесь в каталог, чтобы посмотреть другие товары',
            );
        } else {
            if (!$isSearch) {
                App\Layout\Components\Catalog\Banner\Layout::draw([
                    'category' => $cat,
                    'title' => $content['params']['catalog_banner-title'],
                    'accent-title' => $content['params']['catalog_banner_accent-title'],
                    'subtitle' => $content['params']['catalog_banner-subtitle'],
                ]);
            }

            App\Layout\Components\Unique\FastFilter\Layout::draw([
                'className' => 'categories-filter',
                'category' => $cat,
                'fastFilters' => $fastFilters,
                'weights' => $weights,
                'species' => $species,
                'packages' => $packages,
                'producers' => $producers,
                'tags' => $tags,
                'count' => $activeParamsCount,
            ]);

            if (!empty($allProducts)) {
                App\Layout\Components\Catalog\CatalogList\Layout::draw([
                    'items' => $prod,
                ]);
            } else {
                App\Layout\Components\Unique\ErrorSection\Layout::drawErrorSection(
                    icon: 'close',
                    title: 'Ничего не найдено',
                    description: 'Вернитесь в каталог, чтобы посмотреть другие товары',
                );
            }

            App\Layout\Components\UI\Other\Pagination\Layout::drawPages($page, $totalPages);
        }

        App\Layout\Components\Common\FormBlock\Layout::draw([
            'mapTitle' => $index['params']['map_title'],
            'mapDescr' => $index['params']['map_descr'],
            'class' => 'main-map__catalog',
        ]);

        App\Layout\Components\Common\Seo\Layout::draw([
            'seo1-title' => $content['params']['products_seo_title_first'],
            'seo1-desc' => $content['params']['products_seo_descr_first'],
            'seo2-title' => $content['params']['products_seo_title_second'],
            'seo2-desc' => $content['params']['products_seo_descr_second'],
        ]);

        App\Layout\Components\Common\Tapbar\Layout::draw();
        App\Layout\Components\Other\Cookie\Layout::draw();
        ?>
    </main>

<?php
App\Layout\Components\Modals\MobileMenu\Layout::draw();
App\Layout\Components\Common\Footer\Layout::draw();
?>