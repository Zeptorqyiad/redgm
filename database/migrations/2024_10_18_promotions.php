<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('promotion', function (Schema\Table $c) {
            $c->id('promotion_id');
            $c->integer('npp');
            $c->string('alias');
            $c->string('name');
            $c->string('short');
            $c->date('date');
            $c->text('photo');
            $c->text('photo_big');
            $c->text('content');
        });
    }

    public function down(Schema $s)
    {
         $s->dropTable('promotion');
    }
};