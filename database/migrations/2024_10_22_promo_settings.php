<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('promo_settings', function (Schema\Table $c) {
            $c->id('promo_settings_id');
            $c->integer('npp');
            $c->boolean('toggle');
            $c->string('img');
            $c->text('text');
            $c->string('link');
        });
    }

    public function down(Schema $s)
    {
        $s->dropTable('promo_settings');
    }
};