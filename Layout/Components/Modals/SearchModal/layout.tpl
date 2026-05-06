<?php
$formId = uniqid('search-modal_');

use \App\Extensions\Product\Model\Product;

$prod = Product::findAdv()->where(['is_active' => 1])->all();

?>

<template id="search-card-template">
    <?php App\Layout\Components\Catalog\SearchCard\Layout::drawSearchCard(); ?>
</template>

<div id="search-modal"
     class="modal search-modal"
     role="dialog"
     aria-modal="true"
     data-modal-content="search-modal"
>
    <form action="/catalog/" id="<?= $formId ?>" class="search-modal__container">
        <div class="search-modal__top">
            <?php
                App\Layout\Components\UI\Core\Buttons\ButtonClose\Layout::drawButtonClose(
                    className: 'search-modal__button-close tablet',
                    icon: 'arrow-left',
                    attributes: [
                        'onclick' => 'modalManager.close("search-modal");',
                    ]
                );

                App\Layout\Components\UI\Core\TextInput\Layout::drawInput(
                    className: 'search-modal__input-search',
                    icon: 'search',
                    id: $formId . '_search-input',
                    attributes: [
                        'name' => 'q',
                        'type' => 'search',
                        'placeholder' => 'Найти...',
                        'value' => $_REQUEST['q'] ?? '',
                    ]
                );

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'search-modal__button-submit hd',
                    text: 'Найти',
                    loader: true,
                    attributes: [
                        'aria-label' => 'Подтвердить поиск',
                        'type' => 'submit',
                    ]
                );

                App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                    className: 'search-modal__button-submit tablet',
                    icon: 'search',
                    loader: true,
                    attributes: [
                        'aria-label' => 'Подтвердить поиск',
                        'type' => 'submit',
                    ]
                );

                App\Layout\Components\UI\Core\Buttons\ButtonClose\Layout::drawButtonClose(
                    className: 'search-modal__button-close hd-view',
                    icon: 'close',
                    attributes: [
                        'onclick' => 'modalManager.close("search-modal");',
                    ]
                );
            ?>
        </div>

        <div class="search-modal__body" data-simplebar>
            <div class="search-modal__body-wrap">

                <span class="search-modal__info-text js--info-text">Начните вводить запрос</span>

                <div class="search-modal__list-wrap hidden js--products">
                    <div class="search-modal__list-title">Товары:</div>
                    <div class="search-modal__list">

                    </div>
                </div>

                <div class="search-modal__list-wrap hidden js--categories">
                    <div class="search-modal__list-title">Категории:</div>
                    <div class="search-modal__list">

                    </div>
                </div>
            </div>
        </div>

        <div class="search-modal__actions hidden js--actions">
            <div class="search-modal__actions-buttons">
                <?php
                    App\Layout\Components\UI\Core\Buttons\Button\Layout::drawButton(
                        className: 'search-modal__button-count w-full',
                        text: 'Показать все 0 товаров',
                        attributes: [
                            'type' => 'submit',
                        ]
                    );
                ?>
            </div>
        </div>
    </form>
</div>