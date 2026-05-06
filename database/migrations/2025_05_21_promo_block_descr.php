<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->string('section_descr_title');
            $c->text('section_descr_text');
            $c->string('section_descr_img');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns('section_descr_title','section_descr_text','section_descr_img');
        });
    }
};