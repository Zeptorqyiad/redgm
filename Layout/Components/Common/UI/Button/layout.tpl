<?php
/** @var array $data */

$cn = "button-" . $data["style"];
$cn .= $data["class_name"] ? ' ' . $data["class_name"] : '';

?>

<button class="<?= $cn ?> <?= $data['className'] ?>" type="<?= $data['type'] ?>" data-close="<?= $data['close'] ?>" data-open="<?= $data['modal'] ?>" >
    <?php if ($data['icon-filter'] === true): ?>
        <svg class="filter-svg" xmlns="http://www.w3.org/2000/svg" width="25" height="24" viewBox="0 0 25 24" fill="none">
            <path d="M3.5 8L15.5 8M15.5 8C15.5 9.65686 16.8431 11 18.5 11C20.1569 11 21.5 9.65685 21.5 8C21.5 6.34315 20.1569 5 18.5 5C16.8431 5 15.5 6.34315 15.5 8ZM9.5 16L21.5 16M9.5 16C9.5 17.6569 8.15685 19 6.5 19C4.84315 19 3.5 17.6569 3.5 16C3.5 14.3431 4.84315 13 6.5 13C8.15685 13 9.5 14.3431 9.5 16Z" stroke="#454443" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
    <?php endif; ?>

    <?php if ($data['icon-sort'] === true): ?>
        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 18 18" fill="none">
            <path d="M7.70781 4.59998L4.60779 1.5L1.50781 4.59998" stroke="#262625" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            <path d="M4.60791 16.5V1.5" stroke="#262625" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            <path d="M10.291 13.4L13.391 16.5L16.491 13.4" stroke="#262625" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            <path d="M13.3911 1.5V16.5" stroke="#262625" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
    <?php endif; ?>

    <?= $data["text"] ?>

    <?php if ($data["icon"]): ?>
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
            <path d="M5 12L10 17L19 8" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
        </svg>
    <?php endif; ?>

    <?php if ($data["icon-up"]): ?>
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
            <path fill-rule="evenodd" clip-rule="evenodd" d="M18.7071 10.7071C18.3166 11.0976 17.6834 11.0976 17.2929 10.7071L13 6.41421V20C13 20.5523 12.5523 21 12 21C11.4477 21 11 20.5523 11 20V6.41421L6.70711 10.7071C6.31658 11.0976 5.68342 11.0976 5.29289 10.7071C4.90237 10.3166 4.90237 9.68342 5.29289 9.29289L11.2929 3.29289C11.6834 2.90237 12.3166 2.90237 12.7071 3.29289L18.7071 9.29289C19.0976 9.68342 19.0976 10.3166 18.7071 10.7071Z" fill="white"/>
        </svg>
    <?php endif; ?>

    <?php if ($data['count']): ?>
        <span class="button-count">
        <?= $data['count'] ?>
    </span>
    <?php endif; ?>

    <?php if ($data["chevron"]): ?>
        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
            <path fill-rule="evenodd" clip-rule="evenodd" d="M8.29289 10.2929C8.68342 9.90237 9.31658 9.90237 9.70711 10.2929L12 12.5858L14.2929 10.2929C14.6834 9.90237 15.3166 9.90237 15.7071 10.2929C16.0976 10.6834 16.0976 11.3166 15.7071 11.7071L12.7071 14.7071C12.3166 15.0976 11.6834 15.0976 11.2929 14.7071L8.29289 11.7071C7.90237 11.3166 7.90237 10.6834 8.29289 10.2929Z" fill="#0D0C0B"/>
        </svg>
    <?php endif; ?>
</button>
