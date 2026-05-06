<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('catalog_sliders', function (Schema\Table $c) {
            $c->id('catalog_sliders_id');
            $c->integer('npp');
            $c->string('name');
            $c->boolean('is_active');
        });
    }

    public function down(Schema $s)
    {
        $s->dropTable('catalog_sliders');
    }
};