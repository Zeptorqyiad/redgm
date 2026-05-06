<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('product', function (Schema\Table $n) {
            $n->string('form_title_accent');
            $n->string('form_bg');
        });
    }

    public function down(Schema $s)
    {
        $s->table('product', function(Schema\Table $n) {
            $n->dropColumns(['form_title_accent', 'form_bg']);
        });
    }
};