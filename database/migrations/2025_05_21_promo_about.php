<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->string('pr_about_title');
            $c->text('pr_about_subtitle');
            $c->text('pr_about_items');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns('pr_about_title', 'pr_about_subtitle', 'pr_about_items');
        });
    }
};