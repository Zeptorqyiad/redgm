<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->text('pr_subtitle');
            $c->string('pr_pers_title');
            $c->string('pr_pers_title_accent');
            $c->text('pr_pers_list');
            $c->text('pr_pers_text');
            $c->string('pr_block_title');
            $c->text('pr_block_subtitle');
            $c->string('pr_block_price');
            $c->string('pr_block_price_through');
            $c->string('pr_block_link_tg');
            $c->string('pr_block_path');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns(['pr_subtitle','pr_pers_title','pr_pers_title_accent','pr_pers_list','pr_pers_text','pr_block_title','pr_block_subtitle','pr_block_price','pr_block_price_through','pr_block_link_tg','pr_block_path']);
        });
    }
};