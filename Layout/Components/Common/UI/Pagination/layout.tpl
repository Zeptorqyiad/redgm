<?php
/** @var array $data */ ?>
<?php
extract($data);
if ($pages > 1): ?>
    <?php
    $key ??= 'page';
    unset($_REQUEST[$key]);
    $add = http_build_query($_REQUEST) . $linkPost;
    ?>
    <div class="pagination <?= $data['className'] ?> <?= $data['pt'] ?> <?= $data['pb'] ?>">
        <div class="container wrapper">
            <div class="pagination__inner">
                <ul class="pagination__block">
                    <li class="pagination__item pagination__item_icon-left btn_style-secondary btn btn_size-medium btn_icon-center btn-pagination-icon--prev <?= !$hasPrev ? ' pagination__item--none' : '' ?>">
                        <svg viewBox="0 0 16 16 " width="8" height="14">
                            <use xlink:href="/assets/icons/svg-defs.svg#arrow-mini"></use>
                        </svg>

                        <a data-pag="<?= $page - 1 ?>" data-cb="<?= $data['cb'] ?>"
                           href="<?= $link ?>?<?= $key ?>=<?= $page - 1 ?>&<?= $add ?>" <?= !($page - 1) ? 'rel="canonical"' : '' ?>
                           class="pagination__link"></a>
                    </li>
                    <?php if ($page < 4): ?>
                        <?php for ($i = 0; $i < min(6, $pages); ++$i): ?>
                            <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                <?= $i + 1 ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                   class="pagination__link"></a>
                            </li>
                        <?php endfor; ?>
                        <?php if ($pages > 6): ?>
                            <li class="pagination__item pagination__item_dots btn-pagination">
                                ...
                            </li>
                            <?php if ($pages > 7): ?>
                                <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                    <?= ceil($pages) - 1 ?>
                                    <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 2 ?>"
                                       href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 2 ?>&<?= $add ?>"
                                       class="pagination__link"></a>
                                </li>
                            <?php endif; ?>
                            <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                <?= ceil($pages) ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 1 ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 1 ?>&<?= $add ?>"
                                   class="pagination__link"></a>
                            </li>
                        <?php endif; ?>
                    <?php else: ?>
                        <li class="pagination__item btn btn_size-medium <?= 0 == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                            1
                            <a data-cb="<?= $data['cb'] ?>" data-pag="<?= 0 ?>"
                               href="<?= $link ?>?<?= $key ?>=0&<?= $add ?>" rel="canonical"
                               class="pagination__link"></a>
                        </li>
                        <li class="pagination__item btn btn_size-medium <?= 0 == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                            2
                            <a data-cb="<?= $data['cb'] ?>" data-pag="<?= 1 ?>"
                               href="<?= $link ?>?<?= $key ?>=1&<?= $add ?>" rel="canonical"
                               class="pagination__link"></a>
                        </li>
                        <li class="pagination__item pagination__item_dots btn-pagination">
                            ...
                        </li>
                    <?php endif; ?>
                    <?php if ($page >= 4): ?>
                        <?php if ($page < $pages - 5): ?>
                            <?php for ($i = $page - 2; $i < min($pages, $page + 3); ++$i): ?>
                                <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                    <?= $i + 1 ?>
                                    <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                       href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                       class="pagination__link"></a>
                                </li>
                            <?php endfor; ?>

                            <li class="pagination__item pagination__item_dots btn-pagination">
                                ...
                            </li>
                            <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                <?= ceil($pages) - 1 ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 2 ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 2 ?>&<?= $add ?>"
                                   class="pagination__link"></a>
                            </li>
                            <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                <?= ceil($pages) ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 1 ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 1 ?>&<?= $add ?>"
                                   class="pagination__link"></a>
                            </li>
                        <?php else: ?>
                            <?php for ($i = $page - 2; $i < min($pages, $page + 6); ++$i): ?>
                                <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                    <?= $i + 1 ?>
                                    <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                       href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                       class="pagination__link"></a>
                                </li>
                            <?php endfor; ?>
                        <?php endif; ?>

                    <?php endif; ?>

                    <li class="pagination__item pagination__item_icon-right btn_style-secondary btn btn_size-medium btn_icon-center btn-pagination-icon--next<?= !$hasNext ? ' pagination__item--none' : '' ?>">
                        <svg viewBox="0 0 16 16 " width="8" height="14">
                            <use xlink:href="/assets/icons/svg-defs.svg#arrow-mini"></use>
                        </svg>
                        <?php if ($hasNext): ?>
                            <a data-pag="<?= $page + 1 ?>" data-cb="<?= $data['cb'] ?>"
                               href="<?= $link ?>?<?= $key ?>=<?= $page + 1 ?>&<?= $add ?>"
                               class="pagination__link"></a>
                        <?php else: ?>
                            <a data-pag="<?= $page + 1 ?>" data-cb="<?= $data['cb'] ?>" href="#"
                               class="pagination__link"></a>
                        <?php endif; ?>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <div class="pagination pagination--mobile <?= $data['className'] ?> <?= $data['pt'] ?> <?= $data['pb'] ?>">
        <div class="container">
            <div class="pagination__inner">
                <ul class="pagination__block mob">

                    <?php if ($page < 4): ?>
                        <?php for ($i = 0; $i < min(4, $pages); ++$i): ?>
                            <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                <?= $i + 1 ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                   class="pagination__link"></a>
                            </li>
                        <?php endfor; ?>
                        <?php if ($pages > 6): ?>
                            <li class="pagination__item pagination__item_dots btn-pagination">
                                ...
                            </li>
                            <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                <?= ceil($pages) ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 1 ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 1 ?>&<?= $add ?>"
                                   class="pagination__link"></a>
                            </li>
                        <?php endif; ?>
                    <?php else: ?>
                        <li class="pagination__item btn btn_size-medium <?= 0 == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                            1
                            <a data-cb="<?= $data['cb'] ?>" data-pag="<?= 0 ?>"
                               href="<?= $link ?>?<?= $key ?>=0&<?= $add ?>" rel="canonical"
                               class="pagination__link"></a>
                        </li>
                        <li class="pagination__item pagination__item_dots btn-pagination">
                            ...
                        </li>
                    <?php endif; ?>
                    <?php if ($page >= 4): ?>
                        <?php if ($page < $pages - 2): ?>
                            <?php for ($i = $page; $i < min($pages, $page + 1); ++$i): ?>
                                <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                    <?= $i + 1 ?>
                                    <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                       href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                       class="pagination__link"></a>
                                </li>
                            <?php endfor; ?>

                            <li class="pagination__item pagination__item_dots btn-pagination">
                                ...
                            </li>

                            <li class="pagination__item btn btn_size-medium btn_style-secondary">
                                <?= ceil($pages) ?>
                                <a data-cb="<?= $data['cb'] ?>" data-pag="<?= ceil($pages) - 1 ?>"
                                   href="<?= $link ?>?<?= $key ?>=<?= ceil($pages) - 1 ?>&<?= $add ?>"
                                   class="pagination__link"></a>
                            </li>
                        <?php else: ?>
                            <?php for ($i = $page - 1; $i < min($pages, $page + 4); ++$i): ?>
                                <li class="pagination__item btn btn_size-medium <?= $i == $page ? 'btn_style-gray' : 'btn_style-secondary' ?>">
                                    <?= $i + 1 ?>
                                    <a data-cb="<?= $data['cb'] ?>" data-pag="<?= $i ?>"
                                       href="<?= $link ?>?<?= $key ?>=<?= $i ?>&<?= $add ?>" <?= !$i ? 'rel="canonical"' : '' ?>
                                       class="pagination__link"></a>
                                </li>
                            <?php endfor; ?>
                        <?php endif; ?>

                    <?php endif; ?>

                    <li class="pagination__item pagination__item_icon-right btn_style-secondary btn btn_size-medium btn_icon-center btn-pagination-icon--next<?= !$hasNext ? ' pagination__item--none' : '' ?>">
                        <svg viewBox="0 0 16 16 " width="8" height="14">
                            <use xlink:href="/assets/icons/svg-defs.svg#arrow-mini"></use>
                        </svg>

                        <a data-pag="<?= $page + 1 ?>" data-cb="<?= $data['cb'] ?>"
                           href="<?= $link ?>?<?= $key ?>=<?= $page + 1 ?>&<?= $add ?>"
                           class="pagination__link"></a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
<?php endif; ?>
