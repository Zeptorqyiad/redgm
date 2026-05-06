<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->string('wholesale_title');
            $c->text('wholesale_f_text');
            $c->text('wholesale_s_text');
            $c->string('wholesale_img');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns('wholesale_title','wholesale_f_text','wholesale_s_text','wholesale_img');
        });
    }
};