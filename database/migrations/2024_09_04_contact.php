<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->createTable('contact', function (Schema\Table $c) {
            $c->id('contact_id');
            $c->string('title');
            $c->string('photo');
            $c->string('phone');
            $c->text('address');
        });
    }

    public function down(Schema $s)
    {
         $s->dropTable('contact');
    }
};