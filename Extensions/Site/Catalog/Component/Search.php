<?php

namespace App\Extensions\Site\Catalog\Component;

use App\Extensions\Catalog\Model\Category;
use App\Extensions\Catalog\Model\Product;
use Simflex\Core\DB;
use Simflex\Core\Helpers\Str;

class Search extends \App\Extensions\Catalog\Component\Search
{
    protected function content()
    {
        if (($_REQUEST['a'] ?? '') == 'city') {
            $this->searchCity();
        }

        if (($_REQUEST['a'] ?? '') == 'stats') {
            $this->getStats();
        }

        $inp = DB::escape($_REQUEST['q']);
        $out = [
            'items' => [],
            'cats' => [],
            'tot' => 0,
            'tot_text' => Str::pluralize(0, 'товар'),
        ];

        $cats = Category::findAdv()->where("name like '%$inp%'")->andWhere('is_active = 1')->limit(10)->all();
        foreach ($cats as $cat) {
            $out['cats'][] = [
                'cat_id' => $cat->category_id,
                'img' => '/uf/images/source/' . $cat->photo,
                'name' => $cat->name,
                'path' => '/' . $cat->path . '/'
            ];
        }

        $prods = Product::findAdv()
            ->where("LOWER(name) like LOWER('%$inp%')")
            ->andWhere('is_active = 1')
            ->orderBy('name ASC')
            ->all();

        $arrItems = array_slice(array_merge($prods), 0, 3);

        foreach ($arrItems as $p) {
            $out['items'][] = [
                'product_id' => isset($p['product_id']) ? $p->product_id : $p->addon_id,
                'img' => $p->photo ? '/uf/images/source/' . $p->photo : '/uf/images/no_image.png',
                'name' => $p->name,
                'path' => '/' . $p->path . '/'
            ];
        }

        $out['tot'] = count($prods);
        $out['tot_text'] = Str::pluralize($out['tot'], 'товар');

        exit(json_encode($out, JSON_UNESCAPED_UNICODE));
    }
}