<?php

namespace App\Extensions\Product\Component;

use Simflex\Core\Container;
use Simflex\Extensions\Breadcrumbs\Breadcrumbs;
use Simflex\Extensions\Content\Content;
use Simflex\Extensions\Content\Model\ModelContent;
use Simflex\Core\Page;

class Product extends Content
{
    protected ?\App\Extensions\Product\Model\Product $product;
    protected ?\App\Extensions\Product\Model\ProductCategory $category;
    protected string $path = '/catalog/';
    protected int $c = 0;

    public function get($path = ''): ?ModelContent
    {
        $ret = parent::get($this->path);
        if ($this->product) {
            Page::$override['description'] = $this->product->meta_desc;
            Page::$override['keywords'] = $this->product->meta_keywords;
            $ret['title'] = $this->product->meta_title ?? $this->product->name;
        }

        return $ret;
    }

    protected function content()
    {
        $this->c = $_REQUEST['c'] ?? 0;

        Breadcrumbs::remove('/catalog/product/');

        $this->product = \App\Extensions\Product\Model\Product::findOne(
            ['alias' => Container::getRequest()->getUrlLastPart()]
        );
        $this->category = \App\Extensions\Product\Model\ProductCategory::findOne(
            ['alias' => Container::getRequest()->getUrlLastPart()]
        );

        if (!str_ends_with(Container::getRequest()->getPath(), '/')) {
            header('Location: /404');
            exit;
        }

        if ($this->product) {
            Breadcrumbs::add($this->product->name, '/catalog/' . $this->product->alias . '/');
            $this->path = '/catalog/product/';
        } elseif ($this->category) {
            Breadcrumbs::add($this->category->name, '/catalog/' . $this->product->alias . '/');
            $this->path = '/catalog/category/';
        } elseif (Container::getRequest()->getUrlLastPart() != 'catalog') {
            header('Location: /404');
            exit;
        }

        parent::content();
    }
}
