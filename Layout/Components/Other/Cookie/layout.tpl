<dialog class="cookie" id="cookie">
    <div class="cookie__container">

        <div class="cookie__content">
            <div class="cookie__text">
                <p class="cookie__title">Сайт использует Cookie</p>
                <p class="cookie__description">Мы отслеживаем различные метрики для того, чтобы сделать сайт лучше. Используя сайт, вы даёте согласие на работу с этими файлами.</p>
            </div>

            <?php
            App\Layout\Components\Common\UI\Button\Layout::draw([
                'class_name' => 'cookie__submit',
                'text' => 'Соглашаюсь',
                'type' => 'button',
                'style' => 'secondary',
            ]) ?>
        </div>

    </div>
</dialog>