<?php
/** @var array $data */

?>

<section class="blog">
    <div class="blog__container wrapper">

        <ul class="blog__list">
            <?php
            foreach ($data['items'] as $c):?>
                <li class="blog__item">
                    <?php
                    App\Layout\Components\Common\BlogCard\Layout::draw([
                        'text' => $c->short,
                        'title' => $c->name,
                        'image' => '/uf/images/source/' . $c->photo,
                        'date' => $c->date,
                        'path' => '/blog/' . $c->alias . '/',
                    ]);
                    ?>
                </li>
            <?php
            endforeach; ?>
        </ul>

    </div>
</section>


