<?php

use Simflex\Admin\Migration\Struct;
use \Simflex\Core\DB\Schema;

return new class implements \Simflex\Core\DB\Migration {
    public function up(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->string('pr_seo_f_title');
            $c->text('pr_seo_f_descr');
            $c->string('pr_seo_s_title');
            $c->text('pr_seo_s_descr');
        });
    }

    public function down(Schema $s)
    {
        $s->table('promotion', function (Schema\Table $c) {
            $c->dropColumns('pr_seo_f_title','pr_seo_f_descr','pr_seo_s_title','pr_seo_s_descr');
        });
    }
};