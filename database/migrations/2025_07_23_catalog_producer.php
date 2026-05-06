<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('catalog_producer', function (Schema\Table $c) {
            $c->id('producer_id');
            $c->integer('npp');
            $c->string('name');
            $c->boolean('is_active');
        });
    }

    public function down(Schema $s)
    {
        $s->dropTable('catalog_producer');
    }
};