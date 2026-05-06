<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('catalog_product', function (Schema\Table $c) {
            $c->text('banner_descr');
            $c->text('banner_bull');
            $c->text('about_items');
            $c->string('about_base_title');
            $c->text('about_base_param');
            $c->string('about_sec_title');
            $c->text('about_sec_param');
            $c->text('about_files');
            $c->string('paydel_title');
            $c->text('paydel_items');
            $c->string('pricing_title');
            $c->string('pricing_title_accent');
            $c->string('pricing_image');
            $c->text('pricing_desc');
            $c->text('pricing_percents');
            $c->text('pricing_cards');
            $c->string('pricing_subtitle');
            $c->string('pricing_graph');
            $c->string('season_title');
            $c->string('season_title_accent');
            $c->text('season_desc');
            $c->string('season_graph_l');
            $c->string('season_graph_caption');
            $c->text('season_text');
            $c->text('season_list');
            $c->string('steps_title');
            $c->string('steps_title_accent');
            $c->text('steps_cards');
            $c->string('reorder_image');
            $c->text('reorder_text');
            $c->string('reorder_title_r');
            $c->text('reorder_description');
            $c->text('reorder_bull');
        });
    }

    public function down(Schema $s)
    {
        $s->table('catalog_product', function (Schema\Table $c) {
            $c->dropColumns(['banner_descr','banner_bull','about_items','about_base_title','about_base_param','about_sec_title','about-sec_param','about_files','paydel_title', 'paydel_items', 'pricing_title', 'pricing_title_accent', 'pricing_image', 'pricing_desc', 'pricing_percents', 'pricing_cards', 'pricing_subtitle', 'pricing_graph', 'season_title', 'season_title_accent', 'season_desc', 'season_list', 'season_graph_l', 'season_graph_caption', 'season_text', 'steps_title', 'steps_title_accent', 'steps_cards', 'reorder_image', 'reorder_text', 'reorder_title_r', 'reorder_description', 'reorder_bull']);
        });
    }
};