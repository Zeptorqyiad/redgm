<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->string('form_title');
            $c->text('form_subtitle');
            $c->string('form_rs_title');
            $c->text('form_rs_items');
            $c->text('form_rs_text');
            $c->string('form_rs_img');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns('form_title','form_subtitle','form_rs_title','form_rs_items','form_rs_text','form_rs_img');
        });
    }
};