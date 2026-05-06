<?php

namespace App\Extensions\Blog\Component;

use Simflex\Core\Container;
use Simflex\Core\Page;
use Simflex\Extensions\Breadcrumbs\Breadcrumbs;
use Simflex\Extensions\Content\Content;
use Simflex\Extensions\Content\Model\ModelContent;

class Blog extends Content
{
    protected ?\App\Extensions\Blog\Model\Blog $post;
    protected string $path = '/media/';
    protected int $c = 0;

    public function get($path = ''): ?ModelContent
    {
        $ret = parent::get($this->path);
        if ($this->post) {
            Page::$override['description'] = $this->post->meta_de;
            Page::$override['keywords'] = $this->post->meta_kw;
            $ret['title'] = $this->post->name;
        }

        return $ret;
    }

    protected function content()
    {
        $this->c = $_REQUEST['c'] ?? 0;

        Breadcrumbs::remove('/media/post/');

        $this->post = \App\Extensions\Blog\Model\Blog::findOne(['alias' => Container::getRequest()->getUrlLastPart()]);
        if ($this->post) {
            Breadcrumbs::add($this->post->name, '/media/' . $this->post->alias . '/');
            $this->path = '/media/post/';

            $this->post->views++;
            $this->post->save();
        }

        Breadcrumbs::add('Медиацентр', '/media/');

        parent::content();
    }

    protected function like(): array
    {
        $post = \App\Extensions\Blog\Model\Blog::findOne(['blog_id' => $this->request->request('post_id')]);
        if (!$post) {
            return ['success' => false];
        }

        $isLike = $this->request->request('like');
        $hadOld = $this->request->request('had_old');

        if ($isLike) {
            ++$post->likes;
            if ($hadOld) {
                --$post->dislikes;
            }
        } else {
            ++$post->dislikes;
            if ($hadOld) {
                --$post->likes;
            }
        }

        $post->likes = max($post->likes, 0);

        return ['success' => $post->save()];
    }
}