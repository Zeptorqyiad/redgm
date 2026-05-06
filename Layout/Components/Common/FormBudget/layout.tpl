<?php
/** @var array $data */

$budgets = [
    '15' => 'до 15кг',
    '25' => 'от 25кг до 100кг',
    '100' => 'от 100кг до 300кг',
    '300' => 'более 300кг'
];
?>

<div class="form__budget">
    <p class="form__budget--desc">Предполагаемый объем заказа:</p>
    <div class="form__budget-container">
        <div class="form__budget--tabs">
            <?php foreach ($budgets as $value => $text) {
                App\Layout\Components\Common\UI\Tabs\Layout::draw([
                    'style' => 'primary budget-tab',
                    'text' => $text,
                    'size' => 'smaller',
                    'attributes' => [
                        'data-budget' => $value,
                        'id' => 'budget-tab-' . $value,
                    ]
                ]);
            }
            ?>
        </div>
        <input type="hidden" name="selected_budget" id="selected-budget" value="">
    </div>
</div>
