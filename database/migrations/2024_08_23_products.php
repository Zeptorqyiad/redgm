<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('product', function (Schema\Table $c) {
            $c->string('alias');
            $c->string('path');
            $c->id('product_id');
            $c->string('title');
            $c->string('fs_title');
            $c->string('fs_title_accent');
            $c->string('fs_subtitle');
            $c->text('fs_desc');
            $c->string('large_photo');
            $c->string('types_title');
            $c->string('types_title_accent');
            $c->text('types_text');
            $c->text('types_slider');
            $c->text('types_list');
            $c->string('pricing_title');
            $c->string('pricing_title_accent');
            $c->string('pricing_img');
            $c->text('pricing_desc');
            $c->text('pricing_percents');
            $c->text('pricing_cards');
            $c->string('pricing_subtitle');
            $c->string('graph_s');
            $c->string('season_title');
            $c->string('season_title_accent');
            $c->text('season_desc');
            $c->string('graph_l');
            $c->string('graph_caption');
            $c->text('season_list');
            $c->string('steps_title');
            $c->string('steps_title_accent');
            $c->text('steps_cards');
            $c->string('form_title');
            $c->string('form_text');
            $c->string('form_subtitle');
            $c->string('products_title');
            $c->string('products_title_l');
        });
    }

    public function down(Schema $s)
    {
        $s->dropTable('product');
    }
};