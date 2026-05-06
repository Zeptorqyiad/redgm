<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('vacancy', function (Schema\Table $c) {
            $c->id('vacancy_id');
            $c->string('title');
            $c->string('price');
            $c->text('badges');
            $c->text('text');
            $c->text('address');
            $c->string('link');
        });
    }

    public function down(Schema $s)
    {
         $s->dropTable('vacancy');
    }
};